"""Decide qué clases se recorren en pantalla, para no repetir las que no cambiaron.

Compara la rama con lo último publicado (`main`) y escribe la matriz de trabajos:
- un archivo de un tema  -> solo ese tema;
- una pieza que usan todas las clases, o un archivo que no se reconoce -> todas;
- lo demás (Inicio, camino, documentos…) -> ninguna, porque lo cubre `recorrido`.

`python3 .github/plan.py` muestra el plan; con `--todo` se recorre todo. Si el mensaje del cambio dice
`[recorrido]`, solo se ven las pantallas generales; si dice `[ver Angulos]` o `[ver Angulos Signos]`, solo las clases de esos temas.
Las dos sirven para ir ajustando un diseño, no para publicar.
"""
import json, math, os, re, subprocess, sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
POR_MAC = 19  # clases que recorre una Mac en poco más de una hora
MAS_DE_UN_ARCHIVO = {'ClasesArea': 'Circulo', 'ClasesAreaFiguras': 'Circulo', 'ClasesAreaCirculo': 'Circulo', 'ClasesPerimetro': 'Circulo', 'DibujosCirculo': 'Circulo',
                      'ClasesSucesionesRegla': 'Sucesiones', 'ClasesConversiones': 'Fracciones', 'LeccionBajoCero': 'Signos', 'ClasesTrazos': 'Angulos', 'ClasesTrazosNuevas': 'Angulos',
                      'DibujosAngulos': 'Angulos', 'ClasesTriangulosAngulos': 'Triangulos', 'ClasesTriangulosTrazos': 'Triangulos', 'ClasesTriangulosRectas': 'Triangulos',
                      'ClasesTriangulosCirculos': 'Triangulos', 'ClasesCuadrilateros': 'Triangulos', 'ClasesCuadrilaterosNuevas': 'Triangulos', 'DibujosTriangulos': 'Triangulos'}
# Pantallas propias, que ninguna clase usa. Lo que no esté aquí cuenta como compartido.
AJENOS = re.compile(r'(docs/|Tests/|README|\.gitignore|Package\.swift|fastlane/|App/Resources/Assets'
                    r'|App/Core/(Cuaderno|Evaluacion|Practica|Progreso|Temario)\.swift'
                    r'|App/UI/(AprendApp|CaminoView|CuadernoView|DespegueView|InicioView|MateriasView|PracticaView|TemaView|Tienda|Controles)\.swift'
                    r'|App/Core/Temas/(Cuaderno|Examen)\w+\.swift|App/UI/Escenas/Ilustraciones\.swift|UITests/RecorridoTests\.swift)')


def git(*a):
    return subprocess.run(['git', '-C', RAIZ, *a], capture_output=True, text=True, check=True).stdout


def leer(ruta):
    with open(os.path.join(RAIZ, ruta), encoding='utf-8') as f:
        return f.read()


def temas():
    """Los temas listos y cuántas clases tiene cada uno. Falla si a alguno le falta su prueba."""
    # Incluye los que están en obra, que solo se abren desde las pruebas.
    listos = re.findall(r'Tema(\w+)\(\)', ' '.join(re.findall(r'(?:construidos|enObra): \[any Tema\] = \[(.*?)\]', leer('App/Core/Temario.swift'), re.S)))
    pruebas = set(re.findall(r'func testClasesDe(\w+)\(', leer('UITests/ClasesTests.swift')))
    if set(listos) != pruebas:
        sys.exit(f'Los temas y sus pruebas no coinciden: {sorted(set(listos) ^ pruebas)}')
    return {t: max(1, len(re.findall(r'Leccion\.\w+', leer(f'App/Core/Temas/Tema{t}.swift').split('let clases', 1)[1].split(']', 2)[1]))) for t in listos}


def tema_de(ruta, listos):
    nombre = os.path.basename(ruta).removesuffix('.swift')
    if nombre in MAS_DE_UN_ARCHIVO:
        return MAS_DE_UN_ARCHIVO[nombre]
    m = re.fullmatch(r'(?:Clases|Tema|Escena)([A-Z]\w*?)(?:Nuevas)?', nombre)
    return m[1] if m and m[1] in listos else None


def elegir(cambios, listos, solo_version=False):
    """`cambios` son rutas. Devuelve los temas que se recorren y el motivo."""
    elegidos = set()
    for ruta in cambios:
        tema = tema_de(ruta, listos) if ruta.startswith('App/') else None
        if tema:
            elegidos.add(tema)
        elif ruta == 'project.yml' and solo_version or AJENOS.match(ruta):
            continue
        else:
            return set(listos), f'cambió {ruta}, que usan todas las clases'
    return elegidos, 'solo los temas que cambiaron' if elegidos else 'no cambió ninguna clase'


def repartir(elegidos, listos):
    """Junta los temas en Macs parecidas de largas."""
    if not elegidos:
        return []
    grupos = [[] for _ in range(min(len(elegidos), max(1, math.ceil(sum(listos[t] for t in elegidos) / POR_MAC))))]
    for t in sorted(elegidos, key=lambda t: (-listos[t], t)):
        min(grupos, key=lambda g: sum(listos[x] for x in g)).append(t)
    return grupos


def main():
    listos, rama, solo_clases = temas(), os.environ.get('GITHUB_REF_NAME', ''), False
    if rama == 'main':
        elegidos, motivo = set(), 'las clases ya pasaron en su rama'
    elif '--todo' in sys.argv or os.environ.get('GITHUB_EVENT_NAME') == 'workflow_dispatch':
        elegidos, motivo = set(listos), 'se pidió la vuelta completa'
    elif ver := re.search(r'\[ver ([\w ]+)\]', git('log', '-1', '--format=%s')):
        elegidos, solo_clases, motivo = set(ver[1].split()), True, f'el cambio pide ver solo {ver[1]}'
        if faltan := elegidos - set(listos):
            sys.exit(f'No existe el tema {", ".join(sorted(faltan))}')
    elif '[recorrido]' in git('log', '-1', '--format=%s'):
        elegidos, motivo = set(), 'el cambio pide ver solo el recorrido (falta la vuelta de las clases)'
    else:
        try:
            base = git('merge-base', 'origin/main', 'HEAD').strip()
            cambios = git('diff', '--name-only', base, 'HEAD').split('\n')[:-1]
            lineas = [l for l in git('diff', '-U0', base, 'HEAD', '--', 'project.yml').split('\n') if re.match(r'[+-](?![+-])', l)]
            elegidos, motivo = elegir(cambios, listos, all('MARKETING_VERSION' in l for l in lineas))
        except subprocess.CalledProcessError as e:
            elegidos, motivo = set(listos), f'no se pudo comparar con main ({e.stderr.strip()})'
    matriz = [] if solo_clases else [{'parte': 'recorrido', 'pruebas': ''}]
    matriz += [{'parte': f'clases-{i + 1}', 'pruebas': ' '.join(f'testClasesDe{t}' for t in g)} for i, g in enumerate(repartir(elegidos, listos))]
    print(f'{motivo}: {sum(listos[t] for t in elegidos)} de {sum(listos.values())} clases', *[f"  {m['parte']}: {m['pruebas']}" for m in matriz], sep='\n')
    if salida := os.environ.get('GITHUB_OUTPUT'):
        with open(salida, 'a', encoding='utf-8') as f:
            f.write(f'matriz={json.dumps(matriz)}\ncompleta={str(elegidos == set(listos)).lower()}\n')


if __name__ == '__main__':
    main()
