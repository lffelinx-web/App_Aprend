"""Decide qué se recorre en pantalla, para no repetir lo que ya se vio y no cambió.

Compara con el último cambio que pasó completo (o con lo publicado en `main`) y escribe la matriz de trabajos:
- una clase                -> solo esa clase;
- otro archivo de un tema  -> todas las clases de ese tema, y las de otros temas que usen sus dibujos;
- una pieza que usan todas las clases, o un archivo que no se reconoce -> todas;
- lo demás (Inicio, camino, documentos…) -> ninguna, porque lo cubre `recorrido`.
Los exámenes siguen la misma idea: solo los de los temas que cambiaron. Ante la duda, se recorre de más.

En `main` no se repiten las pruebas si esa misma app ya pasó completa en su rama: solo se firma y se envía.

`python3 .github/plan.py` muestra el plan; con `--todo` se recorre todo. Si el mensaje del cambio dice
`[recorrido]`, solo se ven las pantallas generales; si dice `[ver Angulos]` o `[ver Angulos Signos]`, solo las clases de esos temas.
Las dos sirven para ir ajustando un diseño, no para publicar: una vuelta así no cuenta como completa.
"""
import json, math, os, re, subprocess, sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
POR_MAC = 19  # clases que recorre una Mac en poco más de una hora
MAS_DE_UN_ARCHIVO = {'ClasesArea': 'Circulo', 'ClasesAreaFiguras': 'Circulo', 'ClasesAreaCirculo': 'Circulo', 'ClasesPerimetro': 'Circulo', 'DibujosCirculo': 'Circulo',
                      'ClasesSucesionesRegla': 'Sucesiones', 'ClasesConversiones': 'Fracciones', 'LeccionBajoCero': 'Signos', 'ClasesTrazos': 'Angulos', 'ClasesTrazosNuevas': 'Angulos',
                      'DibujosAngulos': 'Angulos', 'ClasesTriangulosAngulos': 'Triangulos', 'ClasesTriangulosTrazos': 'Triangulos', 'ClasesTriangulosRectas': 'Triangulos',
                      'ClasesTriangulosCirculos': 'Triangulos', 'ClasesCuadrilateros': 'Triangulos', 'ClasesCuadrilaterosNuevas': 'Triangulos', 'DibujosTriangulos': 'Triangulos',
                      'ClasesDatosPastel': 'Datos', 'ClasesDatosMedidas': 'Datos', 'ClasesAzar': 'Datos', 'DibujosDatos': 'Datos'}
# Pantallas propias, que ninguna clase usa. Lo que no esté aquí cuenta como compartido.
AJENOS = re.compile(r'(docs/|\.github/plan\.py|Tests/|README|CLAUDE\.md|\.gitignore|Package\.swift|fastlane/|App/Resources/Assets'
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


# Lo que acaba dentro de la app. Las pruebas no van en ella.
APP = ['App', 'project.yml']


def archivo(commit, ruta):
    r = subprocess.run(['git', '-C', RAIZ, 'show', f'{commit}:{ruta}'], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def completas():
    """Los cambios que pasaron todas sus pruebas, del más nuevo al más viejo. Sin permiso o sin red, ninguno."""
    try:
        r = subprocess.run(['gh', 'api', f"repos/{os.environ['GITHUB_REPOSITORY']}/actions/workflows/ios.yml/runs?status=success&per_page=100",
                            '-q', '.workflow_runs[].head_sha'], capture_output=True, text=True, check=True, timeout=60)
    except (KeyError, OSError, subprocess.SubprocessError) as e:
        print(f'No se pudo ver qué vueltas pasaron ({type(e).__name__}): se compara con main.')
        return []
    buenas = []
    for sha in dict.fromkeys(r.stdout.split()):
        titulo = subprocess.run(['git', '-C', RAIZ, 'log', '-1', '--format=%s', sha], capture_output=True, text=True)
        if titulo.returncode == 0 and not re.search(r'\[(ver [\w ]+|recorrido|skip ci)\]', titulo.stdout):
            buenas.append(sha)
    return buenas


def misma_app(a, b):
    return all(git('rev-parse', f'{a}:{r}') == git('rev-parse', f'{b}:{r}') for r in APP)


def base():
    """Desde dónde se compara: el último cambio de esta historia que ya pasó completo o, si no hay, lo publicado."""
    for sha in completas():
        if subprocess.run(['git', '-C', RAIZ, 'merge-base', '--is-ancestor', sha, 'HEAD']).returncode == 0:
            return sha
    return git('merge-base', 'origin/main', 'HEAD').strip()


def por_clase(texto):
    """Separa cada `static let x = Leccion(…)` de lo demás del archivo."""
    clases, resto, actual = {}, [], None
    for l in texto.split('\n'):
        if m := re.match(r'    static let (\w+) = Leccion\(', l):
            actual = m[1]
            clases[actual] = []
        elif re.match(r'(    )?[^\s]', l):
            actual = None
        if l.strip():
            (clases[actual] if actual else resto).append(l)
    return clases, resto


def quienes_usan(texto, listos):
    """Los temas que mencionan algo declarado en este archivo: un dibujo puede servirle a otro tema."""
    nombres = set(re.findall(r'^(?:    )?(?:static )?(?:func|let|var|struct|enum) `?(\w+)', texto, re.M))
    usan = set()
    for f in os.listdir(os.path.join(RAIZ, 'App/Core/Temas')):
        tema = tema_de(f, listos)
        if tema and nombres & set(re.findall(r'\.(\w+)', leer(f'App/Core/Temas/{f}'))):
            usan.add(tema)
    return usan


def elegir(cambios, listos, desde, solo_version=False):
    """`cambios` son rutas. Devuelve {tema: números de clase, o None si son todas}, los exámenes (None si son todos) y el motivo."""
    elegidos, examenes, todos_los_examenes = {}, set(), False
    for ruta in cambios:
        tema = tema_de(ruta, listos) if ruta.startswith('App/') else None
        if tema:
            examenes.add(tema)
            antes, ahora = archivo(desde, ruta), archivo('HEAD', ruta)
            if antes and ahora and re.search(r'/(Clases|Leccion)\w+\.swift$', ruta):
                (a, resto_a), (b, resto_b) = por_clase(antes), por_clase(ahora)
                if resto_a == resto_b and a.keys() == b.keys():
                    orden = re.findall(r'Leccion\.(\w+)', leer(f'App/Core/Temas/Tema{tema}.swift').split('let clases', 1)[1].split(']', 2)[1])
                    distintas = {n for n in b if a[n] != b[n]}
                    if distintas <= set(orden):
                        if elegidos.get(tema, set()) is not None:
                            elegidos[tema] = elegidos.get(tema, set()) | {orden.index(n) for n in distintas}
                        continue
            elegidos[tema] = None
            if '/Core/' in ruta:
                for otro in quienes_usan(ahora or antes or '', listos) | ({tema} if ahora else set(listos)):
                    elegidos[otro] = None
                    examenes.add(otro)
        elif ruta == 'project.yml' and solo_version:
            continue
        elif AJENOS.match(ruta):
            m = re.fullmatch(r'App/Core/Temas/(Cuaderno|Examen)(\w+)\.swift', ruta)
            if m and m[2] in listos:
                examenes |= {m[2]} if m[1] == 'Examen' else set()
            elif ruta.startswith(('App/Core/', 'App/UI/', 'UITests/')):
                todos_los_examenes = True
        else:
            return dict.fromkeys(listos), None, f'cambió {ruta}, que usan todas las clases'
    return elegidos, None if todos_los_examenes else examenes, 'solo lo que cambió' if elegidos else 'no cambió ninguna clase'


def repartir(elegidos, listos):
    """Junta los temas en Macs parecidas de largas."""
    if not elegidos:
        return []
    cuantas = {t: listos[t] if n is None else len(n) for t, n in elegidos.items()}
    grupos = [[] for _ in range(min(len(elegidos), max(1, math.ceil(sum(cuantas.values()) / POR_MAC))))]
    for t in sorted(elegidos, key=lambda t: (-cuantas[t], t)):
        min(grupos, key=lambda g: sum(cuantas[x] for x in g)).append(t)
    return grupos


def main():
    listos, rama, solo_clases, examenes, probado = temas(), os.environ.get('GITHUB_REF_NAME', ''), False, None, False
    if rama == 'main':
        probado = any(misma_app(sha, 'HEAD') for sha in completas())
        elegidos, motivo = {}, 'esta misma app ya pasó completa en su rama: solo se firma y se envía' if probado else 'las clases ya pasaron en su rama'
    elif '--todo' in sys.argv or os.environ.get('GITHUB_EVENT_NAME') == 'workflow_dispatch':
        elegidos, motivo = dict.fromkeys(listos), 'se pidió la vuelta completa'
    elif ver := re.search(r'\[ver ([\w ]+)\]', git('log', '-1', '--format=%s')):
        elegidos, solo_clases, motivo = dict.fromkeys(ver[1].split()), True, f'el cambio pide ver solo {ver[1]}'
        if faltan := set(elegidos) - set(listos):
            sys.exit(f'No existe el tema {", ".join(sorted(faltan))}')
    elif '[recorrido]' in git('log', '-1', '--format=%s'):
        elegidos, motivo = {}, 'el cambio pide ver solo el recorrido (falta la vuelta de las clases)'
    else:
        try:
            desde = base()
            cambios = git('diff', '--no-renames', '--name-only', desde, 'HEAD').split('\n')[:-1]
            lineas = [l for l in git('diff', '-U0', desde, 'HEAD', '--', 'project.yml').split('\n') if re.match(r'[+-](?![+-])', l)]
            elegidos, examenes, motivo = elegir(cambios, listos, desde, all('MARKETING_VERSION' in l for l in lineas))
            motivo += f' desde {desde[:7]}'
        except subprocess.CalledProcessError as e:
            elegidos, motivo = dict.fromkeys(listos), f'no se pudo comparar ({e.stderr.strip()})'
    elegidos = {t: n for t, n in elegidos.items() if n is None or n}
    # Sin cambios en ningún examen se hace uno, para comprobar que la pantalla sigue bien.
    ids = '' if examenes is None else ','.join(sorted(t.lower() for t in examenes)) or 'fracciones'
    matriz = [] if solo_clases else [{'parte': 'recorrido', 'pruebas': '', 'clases': '', 'examenes': ids}]
    for i, g in enumerate(repartir(elegidos, listos)):
        numeros = ';'.join(f"{t.lower()}:{','.join(map(str, sorted(elegidos[t])))}" for t in g if elegidos[t] is not None)
        matriz.append({'parte': f'clases-{i + 1}', 'pruebas': ' '.join(f'testClasesDe{t}' for t in g), 'clases': numeros, 'examenes': ''})
    total = sum(listos[t] if n is None else len(n) for t, n in elegidos.items())
    print(f'{motivo}: {total} de {sum(listos.values())} clases', *[f"  {m['parte']}: {m['pruebas']} {m['clases']}{' exámenes: ' + (m['examenes'] or 'todos') if m['parte'] == 'recorrido' and not probado else ''}" for m in matriz], sep='\n')
    if salida := os.environ.get('GITHUB_OUTPUT'):
        with open(salida, 'a', encoding='utf-8') as f:
            f.write(f'matriz={json.dumps(matriz)}\ncompleta={str(total == sum(listos.values()) and not ids).lower()}\nprobado={str(probado).lower()}\n')


if __name__ == '__main__':
    main()
