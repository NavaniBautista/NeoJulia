### A Pluto.jl notebook ###
# v1.0.4

#> [frontmatter]
#> tags = ["teoría de categorías", "gráficas", "pushouts", "sistemas dinámicos", "Julia"]
#> title = "Pensar en relaciones"
#> description = "De las gráficas a las categorías, con Julia: una lectura comentada e interactiva de «Relational Thinking»."
#> date = "2026-12-22"
#> language = "es"
#> image = "https://raw.githubusercontent.com/NavaniBautista/NeoJulia/main/img/pensar-en-relaciones.png"
#> 
#>     [[frontmatter.author]]
#>     name = "NeoCats"

using Markdown
using InteractiveUtils

# This Pluto notebook uses @bind for interactivity. When running this notebook outside of Pluto, the following 'mock version' of @bind gives bound variables a default value (instead of an error).
macro bind(def, element)
    #! format: off
    return quote
        local iv = try Base.loaded_modules[Base.PkgId(Base.UUID("6e696c72-6542-2067-7265-42206c756150"), "AbstractPlutoDingetjes")].Bonds.initial_value catch; b -> missing; end
        local el = $(esc(element))
        global $(esc(def)) = Core.applicable(Base.get, el) ? Base.get(el) : iv(el)
        el
    end
    #! format: on
end

# ╔═╡ bf57a44a-cd20-5ba3-a63d-9acb8bdbce03
html"""<style>@font-face { font-family: 'CM Serif'; font-weight: normal; font-style: normal; font-display: swap;
  src: local('CMU Serif'), url('https://cdn.jsdelivr.net/gh/bitmaks/cm-web-fonts@333f55ec19733c28cdc43567ecf72eafd6b0af61/font/Serif/cmunrm.woff') format('woff'), url('https://cdn.jsdelivr.net/gh/aaaakshat/cm-web-fonts@333f55ec19733c28cdc43567ecf72eafd6b0af61/font/Serif/cmunrm.woff') format('woff'); }
@font-face { font-family: 'CM Serif'; font-weight: bold; font-style: normal; font-display: swap;
  src: local('CMU Serif'), url('https://cdn.jsdelivr.net/gh/bitmaks/cm-web-fonts@333f55ec19733c28cdc43567ecf72eafd6b0af61/font/Serif/cmunbx.woff') format('woff'), url('https://cdn.jsdelivr.net/gh/aaaakshat/cm-web-fonts@333f55ec19733c28cdc43567ecf72eafd6b0af61/font/Serif/cmunbx.woff') format('woff'); }
@font-face { font-family: 'CM Serif'; font-weight: normal; font-style: italic; font-display: swap;
  src: local('CMU Serif'), url('https://cdn.jsdelivr.net/gh/bitmaks/cm-web-fonts@333f55ec19733c28cdc43567ecf72eafd6b0af61/font/Serif/cmunti.woff') format('woff'), url('https://cdn.jsdelivr.net/gh/aaaakshat/cm-web-fonts@333f55ec19733c28cdc43567ecf72eafd6b0af61/font/Serif/cmunti.woff') format('woff'); }
@font-face { font-family: 'CM Serif'; font-weight: bold; font-style: italic; font-display: swap;
  src: local('CMU Serif'), url('https://cdn.jsdelivr.net/gh/bitmaks/cm-web-fonts@333f55ec19733c28cdc43567ecf72eafd6b0af61/font/Serif/cmunbi.woff') format('woff'), url('https://cdn.jsdelivr.net/gh/aaaakshat/cm-web-fonts@333f55ec19733c28cdc43567ecf72eafd6b0af61/font/Serif/cmunbi.woff') format('woff'); }
@font-face { font-family: 'CM Mono'; font-weight: normal; font-style: normal; font-display: swap;
  src: local('CMU Typewriter'), url('https://cdn.jsdelivr.net/gh/bitmaks/cm-web-fonts@333f55ec19733c28cdc43567ecf72eafd6b0af61/font/Typewriter/cmuntt.woff') format('woff'), url('https://cdn.jsdelivr.net/gh/aaaakshat/cm-web-fonts@333f55ec19733c28cdc43567ecf72eafd6b0af61/font/Typewriter/cmuntt.woff') format('woff'); }
/* ════════════ VARIABLES ════════════ */
:root {
  --tex: 'CM Serif', 'Latin Modern Roman', 'CMU Serif', 'Computer Modern Serif', 'STIX Two Text', Georgia, serif;
  --tt: 'CM Mono', 'Latin Modern Mono', 'CMU Typewriter Text', 'JuliaMono', ui-monospace, monospace;
  --tinta: #1b1b1f;
  --tinta-suave: #4a4a52;
  --regla: #1b1b1f;
  --papel: #fffefa;
  --papel-2: #f7f3ea;
  --azul: #1d4f91;
  --rojo: #9b1d20;
  --verde: #2b6a4a;
  --morado: #5d3a8c;
  --ambar: #a2620a;
  --enlace: #1d4f91;
  /* Figuras: c1…c12 pintan vértices y flechas; «sobre» es la letra que va encima de un color */
  --c1: #b03a2e; --c2: #1d4f91; --c3: #2b6a4a; --c4: #5d3a8c; --c5: #a2620a; --c6: #16807a;
  --c7: #c2185b; --c8: #4a6b1f; --c9: #7b3f00; --c10: #2f5f8a; --c11: #8e244d; --c12: #566573;
  --sobre: #ffffff; --borde-nodo: #ffffff; --tenue: #a59d8e; --halo: #e9c46a; --oro: #c9a227;
  --pieza: #f4efe4; --pieza-2: #fbf8f1; --rojo-claro: #f6dedc; --verde-claro: #e3f1e8; --morado-claro: #efe7f7;
}
@media (prefers-color-scheme: dark) {
  :root { --tinta: #ece9e1; --tinta-suave: #c5c1b7; --regla: #ece9e1; --papel: #1f1f22; --papel-2: #2a2a2e;
          --azul: #8fb4ec; --rojo: #f08a8c; --verde: #8fd1ae; --morado: #c6a8f0; --ambar: #f0c070; --enlace: #9cc0f5;
          --c1: #f0867a; --c2: #8ab4f0; --c3: #86cfa6; --c4: #c3a2f0; --c5: #f0b862; --c6: #6fd0c8;
          --c7: #f58ab5; --c8: #b4d37a; --c9: #d9a06b; --c10: #93bfe6; --c11: #e98fb0; --c12: #b4c0ca;
          --sobre: #17171a; --borde-nodo: var(--main-bg-color, #1f1f1f); --tenue: #8d8678; --halo: #7d6220; --oro: #e6c04a;
          --pieza: #35322b; --pieza-2: #2b2926; --rojo-claro: #4a2a28; --verde-claro: #223a2e; --morado-claro: #3a2f4a; }
}

/* ════════════ PÁGINA ════════════ */
html { hyphens: auto; }
body:not(.fake_class) main { max-width: 780px; }
@media (min-width: 1100px) {
  body:not(.fake_class) main { margin-left: max(24px, calc(50vw - 690px)); margin-right: auto; }
}
@media (min-width: 1380px) {
  body:not(.fake_class) main { margin-left: max(270px, calc(50vw - 560px)); }
}

/* ════════════ TEXTO ════════════ */
pluto-output .markdown, pluto-output .tx, .tx {
  font-family: var(--tex); color: var(--tinta);
  font-size: 1.13rem; line-height: 1.52;
  font-variant-ligatures: common-ligatures;
}
pluto-output .markdown p { text-align: justify; hyphens: auto; }
pluto-output .markdown li, pluto-output .markdown li p { text-align: left; hyphens: auto; }
pluto-output .markdown p { margin: .55em 0; }
pluto-output .markdown strong { font-weight: bold; }
pluto-output .markdown em { font-style: italic; }
pluto-output .markdown a { color: var(--enlace); text-decoration: none; overflow-wrap: anywhere; }
pluto-output .markdown a:hover { text-decoration: underline; }
pluto-output .markdown code {
  font-family: var(--tt); font-size: .93em; background: none; padding: 0; color: var(--tinta);
}
pluto-output .markdown pre code { font-family: 'JuliaMono', var(--tt); font-size: .86rem; }
pluto-output .markdown pre { background: var(--papel-2); border-radius: 0; border-left: 2px solid var(--tinta-suave); }
pluto-output .markdown p.tex { overflow-x: auto; overflow-y: hidden; padding: .15em 0; }
pluto-editor.static_preview .edit_or_run { position: absolute; }
pluto-output .markdown blockquote {
  border-left: none; margin: 1em 2.2em; font-style: normal; color: var(--tinta);
}

/* Títulos al estilo de un libro */
pluto-output .markdown h1, pluto-output .markdown h2, pluto-output .markdown h3, pluto-output .markdown h4 {
  font-family: var(--tex); color: var(--tinta); border: none; letter-spacing: 0;
}
pluto-output .markdown h2 { font-size: 1.5rem; font-weight: bold; margin: 1.7em 0 .5em; }
pluto-output .markdown h2, .capitulo h1 { scroll-margin-top: 60px; }
pluto-output .markdown h3 { font-size: 1.22rem; font-weight: bold; margin: 1.4em 0 .4em; }
pluto-output .markdown h4 { font-size: 1.08rem; font-weight: bold; font-style: italic; margin: 1.1em 0 .3em; }

/* Tablas tipo booktabs */
pluto-output .markdown table { border-collapse: collapse; margin: 1em auto; font-size: 1.02rem; border-top: 1.6px solid var(--regla); border-bottom: 1.6px solid var(--regla); }
pluto-output .markdown thead th { border-bottom: .8px solid var(--regla) !important; font-weight: bold; }
pluto-output .markdown th, pluto-output .markdown td { font-family: var(--tex); font-size: 1em; line-height: 1.38; border: none !important; padding: .32em .9em !important; background: none !important; text-align: left; }
pluto-output .markdown tbody tr:nth-child(even) { background: none !important; }

/* ════════════ ENTORNOS TIPO amsthm (admoniciones de Markdown) ════════════ */
pluto-output .markdown div.admonition {
  background: none; border: none; border-radius: 0; box-shadow: none;
  padding: 0; margin: 1.05em 0; color: var(--tinta);
}
pluto-output .markdown div.admonition > .admonition-title {
  background: none; color: var(--tinta); font-family: var(--tex); font-size: 1em;
  padding: 0; margin: 0; border: none; display: inline; font-weight: bold;
}
pluto-output .markdown div.admonition > .admonition-title::before { content: none; display: none; }
pluto-output .markdown div.admonition > .admonition-title::after { content: ". "; }
pluto-output .markdown div.admonition > .admonition-title + p { display: inline; }
pluto-output .markdown div.admonition > p:last-child { margin-bottom: 0; }
pluto-output .markdown div.admonition p, pluto-output .markdown div.admonition li { text-align: left; }

/* Definición: recta, con filete azul */
pluto-output .markdown div.admonition.definicion { border-left: 2.2px solid var(--azul); padding-left: .9em; }
pluto-output .markdown div.admonition.definicion > .admonition-title { color: var(--azul); }
/* Teorema / proposición / lema / corolario: cuerpo en itálica */
pluto-output .markdown div.admonition.teorema { border-left: 2.2px solid var(--rojo); padding-left: .9em; font-style: italic; }
pluto-output .markdown div.admonition.teorema > .admonition-title { color: var(--rojo); font-style: normal; }
pluto-output .markdown div.admonition.teorema code, pluto-output .markdown div.admonition.teorema mjx-container { font-style: normal; }
/* Demostración: "Demostración." en itálica y ∎ al final */
pluto-output .markdown div.admonition.demostracion > .admonition-title { font-weight: normal; font-style: italic; }
pluto-output .markdown div.admonition.demostracion > *:last-child::after { content: "  ∎"; float: right; }
/* Ejemplo y observación */
pluto-output .markdown div.admonition.ejemplo { border-left: 2.2px solid var(--verde); padding-left: .9em; }
pluto-output .markdown div.admonition.ejemplo > .admonition-title { color: var(--verde); }
pluto-output .markdown div.admonition.observacion > .admonition-title { font-weight: normal; font-style: italic; }
/* Rompecabezas del libro y ejercicios: caja de papel */
pluto-output .markdown div.admonition.rompecabezas, pluto-output .markdown div.admonition.ejercicio {
  background: var(--papel-2); padding: .75em 1em; border-top: 1.2px solid var(--regla); border-bottom: 1.2px solid var(--regla);
}
pluto-output .markdown div.admonition.rompecabezas > .admonition-title, pluto-output .markdown div.admonition.ejercicio > .admonition-title { font-variant: small-caps; letter-spacing: .04em; }
/* Pausa para pensar: filete punteado */
pluto-output .markdown div.admonition.pausa { border: 1.2px dashed var(--tinta-suave); padding: .7em 1em; }
pluto-output .markdown div.admonition.pausa > .admonition-title { font-variant: small-caps; letter-spacing: .04em; }
/* Idea clave */
pluto-output .markdown div.admonition.clave { background: var(--papel-2); padding: .7em 1em; border-left: 3.5px solid var(--tinta); }
pluto-output .markdown div.admonition.clave > .admonition-title { font-variant: small-caps; letter-spacing: .04em; }
/* Cuidado y tesis */
pluto-output .markdown div.admonition.cuidado { border-left: 2.2px solid var(--ambar); padding-left: .9em; }
pluto-output .markdown div.admonition.cuidado > .admonition-title { color: var(--ambar); }
pluto-output .markdown div.admonition.tesis { border-left: 2.2px solid var(--morado); padding-left: .9em; }
pluto-output .markdown div.admonition.tesis > .admonition-title { color: var(--morado); }
pluto-output .markdown div.admonition.rigor { border: 1.4px solid var(--rojo); padding: .75em 1em; }
pluto-output .markdown div.admonition.rigor > .admonition-title { color: var(--rojo); font-variant: small-caps; letter-spacing: .04em; }
/* Resumen del capítulo */
pluto-output .markdown div.admonition.resumen { margin: 1.6em 2.2em; font-size: .97em; }
pluto-output .markdown div.admonition.resumen > .admonition-title { display: block; text-align: center; font-variant: small-caps; letter-spacing: .06em; margin-bottom: .3em; }
pluto-output .markdown div.admonition.resumen > .admonition-title::after { content: ""; }
pluto-output .markdown div.admonition.resumen > .admonition-title + p { display: block; }
/* Respuestas automáticas */
pluto-output .markdown div.admonition.correct, pluto-output .markdown div.admonition.danger, pluto-output .markdown div.admonition.info {
  padding: .55em .9em; border-left: 3px solid var(--verde); background: color-mix(in srgb, var(--verde) 7%, transparent);
}
pluto-output .markdown div.admonition.danger { border-left-color: var(--rojo); background: color-mix(in srgb, var(--rojo) 7%, transparent); }
pluto-output .markdown div.admonition.info { border-left-color: var(--azul); background: color-mix(in srgb, var(--azul) 6%, transparent); }

/* ════════════ NOTAS AL MARGEN (\marginpar) ════════════ */
pluto-output .markdown div.admonition.margen, .margen-html {
  font-size: .86rem; line-height: 1.38; color: var(--tinta-suave); font-family: var(--tex);
  border-top: .8px solid var(--tinta-suave); padding-top: .35em; margin: .6em 0 .8em;
}
pluto-output .markdown div.admonition.margen > .admonition-title { font-weight: normal; font-style: italic; color: var(--tinta-suave); }
pluto-output .markdown div.admonition.margen p { text-align: left; }
@media (min-width: 1100px) {
  pluto-output .markdown div.admonition.margen, .margen-html {
    position: absolute; right: -300px; width: 262px; margin-top: .2em;
  }
}

/* ════════════ CAPÍTULOS ════════════ */
.capitulo { font-family: var(--tex); color: var(--tinta); margin: 3.2rem 0 1rem; }
.capitulo .cap-num { font-variant: small-caps; letter-spacing: .12em; font-size: 1.05rem; color: var(--tinta-suave); }
.capitulo h1 { font-family: var(--tex) !important; font-weight: bold; font-size: 2.35rem !important; line-height: 1.12; margin: .15em 0 .45em !important; border: none !important; color: var(--tinta) !important; }
.capitulo .cap-regla { height: 1.6px; background: var(--regla); margin: .2em 0 1em; }
.capitulo .epigrafe { margin: 0 0 1.2em auto; max-width: 62%; text-align: right; font-style: italic; font-size: 1rem; line-height: 1.4; }
.capitulo .epigrafe small { display: block; font-style: normal; font-variant: small-caps; margin-top: .3em; color: var(--tinta-suave); }
.capitulo .cap-libro { font-size: .92rem; color: var(--tinta-suave); }
.capitulo .cap-metas { font-size: 1rem; margin-top: .7em; }
.capitulo .cap-metas ul { margin: .2em 0 0 1.2em; padding: 0; }

/* ════════════ FIGURAS ════════════ */
figure.figura { margin: 1.1em auto; text-align: center; }
figure.figura figcaption { font-family: var(--tex); font-size: .95rem; color: var(--tinta); margin: .45em auto 0; max-width: 88%; text-align: center; line-height: 1.35; }
figure.figura figcaption b { font-weight: bold; }
.lienzo-marco { display: flex; justify-content: center; position: relative; }
.pausa-anim { position: absolute; top: 0; right: 0; width: 30px; height: 26px; padding: 0; border: none; border-radius: 3px; background: transparent; color: var(--tinta-suave);
  font-size: 12px; line-height: 26px; letter-spacing: -1px; cursor: pointer; opacity: 0; transition: opacity .15s; }
.lienzo-marco:hover > .pausa-anim, .pausa-anim:focus-visible, .en-pausa > .pausa-anim { opacity: 1; }
.pausa-anim:hover { background: var(--papel-2); color: var(--tinta); }
@media (hover: none) { .pausa-anim { opacity: .6; } }
.con-halo { paint-order: stroke; stroke: var(--main-bg-color, #fff); stroke-width: 4px; stroke-linejoin: round; }
.lienzo-marco svg { max-width: 100%; height: auto; }
.lado-a-lado { display: flex; flex-wrap: wrap; gap: 1rem; align-items: flex-start; justify-content: center; }
.lado-a-lado > * { flex: 1 1 280px; min-width: 0; }

/* ════════════ OBJETOS MATEMÁTICOS ════════════ */
.instancia { font-family: var(--tex); margin: .8em 0; }
.instancia-titulo { font-size: 1rem; margin-bottom: .35em; }
.instancia-titulo .ok { color: var(--verde); margin-left: .5em; }
.instancia-titulo .mal { color: var(--rojo); margin-left: .5em; }
.instancia-cuerpo { display: flex; flex-wrap: wrap; gap: 1rem; align-items: center; justify-content: center; }
.instancia-cuerpo > div { flex: 1 1 300px; min-width: 0; }
.instancia-cuerpo > div.ancho { flex-basis: 100%; }
table.datos { border-collapse: collapse; margin: .4em auto; font-family: var(--tex); font-size: .98rem; border-top: 1.4px solid var(--regla); border-bottom: 1.4px solid var(--regla); }
table.datos th { text-align: right; padding: .25em .7em; font-weight: normal; font-style: italic; white-space: nowrap; border: none !important; background: none !important; }
pluto-output table.datos td { font-family: var(--tex); font-size: 1em; padding: .25em .7em; border: none !important; background: none !important; }
.mapa { white-space: nowrap; margin-right: .5em; }
.mini-titulo { font-family: var(--tex); font-size: .92rem; color: var(--tinta-suave); text-align: center; margin: .3em 0; }
.problemas { font-family: var(--tex); font-size: .98rem; border-left: 2.2px solid var(--rojo); padding: .3em .9em; }
.problemas ul { margin: .3em 0 0 1.1em; padding: 0; }
.falla { font-family: var(--tex); border: 1.4px solid var(--rojo); padding: .7em 1em; margin: .8em 0; }
.falla ul { margin: .4em 0 .4em 1.2em; padding: 0; }
.vacio { font-family: var(--tex); font-style: italic; text-align: center; padding: .8em; color: var(--tinta-suave); }
.contador { font-family: var(--tex); text-align: center; font-size: 1rem; margin: .4em 0; }
.galeria-morfismos { display: grid; grid-template-columns: repeat(auto-fill, minmax(230px, 1fr)); gap: .6rem; }
.galeria-morfismo { text-align: center; font-family: var(--tex); font-size: .9rem; }
.comprobacion { font-family: var(--tex); margin: .8em 0; border-top: 1.4px solid var(--regla); border-bottom: 1.4px solid var(--regla); padding: .4em .2em; }
.comprobacion .comp-titulo { font-variant: small-caps; letter-spacing: .04em; margin-bottom: .2em; }
.comprobacion table { width: 100%; border-collapse: collapse; }
.comprobacion table { border: none; margin: 0; }
pluto-output .comprobacion td { font-family: var(--tex); padding: .2em .4em; border: none !important; background: none !important; font-size: .98rem; line-height: 1.35; }
pluto-output .comprobacion td.ok { color: var(--verde); width: 1.5em; }
pluto-output .comprobacion td.mal { color: var(--rojo); width: 1.5em; }
.comprobacion td.num { text-align: right; white-space: nowrap; color: var(--tinta-suave); }
.ecuaciones { font-family: var(--tex); text-align: center; font-size: 1rem; margin-top: .3em; }
.tenue { color: var(--tinta-suave); }

/* ════════════ CONTROLES ════════════ */
.campo-texto { font-family: var(--tt); font-size: 1rem; padding: .25em .5em; border: 1px solid var(--tinta-suave); border-radius: 2px; background: var(--papel); color: var(--tinta); }
.opciones { display: flex; flex-direction: column; gap: .25em; font-family: var(--tex); }
.opciones.fila { flex-direction: row; flex-wrap: wrap; gap: .4em 1.4em; }
.opc { cursor: pointer; display: inline-flex; align-items: baseline; gap: .4em; }
.deslizador { display: inline-flex; align-items: center; gap: .6em; font-family: var(--tex); }
.deslizador input { accent-color: var(--azul); width: 220px; }
.deslizador output { min-width: 2.5em; font-variant-numeric: tabular-nums; }
pluto-output details.plegable { font-family: var(--tex); margin: .7em 0; border: 1px solid color-mix(in srgb, var(--tinta-suave) 35%, transparent); border-radius: 3px; padding: .4em .8em; }
pluto-output details.plegable summary { cursor: pointer; font-family: var(--tex); font-weight: normal; font-style: italic; font-size: 1.05rem; color: var(--azul); border: none; padding: .1em 0; margin: 0; }
pluto-output details.plegable summary:hover { background: none; color: var(--enlace); text-decoration: underline; }
pluto-output details.plegable[open] summary { margin-bottom: .5em; }
.pregunta { font-family: var(--tex); font-size: 1.08rem; color: var(--tinta); margin: .5em 0 .8em; }
.pregunta [hidden], .cuadros [hidden] { display: none !important; }
.casillas { display: flex; flex-wrap: wrap; gap: .5em 1.4em; align-items: center; }
.casilla { display: inline-flex; align-items: center; gap: .45em; }
.casilla input { font-family: var(--tt); font-size: 1rem; padding: .22em .5em; border: 1px solid var(--tinta-suave); border-radius: 3px; background: var(--papel); color: var(--tinta); }
.casillas button, .cuadros .mando button { font-family: var(--tex); font-size: 1rem; padding: .16em .8em; border: 1px solid var(--tinta-suave); border-radius: 3px; background: var(--papel); color: var(--tinta); cursor: pointer; }
.casillas button:hover, .cuadros .mando button:hover:not(:disabled), .editor button:hover { background: var(--papel-2); }
.examen ol { margin: 0; padding: 0 0 0 1.5em; font-family: var(--tex); font-size: 1.13rem; }
.examen li { margin: 0 0 1.1em; }
.examen .marcador { font-family: var(--tex); font-variant: small-caps; letter-spacing: .04em; font-size: 1.15rem; text-align: right; border-top: 1.2px solid var(--regla); padding-top: .4em; }
.cuadros { margin: .8em 0; }
.cuadros .mando { display: flex; flex-wrap: wrap; gap: .3em .6em; align-items: center; justify-content: center; font-family: var(--tex); font-size: 1.08rem; color: var(--tinta); margin-bottom: .5em; }
.cuadros .mando label { display: inline-flex; align-items: center; gap: .6em; }
.cuadros .mando input { accent-color: var(--azul); width: 190px; }
.cuadros .mando button:disabled { opacity: .35; cursor: default; }
.cuadros output { min-width: 2.2em; font-variant-numeric: tabular-nums; }
.clases { font-size: 1rem; text-align: center; }
.matriz { flex: 0 1 auto !important; }
pluto-output .matriz table { width: auto; margin: 0 auto; border: none; border-left: 1.6px solid var(--regla); border-right: 1.6px solid var(--regla); border-radius: 7px; border-collapse: separate; border-spacing: 2px; padding: 2px 5px; }
pluto-output .matriz td { font-family: var(--tex); font-size: 1.02rem; width: 1.5em; height: 1.5em; padding: 0; text-align: center; border: none !important; }
pluto-output .matriz td.cero { color: var(--tenue); }
pluto-output .matriz td.diag { background: color-mix(in srgb, var(--c5) 24%, transparent) !important; border-radius: 3px; font-weight: bold; }
.solo-linea { display: none; }
/* En la página en línea, las celdas escondidas que no muestran nada no dejan hueco */
pluto-editor.static_preview pluto-cell.code_folded:has(> pluto-output[mime="text/plain"] > assignee:empty + div:empty) { display: none; }
pluto-editor.static_preview .solo-linea { display: block; font-family: var(--tex); font-style: italic; font-size: .98rem; color: var(--tinta-suave); margin: .5em 0; }
.clases .fundidos { color: var(--ambar); font-weight: normal; }
ul.cosas { max-width: 460px; margin: .2em auto 0; font-size: 1rem; }

/* ════════════ EDITOR DE GRÁFICAS ════════════ */
.editor { font-family: var(--tex); border-top: 1.4px solid var(--regla); border-bottom: 1.4px solid var(--regla); padding: .4em 0; }
.editor svg { display: block; margin: 0 auto; max-width: 100%; height: auto; }
.editor svg.lienzo { background: var(--papel-2); cursor: crosshair; touch-action: none; }
.editor svg.lienzo.borrando { cursor: not-allowed; outline: 1.5px dashed var(--rojo); }
.editor svg.mapas { margin-top: .6em; }
.editor .datos-vivos { font-family: 'JuliaMono', var(--tt); font-size: .92rem; text-align: center; white-space: pre-wrap; margin-top: .7em; color: var(--tinta); }
.editor button[aria-pressed="true"] { background: var(--rojo); color: var(--papel); border-color: var(--rojo); }
.bonds_disabled bond:has(> .editor) { opacity: 1 !important; filter: none !important; }
.editor .barra { display: flex; flex-wrap: wrap; gap: .6em; justify-content: center; align-items: center; margin-top: .4em; font-size: .95rem; }
.editor button { font-family: var(--tex); font-size: .95rem; padding: .15em .7em; border: 1px solid var(--tinta-suave); background: var(--papel); color: var(--tinta); border-radius: 2px; cursor: pointer; }
.editor .ayuda { color: var(--tinta-suave); font-style: italic; }

/* ════════════ PORTADA ════════════ */
.portada { font-family: var(--tex); color: var(--tinta); text-align: center; padding: 2.5rem 0 1rem; hyphens: none; text-wrap: balance; }
.portada .serie { font-variant: small-caps; letter-spacing: .14em; font-size: 1rem; color: var(--tinta-suave); }
.portada h1 { font-family: var(--tex) !important; font-size: 3.1rem !important; font-weight: bold; margin: .35em 0 .15em !important; border: none !important; line-height: 1.05; color: var(--tinta) !important; }
.portada .subtitulo { font-size: 1.35rem; font-style: italic; margin-bottom: 1.4em; }
.portada .autores { font-size: 1.1rem; line-height: 1.5; }
.portada .fecha { font-size: 1.05rem; margin-top: .7em; }
.portada .lienzo-marco { margin: 1.4em auto .6em; }
.resumen-portada { font-family: var(--tex); max-width: 600px; margin: 1.2em auto 2em; font-size: 1.02rem; line-height: 1.48; text-align: justify; hyphens: auto; }
.resumen-portada .titulo { text-align: center; font-weight: bold; font-variant: small-caps; letter-spacing: .06em; margin-bottom: .4em; }

/* ════════════ ÍNDICE GENERAL ════════════ */
.indice-general { font-family: var(--tex); max-width: 640px; margin: 1em auto 2.5em; }
.indice-general h2 { font-family: var(--tex) !important; font-size: 1.6rem !important; font-weight: bold; border: none !important; margin-bottom: .6em !important; }
.indice-general .linea { display: flex; align-items: baseline; gap: .5em; cursor: pointer; padding: .06em 0; }
.indice-general .linea:hover .t { color: var(--enlace); }
.indice-general .linea .n { min-width: 2.6em; }
.indice-general .linea .puntos { flex: 1; border-bottom: 1.5px dotted var(--tinta-suave); transform: translateY(-.25em); }
.indice-general .cap { font-weight: bold; margin-top: .7em; }
.indice-general .sec { margin-left: 2.6em; font-size: .98rem; }
.indice-general .sec .n { min-width: 2.4em; }

/* ════════════ ÍNDICE FLOTANTE ════════════ */
nav.indice-flotante .panel { font-family: var(--tex); font-size: .9rem; line-height: 1.3; color: var(--tinta); overflow-y: auto; }
nav.indice-flotante .tit { font-variant: small-caps; letter-spacing: .08em; margin-bottom: .5em; color: var(--tinta-suave); }
nav.indice-flotante a { display: block; color: var(--tinta-suave); text-decoration: none; padding: .14em 0 .14em .6em; border-left: 1.5px solid transparent; cursor: pointer; }
nav.indice-flotante a.sec { padding-left: 1.5em; font-size: .84rem; }
nav.indice-flotante a.activo { color: var(--tinta); border-left-color: var(--tinta); }
nav.indice-flotante a:hover { color: var(--enlace); }
@media (min-width: 1380px) {
  nav.indice-flotante .abre { display: none; }
  nav.indice-flotante .panel { position: fixed; left: 18px; top: 84px; width: 228px; max-height: calc(100vh - 120px); z-index: 20; }
}
@media (max-width: 1379px) {
  nav.indice-flotante .abre { position: fixed; left: 12px; bottom: 12px; z-index: 31; font-family: var(--tex); font-size: 1rem; padding: .4em .9em;
    border: 1px solid var(--tinta-suave); border-radius: 20px; background: var(--papel); color: var(--tinta); box-shadow: 0 2px 8px #0003; cursor: pointer; }
  nav.indice-flotante .panel { display: none; }
  nav.indice-flotante.abierto .panel { display: block; position: fixed; left: 12px; bottom: 62px; width: min(340px, calc(100vw - 24px)); max-height: min(70vh, 640px); box-sizing: border-box;
    z-index: 30; padding: .9em 1em; background: var(--papel); border: 1px solid var(--tinta-suave); border-radius: 6px; box-shadow: 0 4px 18px #0004; font-size: 1rem; }
  nav.indice-flotante.abierto a.sec { font-size: .94rem; }
}

/* ════════════ PIE ════════════ */
.pie { font-family: var(--tex); text-align: center; color: var(--tinta-suave); font-size: .95rem; margin: 3em 0 1em; padding-top: 1em; border-top: .8px solid var(--tinta-suave); }

@media (max-width: 640px) {
  pluto-output .markdown p, pluto-output .markdown li { text-align: left; }
  pluto-output .markdown blockquote, pluto-output .markdown div.admonition.resumen { margin-left: .4em; margin-right: .4em; }
  .portada h1 { font-size: 2.3rem !important; }
  .capitulo h1 { font-size: 1.9rem !important; }
  .capitulo .epigrafe { max-width: 88%; }
  .mapa { white-space: normal; }
  pluto-output .markdown th, pluto-output .markdown td { padding: .3em .45em !important; }
}
@media print { nav.indice-flotante, .pausa-anim { display: none !important; } }
</style>
<nav class="indice-flotante" aria-label="Contenido"><button type="button" class="abre" aria-expanded="false">☰ Contenido</button><div class="panel"><div class="tit">Contenido</div><div class="lista"></div></div></nav>
<script>
document.documentElement.lang = 'es';
const nav = currentScript.parentElement.querySelector('nav.indice-flotante');
const lista = nav.querySelector('.lista'), panel = nav.querySelector('.panel'), abre = nav.querySelector('.abre');
function abrir(si) {
  nav.classList.toggle('abierto', si);
  abre.setAttribute('aria-expanded', si);
  const a = lista.querySelector('.activo');
  if (si && a) panel.scrollTop = a.offsetTop - panel.clientHeight / 2;
}
abre.addEventListener('click', () => abrir(!nav.classList.contains('abierto')));
const alTeclear = e => { if (e.key === 'Escape') abrir(false); };
const alTocarFuera = e => { if (!nav.contains(e.target)) abrir(false); };
document.addEventListener('keydown', alTeclear);
document.addEventListener('pointerdown', alTocarFuera);
// Cada título tiene su dirección: #capitulo-5, #5.3, #apendice-a…
const clave = h => {
  const num = h.closest('.capitulo') ? h.closest('.capitulo').querySelector('.cap-num').textContent : h.textContent.split(' ')[0];
  return num.trim().toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/\s+/g, '-');
};
// Ir a un título. El código de las celdas se dibuja al acercarse y empuja la página,
// así que al llegar se corrige el lugar (a menos que la persona ya esté moviendo la página).
let soltar = () => {};
function irA(h, alAbrir) {
  soltar();
  h.scrollIntoView({ behavior: alAbrir || menosMovimiento.matches ? 'auto' : 'smooth', block: 'start' });
  const minimo = Date.now() + (alAbrir ? 5000 : 0), margen = parseFloat(getComputedStyle(h).scrollMarginTop) || 0;
  let antes = NaN, intentos = 0;
  const reloj = setInterval(() => {
    const y = h.getBoundingClientRect().top;
    if (Math.abs(y - antes) < 2) {
      if (Math.abs(y - margen) > 4 && ++intentos < 12) h.scrollIntoView({ block: 'start' });
      else if (Date.now() > minimo) soltar();
    }
    antes = y;
  }, 120);
  const gestos = ['wheel', 'touchstart', 'pointerdown', 'keydown'], estos = () => soltar();
  soltar = () => { clearInterval(reloj); gestos.forEach(g => window.removeEventListener(g, estos)); };
  gestos.forEach(g => window.addEventListener(g, estos, { passive: true }));
}
let firma = '', llegue = false;
function titulos() {
  return Array.from(document.querySelectorAll('pluto-output .capitulo h1, pluto-output .markdown h2'))
    .filter(h => !h.closest('.indice-general') && !h.closest('.portada'));
}
function construir() {
  const hs = titulos();
  const nueva = hs.map(h => h.textContent).join('|');
  if (nueva === firma) return;
  firma = nueva;
  lista.innerHTML = '';
  hs.forEach(h => {
    const a = document.createElement('a');
    a.textContent = h.textContent;
    a.href = '#' + clave(h);
    if (h.tagName === 'H2') a.className = 'sec';
    a.addEventListener('click', e => { e.preventDefault(); abrir(false); history.replaceState(null, '', '#' + clave(h)); irA(h); });
    a._h = h;
    lista.appendChild(a);
  });
  const pedido = llegue || hs.find(h => '#' + clave(h) === decodeURIComponent(location.hash));
  if (pedido && !llegue) { llegue = true; irA(pedido, true); }
}
// Animaciones: solo corren las que se ven, y cada una tiene su botón de pausa.
// Si tu sistema pide menos movimiento, empiezan detenidas en el cuadro que mejor las resume.
const menosMovimiento = window.matchMedia('(prefers-reduced-motion: reduce)');
const vigilante = new IntersectionObserver(entradas => {
  for (const e of entradas) {
    const s = e.target;
    try { e.isIntersecting && s.dataset.pausa !== '1' ? s.unpauseAnimations() : s.pauseAnimations(); } catch (err) {}
  }
}, { rootMargin: '120px' });
function preparar(s) {
  s.dataset.vigilado = '1';
  const marco = s.closest('.lienzo-marco');
  if (marco) {
    const b = document.createElement('button');
    b.type = 'button'; b.className = 'pausa-anim';
    const pintar = () => {
      const p = s.dataset.pausa === '1';
      b.textContent = p ? '▶' : '❚❚';
      b.title = p ? 'Reanudar la animación' : 'Detener la animación';
      b.setAttribute('aria-label', b.title);
      marco.classList.toggle('en-pausa', p);
    };
    b.addEventListener('click', () => {
      s.dataset.pausa = s.dataset.pausa === '1' ? '' : '1';
      s.dataset.pausa === '1' ? s.pauseAnimations() : s.unpauseAnimations();
      pintar();
    });
    marco.appendChild(b);
    if (menosMovimiento.matches) { s.dataset.pausa = '1'; s.pauseAnimations(); s.setCurrentTime(parseFloat(s.dataset.quieto || '0')); }
    pintar();
  }
  vigilante.observe(s);
}
function vigilar() { document.querySelectorAll('pluto-output svg.anim:not([data-vigilado])').forEach(preparar); }
function marcarActivo() {
  const enlaces = Array.from(lista.querySelectorAll('a'));
  let actual = null;
  for (const a of enlaces) { if (a._h && a._h.getBoundingClientRect().top < 140) actual = a; }
  enlaces.forEach(a => a.classList.toggle('activo', a === actual));
}
let reloj = null;
const obs = new MutationObserver(() => {
  clearTimeout(reloj);
  reloj = setTimeout(() => { construir(); vigilar(); marcarActivo(); }, 350);
});
obs.observe(document.body, { childList: true, subtree: true });
const alDesplazar = () => window.requestAnimationFrame(marcarActivo);
window.addEventListener('scroll', alDesplazar, { passive: true });
construir(); vigilar();
if (typeof invalidation !== 'undefined') invalidation.then(() => {
  soltar(); obs.disconnect(); vigilante.disconnect(); window.removeEventListener('scroll', alDesplazar);
  document.removeEventListener('keydown', alTeclear); document.removeEventListener('pointerdown', alTocarFuera);
});
</script>"""

# ╔═╡ 2e35f47d-35ad-54c2-b0b4-fb4ac9fc79d1
html"""
<div class="portada">
  <div class="serie">NeoCats · Cuadernos de matemáticas · Núm. 2</div>
  <h1>Pensar en relaciones</h1>
  <div class="subtitulo">De las gráficas a las categorías, con Julia</div>
  <div class="autores">Una lectura comentada de <i>Relational Thinking: From Abstractions to Applications</i><br>
  (Aguinaldo, Dancstep, Fong y Srinivasan, Topos Institute)<br>
  y de la tesis de Sophie Libkind, <i>Composition and Computation in Dynamical Systems</i> (Stanford, 2023)</div>
  <div class="lienzo-marco"><svg class="anim" data-quieto="6.8" viewBox="0 0 520 330" width="520" height="330" role="img" aria-label="Un cuadrado de pushout que se dibuja solo">
    <g opacity=".22" stroke="var(--c2)" fill="var(--c2)">
      <g><animateTransform attributeName="transform" type="translate" values="0 0; 12 -8; 0 0" dur="12s" repeatCount="indefinite"/>
        <line x1="30" y1="300" x2="62" y2="284" stroke-width="1.3"/><circle cx="30" cy="300" r="4"/><circle cx="62" cy="284" r="4"/><circle cx="48" cy="318" r="4"/><line x1="30" y1="300" x2="48" y2="318" stroke-width="1.3"/></g>
      <g><animateTransform attributeName="transform" type="translate" values="0 0; -10 10; 0 0" dur="14s" repeatCount="indefinite"/>
        <line x1="470" y1="30" x2="500" y2="52" stroke-width="1.3"/><circle cx="470" cy="30" r="4"/><circle cx="500" cy="52" r="4"/></g>
      <g><animateTransform attributeName="transform" type="translate" values="0 0; 8 8; 0 0" dur="10s" repeatCount="indefinite"/>
        <circle cx="470" cy="300" r="4"/><circle cx="498" cy="288" r="4"/><line x1="470" y1="300" x2="498" y2="288" stroke-width="1.3"/></g>
    </g>
    <g font-family="'CM Serif', 'Latin Modern Roman', 'CMU Serif', Georgia, serif" font-style="italic" fill="var(--tinta)" text-anchor="middle">
      <text x="110" y="89" font-size="27">K</text>
      <text x="410" y="89" font-size="27">X</text>
      <text x="110" y="269" font-size="27">Y</text>
      <text x="410" y="269" font-size="27">P</text>
      <text x="260" y="67" font-size="20">f</text>
      <text x="89" y="185" font-size="20">g</text>
      <text x="436" y="185" font-size="20">i<tspan font-size="14" dy="5">X</tspan></text>
      <text x="260" y="297" font-size="20">i<tspan font-size="14" dy="5">Y</tspan></text>
    </g>
    <g fill="none" stroke="var(--tinta)" stroke-width="1.5">
      <path d="M 134 80 L 384 80" pathLength="1" stroke-dasharray="1" stroke-dashoffset="1">
        <animate attributeName="stroke-dashoffset" values="1;0;0;1" keyTimes="0;0.12;0.9;1" dur="9s" repeatCount="indefinite"/></path>
      <path d="M 110 100 L 110 238" pathLength="1" stroke-dasharray="1" stroke-dashoffset="1">
        <animate attributeName="stroke-dashoffset" values="1;1;0;0;1" keyTimes="0;0.06;0.18;0.9;1" dur="9s" repeatCount="indefinite"/></path>
      <path d="M 410 100 L 410 238" pathLength="1" stroke-dasharray="1" stroke-dashoffset="1">
        <animate attributeName="stroke-dashoffset" values="1;1;0;0;1" keyTimes="0;0.16;0.3;0.9;1" dur="9s" repeatCount="indefinite"/></path>
      <path d="M 134 260 L 384 260" pathLength="1" stroke-dasharray="1" stroke-dashoffset="1">
        <animate attributeName="stroke-dashoffset" values="1;1;0;0;1" keyTimes="0;0.22;0.36;0.9;1" dur="9s" repeatCount="indefinite"/></path>
    </g>
    <path d="M 386 80 L 374 75 L 377 80 L 374 85 Z" fill="var(--tinta)" opacity="0"><animate attributeName="opacity" values="0;0;1;1;0" keyTimes="0;0.12;0.14;0.9;1" dur="9s" repeatCount="indefinite"/></path>
    <path d="M 110 240 L 105 228 L 110 231 L 115 228 Z" fill="var(--tinta)" opacity="0"><animate attributeName="opacity" values="0;0;1;1;0" keyTimes="0;0.18;0.20;0.9;1" dur="9s" repeatCount="indefinite"/></path>
    <path d="M 410 240 L 405 228 L 410 231 L 415 228 Z" fill="var(--tinta)" opacity="0"><animate attributeName="opacity" values="0;0;1;1;0" keyTimes="0;0.30;0.32;0.9;1" dur="9s" repeatCount="indefinite"/></path>
    <path d="M 386 260 L 374 255 L 377 260 L 374 265 Z" fill="var(--tinta)" opacity="0"><animate attributeName="opacity" values="0;0;1;1;0" keyTimes="0;0.36;0.38;0.9;1" dur="9s" repeatCount="indefinite"/></path>
    <path d="M 378 222 L 378 236 M 378 222 L 392 222" stroke="var(--tinta)" stroke-width="1.2" fill="none" opacity="0">
      <animate attributeName="opacity" values="0;0;1;1;0" keyTimes="0;0.4;0.46;0.9;1" dur="9s" repeatCount="indefinite"/></path>
    <path id="pt-ruta1" d="M 134 80 L 410 80 L 410 240" fill="none" stroke="none"/>
    <path id="pt-ruta2" d="M 110 100 L 110 260 L 386 260" fill="none" stroke="none"/>
    <circle r="6" fill="var(--c1)" opacity="0">
      <animate attributeName="opacity" values="0;0;1;1;0;0" keyTimes="0;0.42;0.44;0.78;0.8;1" dur="9s" repeatCount="indefinite"/>
      <animateMotion dur="9s" repeatCount="indefinite" keyPoints="0;0;1;1" keyTimes="0;0.44;0.78;1" calcMode="linear"><mpath href="#pt-ruta1"/></animateMotion>
    </circle>
    <circle r="6" fill="var(--c2)" opacity="0">
      <animate attributeName="opacity" values="0;0;1;1;0;0" keyTimes="0;0.42;0.44;0.78;0.8;1" dur="9s" repeatCount="indefinite"/>
      <animateMotion dur="9s" repeatCount="indefinite" keyPoints="0;0;1;1" keyTimes="0;0.44;0.78;1" calcMode="linear"><mpath href="#pt-ruta2"/></animateMotion>
    </circle>
    <circle cx="400" cy="252" r="10" fill="none" stroke="var(--c4)" stroke-width="2" opacity="0">
      <animate attributeName="r" values="10;10;34;34" keyTimes="0;0.78;0.9;1" dur="9s" repeatCount="indefinite"/>
      <animate attributeName="opacity" values="0;0;.9;0;0" keyTimes="0;0.77;0.79;0.9;1" dur="9s" repeatCount="indefinite"/>
    </circle>
    <text x="260" y="325" text-anchor="middle" font-size="17" fill="var(--tinta)" font-family="'CM Serif', 'Latin Modern Roman', 'CMU Serif', Georgia, serif">
      <tspan font-style="italic">f</tspan> ⨟ <tspan font-style="italic">i</tspan><tspan font-size="12" dy="4" font-style="italic">X</tspan><tspan dy="-4"> = </tspan><tspan font-style="italic">g</tspan> ⨟ <tspan font-style="italic">i</tspan><tspan font-size="12" dy="4" font-style="italic">Y</tspan></text>
  </svg></div>
  <div class="fecha">Octubre de 2026 · Edición revisada: diciembre de 2026</div>
</div>
<div class="resumen-portada">
  <div class="titulo">Resumen</div>
  Este cuaderno sigue, capítulo por capítulo, el libro <i>Relational Thinking</i> del Topos Institute: empieza con
  puntos y flechas, los convierte en datos, descubre los <i>esquemas</i> que describen familias enteras de gráficas,
  llega a las <i>categorías</i> y termina con la reescritura de doble pushout, que permite «buscar y reemplazar» en una
  gráfica sin dejar flechas colgantes. Cada definición aparece tres veces: como idea, como enunciado preciso y como
  código de Julia que la comprueba. Un último capítulo lleva las mismas ideas al nivel de una tesis doctoral:
  componer sistemas dinámicos —zorros y conejos, una epidemia— pegando con pushouts. Todo está escrito en Julia
  puro, sin paquetes, y casi todo se puede tocar desde la página: sin instalar nada.
</div>
"""

# ╔═╡ def5f5ea-bea9-59d3-83a7-2026da817772
html"""<div class="indice-general"><h2>Índice</h2><div class="linea cap" data-t="Gráficas dirigidas"><span class="n">0</span><span class="t">Gráficas dirigidas</span><span class="puntos"></span></div><div class="linea sec" data-t="0.1 ¿Qué es una gráfica dirigida?"><span class="n">0.1</span><span class="t">¿Qué es una gráfica dirigida?</span><span class="puntos"></span></div><div class="linea sec" data-t="0.2 ¿Por qué gráficas dirigidas?"><span class="n">0.2</span><span class="t">¿Por qué gráficas dirigidas?</span><span class="puntos"></span></div><div class="linea cap" data-t="Datos"><span class="n">1</span><span class="t">Datos</span><span class="puntos"></span></div><div class="linea sec" data-t="1.1 Introducción"><span class="n">1.1</span><span class="t">Introducción</span><span class="puntos"></span></div><div class="linea sec" data-t="1.2 Mapas de origen y destino"><span class="n">1.2</span><span class="t">Mapas de origen y destino</span><span class="puntos"></span></div><div class="linea sec" data-t="1.3 La importancia de encontrar la abstracción correcta"><span class="n">1.3</span><span class="t">La importancia de encontrar la abstracción correcta</span><span class="puntos"></span></div><div class="linea cap" data-t="Sistemas dinámicos con Kiki y Bouba"><span class="n">2</span><span class="t">Sistemas dinámicos con Kiki y Bouba</span><span class="puntos"></span></div><div class="linea sec" data-t="2.1 Introducción"><span class="n">2.1</span><span class="t">Introducción</span><span class="puntos"></span></div><div class="linea sec" data-t="2.2 Gráficas que cobran vida"><span class="n">2.2</span><span class="t">Gráficas que cobran vida</span><span class="puntos"></span></div><div class="linea sec" data-t="2.3 Focos"><span class="n">2.3</span><span class="t">Focos</span><span class="puntos"></span></div><div class="linea sec" data-t="2.4 Kiki y Bouba"><span class="n">2.4</span><span class="t">Kiki y Bouba</span><span class="puntos"></span></div><div class="linea sec" data-t="2.5 Resumen"><span class="n">2.5</span><span class="t">Resumen</span><span class="puntos"></span></div><div class="linea cap" data-t="Planos (I)"><span class="n">3</span><span class="t">Planos (I)</span><span class="puntos"></span></div><div class="linea sec" data-t="3.1 Introducción"><span class="n">3.1</span><span class="t">Introducción</span><span class="puntos"></span></div><div class="linea sec" data-t="3.2 Planos"><span class="n">3.2</span><span class="t">Planos</span><span class="puntos"></span></div><div class="linea sec" data-t="3.3 Resumen"><span class="n">3.3</span><span class="t">Resumen</span><span class="puntos"></span></div><div class="linea cap" data-t="Planos (II)"><span class="n">4</span><span class="t">Planos (II)</span><span class="puntos"></span></div><div class="linea sec" data-t="4.1 Introducción"><span class="n">4.1</span><span class="t">Introducción</span><span class="puntos"></span></div><div class="linea sec" data-t="4.2 Gráficas reflexivas (en teoría)"><span class="n">4.2</span><span class="t">Gráficas reflexivas (en teoría)</span><span class="puntos"></span></div><div class="linea sec" data-t="4.3 Gráficas no dirigidas"><span class="n">4.3</span><span class="t">Gráficas no dirigidas</span><span class="puntos"></span></div><div class="linea sec" data-t="4.4 Otros esquemas"><span class="n">4.4</span><span class="t">Otros esquemas</span><span class="puntos"></span></div><div class="linea sec" data-t="4.5 Resumen"><span class="n">4.5</span><span class="t">Resumen</span><span class="puntos"></span></div><div class="linea cap" data-t="Categorías"><span class="n">5</span><span class="t">Categorías</span><span class="puntos"></span></div><div class="linea sec" data-t="5.1 Introducción"><span class="n">5.1</span><span class="t">Introducción</span><span class="puntos"></span></div><div class="linea sec" data-t="5.2 Inyecciones de gráficas"><span class="n">5.2</span><span class="t">Inyecciones de gráficas</span><span class="puntos"></span></div><div class="linea sec" data-t="5.3 Morfismos de gráficas"><span class="n">5.3</span><span class="t">Morfismos de gráficas</span><span class="puntos"></span></div><div class="linea sec" data-t="5.4 La categoría de instancias"><span class="n">5.4</span><span class="t">La categoría de instancias</span><span class="puntos"></span></div><div class="linea sec" data-t="5.5 Resumen"><span class="n">5.5</span><span class="t">Resumen</span><span class="puntos"></span></div><div class="linea cap" data-t="Combinar gráficas"><span class="n">6</span><span class="t">Combinar gráficas</span><span class="puntos"></span></div><div class="linea sec" data-t="6.1 Introducción"><span class="n">6.1</span><span class="t">Introducción</span><span class="puntos"></span></div><div class="linea sec" data-t="6.2 Combinar gráficas con memes"><span class="n">6.2</span><span class="t">Combinar gráficas con memes</span><span class="puntos"></span></div><div class="linea sec" data-t="6.3 ¿Qué es un pushout?"><span class="n">6.3</span><span class="t">¿Qué es un pushout?</span><span class="puntos"></span></div><div class="linea sec" data-t="6.4 ¡Hora de rompecabezas!"><span class="n">6.4</span><span class="t">¡Hora de rompecabezas!</span><span class="puntos"></span></div><div class="linea sec" data-t="6.5 Pushouts en AlgebraicJulia"><span class="n">6.5</span><span class="t">Pushouts en AlgebraicJulia</span><span class="puntos"></span></div><div class="linea sec" data-t="6.6 Resumen"><span class="n">6.6</span><span class="t">Resumen</span><span class="puntos"></span></div><div class="linea cap" data-t="Gráficas que evolucionan"><span class="n">7</span><span class="t">Gráficas que evolucionan</span><span class="puntos"></span></div><div class="linea sec" data-t="7.1 Introducción"><span class="n">7.1</span><span class="t">Introducción</span><span class="puntos"></span></div><div class="linea sec" data-t="7.2 Cómo especificar «buscar y reemplazar»"><span class="n">7.2</span><span class="t">Cómo especificar «buscar y reemplazar»</span><span class="puntos"></span></div><div class="linea sec" data-t="7.3 Encontrar una coincidencia"><span class="n">7.3</span><span class="t">Encontrar una coincidencia</span><span class="puntos"></span></div><div class="linea sec" data-t="7.4 Borrar vértices y aristas"><span class="n">7.4</span><span class="t">Borrar vértices y aristas</span><span class="puntos"></span></div><div class="linea sec" data-t="7.5 Agregar vértices y aristas"><span class="n">7.5</span><span class="t">Agregar vértices y aristas</span><span class="puntos"></span></div><div class="linea sec" data-t="7.6 Algunos usos de buscar y reemplazar en gráficas"><span class="n">7.6</span><span class="t">Algunos usos de buscar y reemplazar en gráficas</span><span class="puntos"></span></div><div class="linea sec" data-t="7.7 Buscar y reemplazar en AlgebraicJulia"><span class="n">7.7</span><span class="t">Buscar y reemplazar en AlgebraicJulia</span><span class="puntos"></span></div><div class="linea sec" data-t="7.8 Pensar relacionalmente es difícil, pero vale la pena"><span class="n">7.8</span><span class="t">Pensar relacionalmente es difícil, pero vale la pena</span><span class="puntos"></span></div><div class="linea sec" data-t="7.9 Resumen"><span class="n">7.9</span><span class="t">Resumen</span><span class="puntos"></span></div><div class="linea cap" data-t="Una mirada más allá: modelos del mundo que evolucionan"><span class="n">8</span><span class="t">Una mirada más allá: modelos del mundo que evolucionan</span><span class="puntos"></span></div><div class="linea sec" data-t="8.1 Introducción"><span class="n">8.1</span><span class="t">Introducción</span><span class="puntos"></span></div><div class="linea sec" data-t="8.2 La configuración de un cubo"><span class="n">8.2</span><span class="t">La configuración de un cubo</span><span class="puntos"></span></div><div class="linea sec" data-t="8.3 Trabajar en una cocina"><span class="n">8.3</span><span class="t">Trabajar en una cocina</span><span class="puntos"></span></div><div class="linea sec" data-t="8.4 Resumen"><span class="n">8.4</span><span class="t">Resumen</span><span class="puntos"></span></div><div class="linea cap" data-t="Nivel tesis: componer sistemas dinámicos"><span class="n">9</span><span class="t">Nivel tesis: componer sistemas dinámicos</span><span class="puntos"></span></div><div class="linea sec" data-t="9.1 Dos estilos de composición"><span class="n">9.1</span><span class="t">Dos estilos de composición</span><span class="puntos"></span></div><div class="linea sec" data-t="9.2 Sistemas abiertos y diagramas"><span class="n">9.2</span><span class="t">Sistemas abiertos y diagramas</span><span class="puntos"></span></div><div class="linea sec" data-t="9.3 Lotka–Volterra armado con tres piezas"><span class="n">9.3</span><span class="t">Lotka–Volterra armado con tres piezas</span><span class="puntos"></span></div><div class="linea sec" data-t="9.4 Composición jerárquica: la funtorialidad, comprobada"><span class="n">9.4</span><span class="t">Composición jerárquica: la funtorialidad, comprobada</span><span class="puntos"></span></div><div class="linea sec" data-t="9.5 El método de Euler es una transformación natural"><span class="n">9.5</span><span class="t">El método de Euler es una transformación natural</span><span class="puntos"></span></div><div class="linea sec" data-t="9.6 Una epidemia armada con una red de Petri"><span class="n">9.6</span><span class="t">Una epidemia armada con una red de Petri</span><span class="puntos"></span></div><div class="linea sec" data-t="9.7 Resumen"><span class="n">9.7</span><span class="t">Resumen</span><span class="puntos"></span></div><div class="linea cap" data-t="¿Cuánto te llevas?"><span class="n">Repaso</span><span class="t">¿Cuánto te llevas?</span><span class="puntos"></span></div><div class="linea cap" data-t="Glosario"><span class="n">Apéndice A</span><span class="t">Glosario</span><span class="puntos"></span></div><div class="linea cap" data-t="Referencias"><span class="n">Apéndice B</span><span class="t">Referencias</span><span class="puntos"></span></div><div class="linea cap" data-t="Detrás del telón"><span class="n">Apéndice C</span><span class="t">Detrás del telón</span><span class="puntos"></span></div><script>
const raiz = currentScript.parentElement;
raiz.querySelectorAll('.linea').forEach(l => {
  const ir = () => {
    const a = Array.from(document.querySelectorAll('nav.indice-flotante a')).find(x => x.textContent.trim() === l.dataset.t);
    if (a) a.click();
  };
  l.tabIndex = 0; l.setAttribute('role', 'link');
  l.addEventListener('click', ir);
  l.addEventListener('keydown', e => { if (e.key === 'Enter') ir(); });
});
</script></div>"""

# ╔═╡ bebd8a77-11aa-5319-8bbb-e4fc238acb5f
md"""
**Siguiendo el libro de cerca.** Los capítulos 0 a 8 corresponden, con el mismo número, a los capítulos 0 a 8 de *Relational Thinking*, y sus secciones llevan los mismos números (1.2, 5.3, 7.4…). Los rompecabezas del libro aparecen con su número original. Cuando agregamos algo que el libro no trae (demostraciones, contar con matrices, la definición formal de categoría, el lema de Yoneda, el capítulo 9 sobre la tesis), lo decimos en una nota al margen.

**Entornos.** Como en un libro de matemáticas escrito en LaTeX:

| Entorno | Para qué sirve |
|:--------|:---------------|
| **Definición** | Fija con precisión el significado de una palabra |
| **Proposición**, **Teorema** | Afirmaciones que se demuestran; su enunciado va en itálica |
| *Demostración* | Termina con ∎ |
| **Ejemplo**, *Observación* | Casos concretos y comentarios |
| **Rompecabezas** | Los ejercicios del libro, con la respuesta comprobada en Julia |
| **Pausa para pensar** | Las preguntas que el libro deja para reflexionar |
| **Rigor** | Lugares donde la definición precisa corrige o completa al libro |

**El código es parte de las matemáticas.** Las celdas de Julia que ves son la traducción literal de las definiciones: una gráfica *es* un par de vectores, un morfismo *es* un diccionario de vectores, un pushout *es* un cociente calculado con unión-búsqueda. Las celdas que solo dibujan están escondidas en *Detrás del telón*, al final.

**Primero piensa.** En los rompecabezas el resultado que calcula Julia está tapado: escribe tu respuesta, compruébala y después haz clic para comparar.

**Interactivo.** Hay un editor para dibujar gráficas con el ratón o con el dedo, deslizadores y preguntas que se corrigen solas. Casi todo funciona también en la versión en línea, sin instalar nada. En Pluto, además, puedes cambiar el código y todo se recalcula.

**Animaciones.** Corren solo mientras se ven. Cada una tiene un botón ❚❚ en su esquina superior derecha para detenerla y mirarla con calma; si tu sistema pide menos movimiento, empiezan detenidas.

**Rápido.** No se instala ningún paquete.

**Palabras.** Usamos la terminología de las tesis y cursos de matemáticas en México: *gráfica* (no *grafo*), *vértice*, *flecha*, *lazo*, *funtor*. Los términos sin una traducción única y establecida (*pushout*, *span*, *cospan*, *operad*) se quedan en inglés, con sus equivalentes en español en el glosario.
"""

# ╔═╡ 01018d62-2603-59e0-b3ac-fe5c3a31c7ce
md"""
## 0.1 ¿Qué es una gráfica dirigida?

Piensa en un esquema de jugadas de futbol, en las huellas de un animal en la nieve o en un cuestionario de «si respondiste sí, pasa a la pregunta 5». Todos tienen **flechas**, y todos tienen **puntos** (jugadores, huellas, preguntas) unidos por esas flechas. Ese es nuestro punto de partida: un sistema de modelado sencillo llamado **gráfica dirigida**. A los puntos les llamamos **vértices**.

Las reglas del juego son pocas:

1. toda flecha tiene un vértice de **origen** y un vértice de **destino**;
2. varias flechas pueden unir el mismo par de vértices;
3. un vértice puede ser origen y destino de muchas flechas;
4. se permiten **lazos** (flechas de un vértice a sí mismo), incluso varios en el mismo vértice;
5. una gráfica puede tener varias piezas desconectadas;
6. un vértice no tiene que estar conectado a nada.
"""

# ╔═╡ 10e9f61f-ef2b-51e3-aa1b-74439436eb2f
md"""
En la gráfica de arriba están las seis reglas: dos flechas paralelas de 1 a 2 (regla 2), el vértice 3 es destino de cuatro flechas y origen de tres (regla 3), tiene **dos** lazos (regla 4), los vértices 5 y 6 forman otra pieza (regla 5), y los vértices 4 y 7 están solos (regla 6). La tabla que la acompaña es lo que ve la computadora; la entenderemos en el capítulo 1.

Veamos tres situaciones que se modelan con gráficas dirigidas.

!!! ejemplo "Romance mitológico"
    *Afrodita ama a Adonis y Adonis ama a Afrodita. Pero Adonis también ama a Narciso. Y Narciso, claro, solo se ama a sí mismo.* Los vértices son personajes; una flecha va de quien ama a quien es amado.
"""

# ╔═╡ c5a4052c-ae32-5a5c-8641-f5f42e247ec6
md"""
!!! ejemplo "Folleto de un centro de esquí"
    *Desde la cabaña, el telesilla te sube a la cima de la montaña. Bajando por la pista llegas a un pueblo del valle, donde puedes esquiar a campo traviesa dando vueltas. Si no sabes esquiar, no te preocupes: sube a ver la vista y regresa en el telesilla.* Los vértices son lugares; las flechas, formas de ir de uno a otro.
"""

# ╔═╡ ce07c4a7-1dbe-5589-abbf-7939bb8cf64f
md"""
!!! ejemplo "Quién lava los platos"
    *Paul y su esposa Toni se turnaban para lavar los platos. Luego llegó a vivir con ellos su amigo Tuco, a quien le encanta lavar, y desde entonces siempre lo hace él. Toni fue la última antes de Tuco.* Una flecha une a dos personas que pueden lavar en días consecutivos.
"""

# ╔═╡ ba738f19-9f61-5f1c-9f6d-e05e2a881fe4
md"""
Vistas por separado, las tres historias no se parecen en nada. Pero sus gráficas muestran que tienen **la misma estructura**: en el fondo son la misma gráfica, que podemos dibujar sin nombres. La animación siguiente manda cada personaje del romance a un lugar del folleto y cada flecha a una flecha, sin romper nada. En el capítulo 5 a esta correspondencia la llamaremos *isomorfismo*.
"""

# ╔═╡ 454a1e7f-d47a-53ab-a33a-04819ec4728e
md"""
## 0.2 ¿Por qué gráficas dirigidas?

Las gráficas dirigidas son sencillas y versátiles: fáciles de dibujar, ricas en aplicaciones y, al mismo tiempo, una herramienta *formal* que una computadora puede manejar. Pero la verdadera razón para estudiarlas es que son **frágiles**.

Supón que modelaste algo con una gráfica en la computadora y tu entendimiento de la situación cambia. Tendrás que **editar** la gráfica: agregar o borrar vértices y flechas. Si lo haces sin cuidado, puedes terminar con una *gráfica rota*: una flecha sin origen o sin destino. Pruébalo: borra un vértice del romance «a lo bruto», dejando las flechas como estaban.
"""

# ╔═╡ a847335a-d8e6-5c98-9c92-4eb68b214c6d
md"""
La gráfica no se volvió *incorrecta*: se volvió **absurda**. «Afrodita ama a…» no es verdadero ni falso; es una frase sin terminar. Al editar en serio (juntar gráficas, separar pedazos, reemplazar partes) aparecen muchísimos casos especiales en los que una flecha puede quedar suelta. El libro llama a este peligro la **condición de flecha colgante** (*dangling edge condition*).

!!! clave "La misión de este cuaderno"
    Este libro trata de una solución poderosa y elegante a este problema, que usa el **pensamiento relacional**. En el capítulo 7 llegaremos a la **reescritura de doble pushout**: una manera de reemplazar partes de una gráfica sin pensar ni una sola vez en las flechas colgantes. Para llegar ahí hay que subir una escalera de abstracción.
"""

# ╔═╡ 046a8922-00e8-5893-b7f6-6124b92d4171
md"""
## 1.1 Introducción

Los humanos somos criaturas visuales, y una gráfica dirigida aprovecha esa habilidad: en una sola mirada ves *esta* flecha unida a *estos* vértices, *este* vértice sin flechas, y así. Compara el romance mitológico escrito en prosa con su dibujo del capítulo 0: el texto exige concentración; el dibujo lo dice todo de golpe.

Las computadoras, en cambio, **no** son visuales. Si queremos que una computadora piense con nosotros, hay que describirle la gráfica de otra manera.

## 1.2 Mapas de origen y destino

La idea del libro es preguntarle a **cada flecha** dos cosas: *¿de dónde sales?* y *¿a dónde llegas?* Numeramos los vértices y las flechas, y anotamos las respuestas.
"""

# ╔═╡ f0f3f684-d519-5371-8ca4-0ed257cd4d7f
md"""
!!! definicion "Definición 1.1 (Gráfica dirigida)"
    Una **gráfica dirigida** ``G`` consta de un conjunto finito ``A`` de **flechas**, un conjunto finito ``V`` de **vértices** y dos **funciones**
    ```math
    \operatorname{src},\ \operatorname{tgt} \colon A \longrightarrow V,
    ```
    llamadas **origen** (*source*) y **destino** (*target*). Si ``\operatorname{src}(a) = v`` y ``\operatorname{tgt}(a) = w`` decimos que ``a`` es una flecha de ``v`` a ``w`` y escribimos ``a \colon v \to w``.

!!! margen "Ojo con el nombre"
    En los cursos de teoría de gráficas de la UNAM, *gráfica* suele significar algo más restringido (sin dirección, sin lazos ni aristas repetidas). La Definición 1.1 permite lazos y flechas paralelas: es una *multidigráfica con lazos*, también llamada *carcaj* (*quiver*). En España se dice *grafo*.

En la computadora tomamos ``V = \{1, \dots, n\}`` y ``A = \{1, \dots, m\}``, y guardamos cada función como un **vector**: la entrada ``a`` del vector `src` es el origen de la flecha ``a``. Eso es todo lo que la computadora necesita saber del romance:
"""

# ╔═╡ 0df0c559-c66a-5e59-b814-bcc230e1c1cd
md"""
### Tu turno: dibuja y mira los datos

Dibuja en el lienzo: un clic en el fondo pone un vértice; un clic en un vértice y luego otro clic en otro vértice pone una flecha; dos clics en el mismo vértice, un lazo. Debajo aparecen, al instante, los dos vectores que ve la computadora y sus dos mapas. Fíjate: por más enredado que sea tu dibujo, de cada flecha sale **exactamente una** línea en cada mapa.
"""

# ╔═╡ 4d37a97a-cb3e-5441-804e-08d2a67f9f15
md"""
### Rompecabezas

!!! rompecabezas "Rompecabezas 1"
    ¿Puedes dibujar en papel las gráficas dirigidas que describen estos mapas de origen y destino? Primero dibújalas tú; después abre la solución.
"""

# ╔═╡ 9fe0d494-697e-5c76-afe0-d9d09c4444da
md"""
!!! rompecabezas "Rompecabezas 2 y 3"
    Mira las gráficas (a) y (b). Escribe sus mapas de origen y destino como listas de números, separados por comas: la primera entrada es para la flecha 1, la segunda para la flecha 2, etcétera.
"""

# ╔═╡ 62d8fc3f-10a7-5844-acd2-b4af10d7d715
md"""
## 1.3 La importancia de encontrar la abstracción correcta

¿Es esta la *mejor* manera de describir una gráfica? Hagamos la prueba al revés: en vez de empezar por las flechas, **empecemos por los vértices** y preguntémosle a cada uno *¿de qué flechas eres origen?* y *¿de cuáles eres destino?*

Parece lo mismo, pero no lo es. Un vértice puede ser origen de muchas flechas o de ninguna, así que las respuestas ya no son números sino **listas de listas**. Y, peor todavía, ahora podemos escribir datos que no describen ninguna gráfica. Elijamos al azar, «vértices primero», de qué flechas es origen cada vértice:
"""

# ╔═╡ 09250e63-4c79-5135-bbb9-d7f97c1d893f
begin
    n_flechas, n_vertices = 6, 4
    # listas de listas
    origen_de = [sort(unique(rand(1:n_flechas, rand(0:3)))) for v in 1:n_vertices]
    origenes_por_flecha = [count(lista -> a in lista, origen_de) for a in 1:n_flechas]
    (; origen_de, origenes_por_flecha)
end

# ╔═╡ 73625934-6045-57f6-b6d0-3da01b46ba67
md"""
El libro lo llama una *carnicería*: flechas colgantes, flechas que salen de varios vértices a la vez, flechas flotando sin tocar nada. Con «flechas primero» esto **no puede pasar**:

!!! teorema "Proposición 1.2 (Flechas primero ⇒ nada cuelga)"
    Cualesquiera dos funciones ``\operatorname{src}, \operatorname{tgt} \colon A \to V`` definen una gráfica dirigida en la que cada flecha tiene exactamente un origen y exactamente un destino.

!!! demostracion "Demostración"
    Una función ``f \colon A \to V`` asigna a **cada** elemento de ``A`` **exactamente un** elemento de ``V``. Aplicado a ``\operatorname{src}`` y a ``\operatorname{tgt}``: cada flecha ``a`` tiene un único origen ``\operatorname{src}(a) \in V`` y un único destino ``\operatorname{tgt}(a) \in V``. Una flecha colgante sería una flecha sin origen o sin destino, y una mutante, una con dos; ambas contradicen que ``\operatorname{src}`` y ``\operatorname{tgt}`` sean funciones.

!!! observacion "Observación 1.3 (Lo que de verdad revisa la computadora)"
    Un vector de longitud ``m`` **ya es** una regla que a cada ``a \in \{1, \dots, m\}`` le asigna exactamente un valor: totalidad y unicidad vienen gratis. Lo único que falta comprobar es que cada valor sea un vértice que existe, ``1 \le \operatorname{src}(a) \le n``. Eso es exactamente lo que hace la función `errores` (la veremos completa en el capítulo 3). Por ejemplo:
"""

# ╔═╡ 96751e58-6841-5e1b-a21f-c02d567b477d
md"""
!!! pausa "Pausa para pensar"
    ¿Por qué «flechas primero» siempre es seguro y «vértices primero» puede producir flechas colgantes?
"""

# ╔═╡ cd6e47a1-6bd3-5fe7-8098-f9baf3a7bb92
md"""
Comparar las dos representaciones enseña la diferencia entre una abstracción «buena» y una «mala». En «flechas primero» hay una correspondencia **exacta** entre lo que nos interesa (gráficas) y lo que los datos pueden expresar. «Vértices primero» obliga a convivir con datos absurdos y con casos especiales; es *quisquillosa*, y eso estorba para abstraer.

!!! resumen "Resumen del capítulo 1"
    Subimos el primer peldaño: de los dibujos a los **datos**. Una gráfica es ``(A, V, \operatorname{src}, \operatorname{tgt})`` con dos funciones ``A \to V`` (Definición 1.1). Como las funciones son totales y univaluadas, la representación «flechas primero» no tiene flechas colgantes (Proposición 1.2). En los capítulos 3 y 4 subiremos a los *planos* y en el 5 a las *categorías*; la abstracción correcta desde el principio es lo que nos dejará subir sin tropezar.
"""

# ╔═╡ c3427924-fa33-55ec-8015-d97fe9f65c22
md"""
## 2.1 Introducción

Kiki y Bouba son grandes amigos, pero muy distintos: Kiki se emociona con todo y Bouba tiende a ser gruñón. ¿Cómo cambia su ánimo cuando platican? Este capítulo responde esa pregunta con las gráficas del capítulo anterior, dándoles vida.

## 2.2 Gráficas que cobran vida

Cada gráfica del capítulo 0 describe situaciones que ocurren en el tiempo. En el folleto de esquí, por ejemplo: *una persona estaba en la cabaña, subió en telesilla y bajó esquiando al pueblo*. Para que la computadora **simule** esas situaciones hay que darle dos datos más **por cada vértice**:

1. un conjunto de **estados** posibles, y
2. una **regla de actualización** que diga cómo cambia el estado.

Las flechas se vuelven **tuberías de información**: en cada paso, el origen manda su estado por la flecha y el destino lo usa para calcular el suyo.

!!! definicion "Definición 2.1 (Sistema dinámico discreto sobre una gráfica)"
    Sea ``G = (A, V, \operatorname{src}, \operatorname{tgt})`` una gráfica dirigida. Para cada vértice ``v`` sean ``E_v`` un conjunto de **estados** y
    ```math
    \rho_v \colon E_v \times \prod_{a \in \operatorname{in}(v)} E_{\operatorname{src}(a)} \longrightarrow E_v,
    \qquad \operatorname{in}(v) = \operatorname{tgt}^{-1}(v),
    ```
    una **regla de actualización**. Un **estado global** es una elección ``x = (x_v)_{v \in V}`` con ``x_v \in E_v``, y el siguiente estado global es
    ```math
    x'_v = \rho_v\big(x_v,\ (x_{\operatorname{src}(a)})_{a \in \operatorname{in}(v)}\big).
    ```

!!! margen "En el libro"
    El libro usa los *diagramas de cableado dirigidos* de AlgebraicDynamics.jl, que generalizan esta definición (Rupel y Spivak, 2013).

La definición se traduce a Julia línea por línea:
"""

# ╔═╡ 2a5b4d42-8013-537d-96c0-db88f0fe1eeb
md"""
## 2.3 Focos

### Un foco solo

Modelemos un foco con una gráfica de **un vértice y ninguna flecha**. Su estado es *prendido* o *apagado*. Sin regla de actualización, la gráfica es una fotografía: el foco se queda como lo dejamos.

### Un foco que parpadea

La regla «si estás prendido, apágate; si estás apagado, préndete» hace que el foco parpadee. En símbolos, ``E = \{\text{prendido}, \text{apagado}\}`` y ``\rho(x) = \lnot x``. En Julia, `!x`:
"""

# ╔═╡ 75d8a794-08dd-5b64-be6d-2f16a60f7644
md"""
!!! clave "Idea clave"
    En cada paso, la regla de actualización toma el estado actual de un vértice y produce el nuevo.

### Una cadena de focos

Dos focos en un ciclo, unidos por flechas en ambos sentidos. La regla ahora es **copiar lo que llega**: ``\rho(x, (y)) = y``. El origen transmite su estado en un paso y el destino lo lee en el siguiente.

!!! rompecabezas "Rompecabezas (un estado inicial distinto)"
    ¿Qué pasa si los dos focos empiezan **prendidos**? Usa la regla de actualización para predecirlo antes de mover el deslizador.
"""

# ╔═╡ 1d382c2e-1dd5-5d0b-870d-80a36ac700a0
md"""
Si los dos empiezan prendidos, cada uno copia al otro y **los dos se quedan prendidos** para siempre. El comportamiento no depende solo de las reglas: también del **estado inicial**.

### Un semáforo

Agreguemos un tercer foco con la misma regla, en un ciclo. Si al principio solo el primero está prendido, la luz da vueltas: en cada instante hay **exactamente un** foco prendido. Pintemos los focos de verde, amarillo y rojo y tenemos un semáforo:
"""

# ╔═╡ c900bd4f-d2c8-57e1-af59-d640817f7727
md"""
!!! ejercicio "Ejercicio 2.1"
    Con la misma regla de copiar, ahora hay **seis** focos en un ciclo y al principio están prendidos el 1 y el 4. ¿Cada cuántos pasos se repite el dibujo?
"""

# ╔═╡ 3fae6361-a8a3-565e-bd3c-d5777f8f8989
md"""
Cada foco imita a su vecino, y eso funciona casi siempre. Pero si hay un accidente y queremos que el rojo se quede prendido, necesitamos una **mente maestra**: un vértice *controlador* con flechas hacia los tres focos. Su estado es una terna (rojo, amarillo, verde) y su regla es esta tabla:

| estado actual del controlador | siguiente estado |
|:--|:--|
| rojo | verde |
| verde | amarillo |
| amarillo | rojo |
| cualquier otra combinación | rojo |

Cada foco copia la entrada que le corresponde. Empezamos, como en el libro, con el controlador en *rojo* y los focos mostrando *amarillo*:
"""

# ╔═╡ 5536c4eb-973b-5c7a-936d-8e24aea2d9c0
md"""
El vértice de arriba muestra la orden que el controlador manda en cada paso; los focos la ejecutan un paso después. La secuencia es la de un semáforo mexicano: verde, amarillo, rojo, verde…

!!! clave "Idea clave"
    Vértices distintos pueden tener reglas distintas (por eso la regla recibe `v`), y hay que elegir con cuidado el estado inicial para que el comportamiento tenga sentido.

## 2.4 Kiki y Bouba

Hasta ahora cada vértice usaba **o** su propio estado (el foco que parpadea) **o** el que le llegaba (los focos que copian). Kiki y Bouba usarán **ambos**. Además, su estado no es prendido o apagado sino un **número real**: su ánimo, de ``-5`` (muy gruñón) a ``+5`` (eufórico). Eso nos lleva a sistemas **continuos**.

!!! definicion "Definición 2.2 (Sistema dinámico continuo sobre una gráfica)"
    Igual que la Definición 2.1, pero con estados ``x_v \in \mathbb{R}`` que cambian continuamente según una ecuación diferencial
    ```math
    \dot x_v = F_v\big(x_v,\ (x_{\operatorname{src}(a)})_{a \in \operatorname{in}(v)}\big).
    ```
    Para simularla en la computadora usamos el **método de Euler** con un paso pequeño ``h``: ``x_v(t + h) \approx x_v(t) + h\,F_v(\dots)``. Es un sistema discreto como los de los focos.
"""

# ╔═╡ db73dc8c-e0d3-5da3-a364-c2e23a8f3c35
md"""
### Kiki y Bouba por su cuenta

Solos, cada uno se **calma** hacia el ánimo neutro a su propio ritmo: ``\dot x = -c\,x``, donde la **tasa de calma** ``c`` es un *parámetro* (``c = 0.05`` para Kiki y ``0.03`` para Bouba). La gráfica tiene dos vértices y ninguna flecha. Kiki empieza en ``4.5`` y Bouba en ``-4.5``:
"""

# ╔═╡ cc875300-7243-5822-8e50-bdcf019322a9
md"""
Con Kiki un poco menos emocionada (``3.5``) los dos terminan de mal humor; bajar la susceptibilidad de Kiki de ``0.2`` a ``0.02`` lo arregla.

!!! ejercicio "Ejercicio 2.2"
    ¿Cuáles son **todos** los valores de ``s_K`` que funcionan cuando Kiki empieza en ``3.5``? Búscalos en el mapa: cada cuadrito es una simulación completa, y la columna punteada es la de ``k(0) = 3.5``.

!!! margen "Detalle del libro"
    En el código del libro, el tercer caso conserva por error la susceptibilidad ``0.2``; el valor que describe el texto, ``0.02``, es el que produce la gráfica feliz.
"""

# ╔═╡ 12524514-9d27-51dc-a4e3-a04827a12220
md"""
Con ``k(0) = 3.5`` funcionan los valores de ``0`` a ``0.13``, y ninguno más. La frontera entre los dos colores parece una curva, y lo es: se puede calcular **sin simular nada**.

!!! teorema "Proposición 2.4 (¿Felices o de mal humor?)"
    Sea ``\lambda`` la mayor de las dos soluciones de ``(\lambda + c_K)(\lambda + c_B) = s_K s_B``, con ``s_K, s_B > 0``. Mientras nadie llegue a su tolerancia, el **signo** de
    ```math
    y = s_B\,k + (\lambda + c_K)\,b
    ```
    no cambia con el tiempo. Si ``y(0) > 0``, los dos terminan contentos; si ``y(0) < 0``, los dos terminan de mal humor.

!!! demostracion "Demostración"
    Sin tolerancias el sistema es lineal: ``\dot x = Mx`` con ``x = \binom{k}{b}`` y ``M = \begin{pmatrix} -c_K & s_K \\ s_B & -c_B \end{pmatrix}``, y la ecuación del enunciado es su ecuación característica. En ``\lambda = -c_K`` el lado izquierdo vale cero, menos que ``s_K s_B``; por eso ``-c_K`` queda entre las dos soluciones, y la mayor cumple ``\lambda + c_K > 0``. Con la misma ecuación se comprueba que el renglón ``w = (s_B,\ \lambda + c_K)`` cumple ``wM = \lambda w``. Entonces ``y = wx`` satisface ``\dot y = \lambda y``, es decir, ``y(t) = y(0)\,e^{\lambda t}``, que conserva su signo. La otra dirección propia crece más despacio (o se apaga más rápido), de modo que el estado se alinea con ``\binom{s_K}{\lambda + c_K}``, que tiene las dos entradas positivas: Kiki y Bouba terminan con el signo de ``y(0)``.

Con ``b(0) = -2.8`` la frontera ``y(0) = 0`` es la curva ``k(0) = 2.8\,(\lambda + c_K)/s_B`` del mapa. Un solo número, ``y``, decide el final de la plática: encontrar cantidades así es de lo más útil que hay en sistemas dinámicos. (La franja de la derecha se sale de la curva por una buena razón: con ``k(0) > 4.5`` Kiki empieza **arriba** de su tolerancia, no escucha a Bouba hasta calmarse y la hipótesis de la proposición no se cumple.)
"""

# ╔═╡ 3e1441b3-3437-5043-85b8-92de17311cb9
md"""
### El chef Bouba y su equipo

Bouba es chef y tiene un equipo de cocina. El ánimo de Bouba afecta a su equipo, pero el equipo no le contesta al jefe: se reparte el ánimo entre sus miembros (un **lazo**). Además, el equipo no muestra todo lo que siente, solo el 60 %.
"""

# ╔═╡ ccbe80fc-aa76-58a2-a952-c8551fa1551b
md"""
!!! rigor "Rigor: el texto y el código no coinciden"
    El texto del libro le asigna al equipo parámetros propios (susceptibilidad ``0.5``, calma ``0.01``, tolerancia ``-3.5``), pero el código que produce su gráfica usa para el equipo **la regla y los parámetros de Bouba**, y grafica el 60 % del ánimo. Arriba reproducimos el código, que es lo que se ve en el libro. ¿Y con los parámetros del texto? Como el equipo no tiene tolerancia de euforia, nada lo frena: ``\dot w = 0.5\,b - 0.01\,(0.6\,w)`` con ``b \approx 4`` tiende al equilibrio ``w^* = 0.5 \cdot 4 / 0.006 \approx 333``, muy lejos de la escala ``[-5, 5]``. Un modelo necesita sus tolerancias.

## 2.5 Resumen

!!! resumen "Resumen del capítulo 2"
    Dimos vida a las gráficas agregando a cada vértice un conjunto de **estados** y una **regla de actualización**; las flechas transportan información (Definiciones 2.1 y 2.2). Simulamos sistemas **discretos** (focos y semáforos) y **continuos** (ánimos, con el método de Euler). El comportamiento depende de las reglas y del estado inicial. Esta es la visión de **causa y efecto**; en los capítulos siguientes desarrollaremos la visión **relacional**, que pone el acento en restricciones que se cumplen a la vez y no en procedimientos paso a paso.
"""

# ╔═╡ b77f53ad-17f8-5c3d-a222-9279517947bd
md"""
## 3.1 Introducción

Las gráficas dirigidas no siempre son la mejor opción. Para modelar TikTok sirven perfecto: los vértices son personas y una flecha va de quien sigue a quien es seguido; seguir es *direccional*, porque alguien puede no seguirte de vuelta. Pero en LinkedIn una conexión es **mutua**: necesitamos otra clase de gráfica, sin dirección.
"""

# ╔═╡ 569798f4-07cb-5d1c-b9f4-a5d8776c777a
md"""
!!! pausa "Pausa para pensar"
    ¿Cómo representarías una gráfica **no dirigida** con mapas de origen y destino? (La respuesta llega en el capítulo 4.)

Las gráficas no dirigidas son solo un ejemplar de un zoológico entero de *clases* de gráficas. En este capítulo y el siguiente desarrollaremos una manera flexible de describirlas todas a la computadora.

## 3.2 Planos

### Flechas gordas

Empecemos ordenando la casa. Nuestro ladrillo básico es el **mapa**: un manojo de conexiones donde cada elemento de un lado se une con un elemento del otro. Los mapas se ven *cargados*, así que vamos a simplificar: envolvemos todas las conexiones en un tubo, le ponemos una punta para recordar la dirección, envolvemos los elementos de cada extremo en una esfera con nombre… y **olvidamos los detalles**.
"""

# ╔═╡ 135e00c9-93f4-5a49-a547-6877f1d989fe
md"""
Una flecha gorda es fácil de dibujar y de pensar: cada vez que vemos una, sabemos que debajo hay un conjunto concreto de conexiones. Es como la ``x`` del álgebra: un lugar reservado para un número. **Las flechas gordas son las variables de los mapas.**

### Gráficas dirigidas con flechas gordas

Una gráfica dirigida son *dos* mapas entre los mismos conjuntos de flechas y de vértices. Si los ponemos en paralelo y los envolvemos, obtenemos el **plano de todas las gráficas dirigidas**: un formulario por llenar, como uno que pide *nombre* y *apellido*. En el lenguaje del pensamiento relacional, a los planos se les llama **esquemas**.

!!! definicion "Definición 3.1 (Esquema)"
    Un **esquema** ``\mathcal{C}`` consta de un conjunto finito de **objetos**, un conjunto finito de **flechas generadoras** ``f \colon c \to d`` entre objetos y un conjunto finito de **ecuaciones** ``p = q`` entre **caminos** con el mismo inicio y el mismo final. Un camino ``f_1 \mathbin{⨟} f_2 \mathbin{⨟} \cdots \mathbin{⨟} f_k`` encadena flechas con ``\operatorname{cod}(f_i) = \operatorname{dom}(f_{i+1})``; el camino vacío en ``c`` se escribe ``\mathrm{id}_c``.

En Julia, un esquema es literalmente esa lista de datos. El de las gráficas dirigidas tiene dos objetos, dos flechas y ninguna ecuación (las ecuaciones aparecen en el capítulo 4):
"""

# ╔═╡ 547da3ed-d12f-5c24-9441-398dd2337ce2
md"""
Llenar el formulario es dar una **instancia**:

!!! definicion "Definición 3.2 (Instancia)"
    Una **instancia** ``X`` de un esquema ``\mathcal{C}`` asigna a cada objeto ``c`` un conjunto finito ``X(c)`` y a cada flecha generadora ``f \colon c \to d`` una **función** ``X(f) \colon X(c) \to X(d)``, de modo que se cumple cada ecuación: si ``p = q`` es una ecuación entre caminos que salen de ``c``, entonces ``X(p)(x) = X(q)(x)`` para todo ``x \in X(c)``, donde
    ```math
    X(f_1 \mathbin{⨟} \cdots \mathbin{⨟} f_k) = X(f_k) \circ \cdots \circ X(f_1), \qquad X(\mathrm{id}_c) = \mathrm{id}_{X(c)}.
    ```

!!! margen "Otros nombres"
    A una instancia también se le llama *𝒞-conjunto* (*C-set*). En el capítulo 5 veremos que es lo mismo que un *funtor* ``\mathcal{C} \to \mathsf{Set}``.

!!! observacion "Observación 3.3"
    Una gráfica dirigida (Definición 1.1) es **exactamente** una instancia del esquema `GRAFICA`: ``X(A)`` son las flechas, ``X(V)`` los vértices, ``X(\operatorname{src})`` y ``X(\operatorname{tgt})`` los mapas. Como `GRAFICA` no tiene ecuaciones, no hay nada más que pedir.

El código de la Definición 3.2 revisa justamente esas dos cosas: que cada ``X(f)`` sea una función y que se cumplan las ecuaciones.
"""

# ╔═╡ 8625f40e-6048-51da-85f6-2dd0c4e024dc
md"""
Cada manera de llenar el formulario es una gráfica. Aquí tienes tres instancias del mismo plano: el romance, la estrella del rompecabezas 1(b) y un ciclo.
"""

# ╔═╡ f6d3a1f9-18de-5654-9ee5-f383fa959c9c
md"""
Algo curioso: el plano es, **él mismo**, una gráfica dirigida: dos vértices (``A`` y ``V``) y dos flechas (``\operatorname{src}`` y ``\operatorname{tgt}``). Así que podemos describírselo a la computadora con mapas de origen y destino, como en el capítulo 1:
"""

# ╔═╡ 25cc4e4c-4094-5929-b638-10e1dd26415c
md"""
!!! ejercicio "Ejercicio 3.1"
    ¿De cuántas maneras se puede llenar el formulario `GRAFICA` con dos flechas y tres vértices? Es decir: ¿cuántas instancias hay con ``X(A) = \{1, 2\}`` y ``X(V) = \{1, 2, 3\}``?
"""

# ╔═╡ 6bb15eea-d9e6-51f9-863a-a18a83466904
md"""
Las 81 son datos distintos, pero muchas son **la misma gráfica con los vértices numerados de otra manera**. Si solo nos importa la forma (en el capítulo 5 diremos: *salvo isomorfismo*), ¿cuántas quedan? Julia las compara todas:
"""

# ╔═╡ 945abfb2-776d-5b21-85b1-77b794b3fa51
md"""
## 3.3 Resumen

!!! resumen "Resumen del capítulo 3"
    Abstrajimos la información de una gráfica y obtuvimos el **esquema de todas las gráficas dirigidas** (Definición 3.1); cada gráfica es una **instancia** suya (Definición 3.2 y Observación 3.3). En el capítulo 4 *agregaremos* cosas a este esquema para describir otras clases de gráficas y objetos matemáticos más allá de las gráficas.
"""

# ╔═╡ 96193dd8-a6cd-5500-93f3-7ef94e4718af
md"""
## 4.1 Introducción

Seguimos construyendo planos. Ahora iremos más allá de las gráficas dirigidas, con planos que se construyen **sobre** el suyo.

## 4.2 Gráficas reflexivas (en teoría)

Hagamos una gráfica del **gato** (*tic-tac-toe*): los vértices son posiciones del juego y las flechas son jugadas. Ahora hagamos lo mismo con el juego oriental **Go**, donde un jugador siempre puede **pasar**, es decir, quedarse en la misma posición. Entonces **cada vértice tiene una flecha especial que regresa a sí mismo**.

Esto pasa tanto al modelar que estas gráficas tienen nombre: **gráficas reflexivas**. Son comunes en matemáticas (la divisibilidad entre enteros, la inclusión entre conjuntos) y, dice el libro, en teoría de categorías todas las estructuras de interés son gráficas reflexivas. Dicho con precisión: todo preorden y toda categoría tienen una gráfica reflexiva **subyacente**, cuyos lazos especiales son las identidades.

!!! pausa "Pausa para pensar"
    ¿En qué se distinguen los datos de una gráfica reflexiva de los de una gráfica dirigida? ¿Cómo se los comunicarías a la computadora?

La respuesta del libro: con un **mapa de vértices a flechas**, ``\operatorname{refl} \colon V \to A``, que a cada vértice le asigna su lazo especial. Sigue con la vista los caminos de la figura:
"""

# ╔═╡ 3bfa6837-b75d-539b-a993-00017442777c
md"""
### El sistema de escritura

Para decirle esto a la computadora necesitamos escribir caminos. El libro usa un punto y coma; nosotros usaremos el símbolo ``\mathbin{⨟}``, que se lee igual:

- ``f \mathbin{⨟} g`` significa «primero ``f``, después ``g``»;
- ``=`` iguala los extremos de dos caminos;
- ``\mathrm{id}`` significa «quedarse donde estás» (el mapa identidad).

!!! definicion "Definición 4.1 (Composición)"
    Si ``f \colon X \to Y`` y ``g \colon Y \to Z`` son funciones, su **composición** es ``f \mathbin{⨟} g \colon X \to Z``, ``(f \mathbin{⨟} g)(x) = g(f(x))``. Es la misma función que en los libros se escribe ``g \circ f``. La **identidad** ``\mathrm{id}_X`` manda cada ``x`` a sí mismo.

!!! margen "Notación"
    La notación ``f \mathbin{⨟} g`` (orden diagramático) es la de AlgebraicJulia y la del libro; la mayoría de los libros en español usa ``g \circ f``. Dicen lo mismo.

Con funciones guardadas como vectores, componer es ¡**indexar**! El vector `g[f]` tiene en la posición ``x`` el valor `g[f[x]]`:
"""

# ╔═╡ 57dd95aa-0484-5a37-9542-d87c1b3fc1d1
let
    f = [2, 3, 3]          # f : {1,2,3} → {1,2,3}
    g = [1, 1, 2]          # g : {1,2,3} → {1,2}
    id = collect(1:3)
    (; f_luego_g = g[f], id_luego_f = f[id], f_luego_id = id[f])
end

# ╔═╡ 5f34d7d1-952b-5e5c-b9ab-61ec8ea1ea35
md"""
La composición de funciones es **asociativa**: ``((f \mathbin{⨟} g) \mathbin{⨟} h)(x) = h(g(f(x))) = (f \mathbin{⨟} (g \mathbin{⨟} h))(x)``, y la identidad es neutra. Con este lenguaje, la observación de la figura 4.1 se escribe como dos **ecuaciones entre caminos**, que el libro llama **condiciones de conmutatividad**:

```math
\operatorname{refl} \mathbin{⨟} \operatorname{src} = \mathrm{id}_V, \qquad \operatorname{refl} \mathbin{⨟} \operatorname{tgt} = \mathrm{id}_V.
```

!!! teorema "Proposición 4.2 (Lazos cerrados ⇔ lazos en cada vértice)"
    Sean ``\operatorname{src}, \operatorname{tgt} \colon A \to V`` y ``\operatorname{refl} \colon V \to A``. Las dos ecuaciones anteriores se cumplen **si y solo si** para cada vértice ``v`` la flecha ``\operatorname{refl}(v)`` es un lazo en ``v``. En particular, cada vértice tiene al menos un lazo.

!!! demostracion "Demostración"
    Las ecuaciones dicen, elemento por elemento, que ``\operatorname{src}(\operatorname{refl}(v)) = v`` y ``\operatorname{tgt}(\operatorname{refl}(v)) = v`` para todo ``v``: la flecha ``\operatorname{refl}(v)`` sale de ``v`` y llega a ``v``, es decir, es un lazo en ``v``. Recíprocamente, si cada ``\operatorname{refl}(v)`` es un lazo en ``v``, las dos igualdades se cumplen en cada ``v``. Puede haber otros lazos además de ``\operatorname{refl}(v)``: la proposición solo garantiza uno.

Lo que antes decíamos con palabras («cada vértice tiene un lazo especial») ahora está dicho con **mapas y caminos cerrados**, que es justo lo que la computadora entiende. Las ecuaciones forman parte del esquema:
"""

# ╔═╡ af9092a3-abe9-5fff-b9fb-df3e566431b5
md"""
### Gráficas reflexivas (en la computadora)

Una gráfica reflexiva válida y otra en la que alguien se equivocó al escribir `refl`:
"""

# ╔═╡ 2b69126b-57e5-50cd-b0e5-f982e285bdda
md"""
La segunda falla porque ``\operatorname{refl}(1) = 1`` es la flecha ``1 \to 2``, que **no** es un lazo: el camino ``\operatorname{refl} \mathbin{⨟} \operatorname{tgt}`` que sale del vértice 1 llega al 2. Julia encontró la ecuación rota y el elemento exacto.

!!! ejercicio "Ejercicio 4.1"
    Una gráfica reflexiva tiene tres vértices, las flechas ``1: 1 \to 2`` y ``2: 2 \to 3``, y tres lazos: las flechas 3, 4 y 5. Escribe el vector `refl` para que la instancia sea válida.
"""

# ╔═╡ 1d905863-84a1-58eb-bf94-36e698e1fc48
md"""
## 4.3 Gráficas no dirigidas

¿Hay un plano para las gráficas no dirigidas? Sorprendentemente, podemos verlas como **casos especiales** de gráficas dirigidas. Una flecha es una calle de un solo sentido; una arista no dirigida es una calle de **doble sentido**, que podemos imaginar como **dos flechas opuestas**. Basta pedir que cada flecha tenga una **pareja** única: un mapa ``\operatorname{inv} \colon A \to A``.

!!! pausa "Comparando dos caminos"
    *Camino 1:* empieza en una flecha y ve a su origen. *Camino 2:* empieza en la misma flecha, ve a su pareja con ``\operatorname{inv}`` y luego al destino de la pareja. Los dos caminos deben llegar al mismo vértice.

Así, las parejas apuntan en sentidos contrarios, y para que las parejas sean **de dos** (y no tríos o cuartetos que se pasan la estafeta) cada flecha debe ser la pareja de su pareja:

```math
\operatorname{inv} \mathbin{⨟} \operatorname{tgt} = \operatorname{src}, \qquad \operatorname{inv} \mathbin{⨟} \operatorname{src} = \operatorname{tgt}, \qquad \operatorname{inv} \mathbin{⨟} \operatorname{inv} = \mathrm{id}_A.
```

El esquema `SIMETRICA` ya lo escribimos junto al de las gráficas reflexivas; aquí está dibujado:
"""

# ╔═╡ 590139e5-7531-59e7-9a6d-dff2c4c887ba
md"""
!!! ejercicio "Ejercicio 4.2 (la ecuación que sobra)"
    De las tres ecuaciones de `SIMETRICA`, la segunda se deduce de las otras dos. ¿Cómo?
"""

# ╔═╡ db86057a-70fb-5e4a-ab53-781d9384953e
md"""
Cada arista se guarda como dos flechas, una inversa de la otra; en el dibujo las pintamos como una sola línea sin punta. A cada pareja de flechas inversas la llamamos **arista**.

!!! observacion "Observación 4.3"
    El libro llama *gráficas no dirigidas* a estas instancias; su nombre técnico es **gráficas simétricas**. La diferencia es sutil: un lazo puede venir en pareja o ser su propio inverso (``\operatorname{inv}(a) = a``), cosa que una gráfica no dirigida «de libro de texto» no distingue. Para todo lo que haremos, la diferencia no importa.

!!! pausa "Pausa para pensar"
    Para ti, `amistades` son personas que se conocen y una arista es una amistad. Para la computadora solo hay conjuntos, funciones y ecuaciones: **no tiene idea de lo que significan**. El significado vive en tu cabeza; la estructura, en el plano. Esa separación es la que permitirá automatizar todo lo que sigue.

## 4.4 Otros esquemas

Los esquemas sirven para mucho más que gráficas. El libro solo los menciona de pasada; aquí los escribimos y Julia los revisa.

### Conjuntos simpliciales

Las gráficas pegan vértices (dimensión 0) con aristas (dimensión 1). Agregando **triángulos** (dimensión 2), tetraedros (dimensión 3), etcétera, se obtienen los *conjuntos simpliciales*, una herramienta favorita de la topología algebraica. (Rigurosamente, lo que escribimos abajo son conjuntos **semisimpliciales**: solo tienen mapas de cara; los simpliciales tienen además mapas de degeneración ``V \to A``, ``A \to T``, como el ``\operatorname{refl}`` de las gráficas reflexivas.) Un triángulo ``t`` tiene tres caras ``c_0(t), c_1(t), c_2(t)`` (la arista opuesta a cada vértice), y las **identidades simpliciales** dicen cómo se pegan:
"""

# ╔═╡ 7d1e9067-7e8b-55b4-b14d-6ba48d3d0094
md"""
Si en `triangulo_relleno` cambias `c0 = [2]` por `c0 = [1]`, Julia te dirá qué identidad se rompe y en qué triángulo.

### Redes de Petri

Las *redes de Petri* (Carl Adam Petri, años sesenta) modelan procesos concurrentes, reacciones químicas y epidemias: hay **lugares** ``S``, **transiciones** ``T`` y arcos de entrada ``I`` y de salida ``O``. El libro subraya que nacieron de la práctica (Petri buscaba modelar procesos químicos y concurrentes) y no como teoría matemática; pero como tienen una definición exacta, caben en un esquema. Este es el modelo epidemiológico SIR: la infección toma un susceptible y un infectado y produce dos infectados; la recuperación toma un infectado y produce un recuperado. Por ahora es solo un dibujo; en la sección 9.6 lo echaremos a andar.
"""

# ╔═╡ ce8660ad-b03c-59df-9f87-38ee9e6d7aee
md"""
### Bases de datos

La palabra *esquema* viene de las bases de datos. Un objeto es una tabla, y una flecha es una columna que apunta a otra tabla. La tabla *Ama* del romance tiene dos columnas, `amante` y `amado`, que apuntan a la tabla *Persona*: ¡es exactamente una gráfica dirigida con otros nombres!

| *Ama* | `amante` | `amado` |
|:--:|:--:|:--:|
| 1 | Afrodita | Adonis |
| 2 | Adonis | Afrodita |
| 3 | Adonis | Narciso |
| 4 | Narciso | Narciso |

Cuando los datos pasan de un contexto a otro se corrompen con facilidad: es el análogo de las flechas colgantes en las bases de datos. Así como el pensamiento relacional nos librará de las flechas colgantes, la *migración funtorial de datos* (Spivak, 2012) traslada datos de manera canónica sin esos problemas.

## 4.5 Resumen

!!! resumen "Resumen del capítulo 4"
    Un esquema es una estructura de datos versátil: objetos, flechas y **ecuaciones entre caminos**. Construimos sobre el esquema de las gráficas los de gráficas **reflexivas** (Proposición 4.2) y **no dirigidas** (simétricas), y vimos que conjuntos simpliciales, redes de Petri y bases de datos también son instancias de esquemas. En el capítulo 5 usaremos esta idea para describir **relaciones entre gráficas**.
"""

# ╔═╡ 5b6290fb-81db-52f7-a111-e3dc672b7dec
md"""
## 5.1 Introducción

Hemos llegado a las orillas del pensamiento relacional. Cada esquema del capítulo anterior genera **infinitas** instancias. No podemos escribirlas todas, pero sí imaginar un **universo** donde todas flotan.
"""

# ╔═╡ 2a8ab733-b7c6-5c37-8c46-b868d9d95b65
md"""
Un universo donde cada cosa existe aislada sería aburridísimo: la riqueza viene de las **conexiones**. Nuestra meta en este capítulo es *decir* qué significa que dos gráficas estén relacionadas. Cuando lo logremos, el universo tendrá objetos y relaciones, y eso, en el lenguaje del pensamiento relacional, es una **categoría**: el cuarto y último peldaño de la escalera.

## 5.2 Inyecciones de gráficas

En invierno, en el centro de esquí puedes subir y bajar en telesilla o bajar esquiando al pueblo. En **verano** no hay nieve: el telesilla te sube a ver la vista y te baja, pero no hay forma de llegar al pueblo.
"""

# ╔═╡ 0000577d-e539-575c-92b8-bc6952baf521
md"""
!!! pausa "Para pensar"
    ¿Cómo se relacionan las gráficas de verano e invierno?

Una manera *procedimental* de pensarlo: al mapa de verano le **agregamos** el pueblo y sus flechas, o al de invierno le **quitamos** esas cosas. El pensamiento relacional propone otra mirada: el mapa de verano **vive dentro** del de invierno. Mandamos cada vértice de verano a un vértice de invierno y cada flecha a una flecha:
"""

# ╔═╡ aabea449-3d88-58f2-90a7-833b2eea998a
md"""
A esto le llamamos una **inyección de gráficas**. Las siluetas punteadas de la derecha son la gráfica que *recibe*; el resultado final, «qué fue a dónde», es la **imagen** de la primera gráfica en la segunda.

!!! cuidado "Precaución"
    Al inyectar una gráfica **no se vale despegarla**: cada flecha debe seguir unida a su origen y su destino. De lo contrario aparece una flecha colgante.

### Rompecabezas

!!! rompecabezas "Rompecabezas 1"
    ¿De cuántas maneras puedes inyectar un triángulo dirigido en otro igual?

!!! rompecabezas "Rompecabezas 2"
    ¿De cuántas maneras puedes inyectar el triángulo dirigido en la figura 5.3?
"""

# ╔═╡ c941cc0c-2605-51cc-8d7b-73f5606a74a2
md"""
!!! rigor "Rigor: «¿doce?» sí son doce"
    El libro deja la respuesta del rompecabezas 2 con signo de interrogación. La búsqueda exhaustiva lo confirma: **12**. La razón: la figura tiene **cuatro** triángulos dirigidos (los tres de las esquinas y el del centro, que también es un ciclo), y cada uno recibe al triángulo en **tres** rotaciones; ``4 \times 3 = 12``. Las reflexiones no cuentan, porque invertirían el sentido de las flechas.

!!! pausa "Pausa para pensar"
    ¿Qué estrategia usaste para contar? ¿Sistemática o de prueba y error? ¿Podrías diseñar un **algoritmo** que una computadora siga para resolver estos problemas? (Lo haremos en unos minutos.)

### Inyecciones como datos

Para la computadora, una inyección es un **par de mapas**: un *mapa de vértices* ``\alpha_V \colon V_X \to V_Y`` y un *mapa de flechas* ``\alpha_A \colon A_X \to A_Y``. ¿Qué condición deben cumplir para que la gráfica no se despegue? Acomoda los mapas en un cuadrado: los de origen en horizontal y los de ``\alpha`` en vertical.

```math
\begin{array}{ccc}
A_X & \xrightarrow{\ \operatorname{src}\ } & V_X \\[2pt]
{\scriptstyle \alpha_A}\big\downarrow & & \big\downarrow{\scriptstyle \alpha_V} \\[2pt]
A_Y & \xrightarrow{\ \operatorname{src}\ } & V_Y
\end{array}
```

Desde una flecha ``a`` arriba a la izquierda hay **dos rutas**. La *de arriba* lleva al «vértice que recibe el origen de ``a``», ``\alpha_V(\operatorname{src}(a))``. La *de abajo* lleva al «origen de la imagen de ``a``», ``\operatorname{src}(\alpha_A(a))``. Que la gráfica **se despegue** significa, literalmente, que esos dos vértices son distintos.
"""

# ╔═╡ 773b0325-9f9b-5c73-8454-809084d6f4a0
md"""
Así que podemos **definir** una inyección con una condición de lazo cerrado: desde cualquier flecha, las dos rutas alrededor del cuadrado deben cerrar. En el lenguaje del pensamiento relacional, las condiciones de lazo cerrado se llaman **condiciones de conmutatividad**, y un cuadrado donde las dos rutas coinciden **conmuta**.

!!! definicion "Definición 5.1 (Inyección de gráficas)"
    Una **inyección** de la gráfica ``X`` en la gráfica ``Y`` es un par de funciones **inyectivas** ``\alpha_V \colon V_X \to V_Y`` y ``\alpha_A \colon A_X \to A_Y`` tales que los cuadrados de origen y de destino conmutan:
    ```math
    \alpha_A \mathbin{⨟} \operatorname{src}_Y = \operatorname{src}_X \mathbin{⨟} \alpha_V, \qquad \alpha_A \mathbin{⨟} \operatorname{tgt}_Y = \operatorname{tgt}_X \mathbin{⨟} \alpha_V.
    ```

!!! margen "Para el especialista"
    En la categoría de gráficas (y en cualquier ``\mathcal{C}\text{-}\mathsf{Set}``) las inyecciones son exactamente los **monomorfismos**: los morfismos ``\alpha`` tales que ``\beta \mathbin{⨟} \alpha = \gamma \mathbin{⨟} \alpha`` implica ``\beta = \gamma``.

## 5.3 Morfismos de gráficas

En el capítulo 0, Paul y Toni se turnaban los platos hasta que llegó Tuco. Resulta que Paul y Toni son **diestros** y Tuco es **zurdo**. Hay otra gráfica que también describe la rutina, ahora en términos de la mano de quien lava: una versión de **grano grueso** (*coarse-graining*), con menos detalle.
"""

# ╔═╡ c3cc38da-6918-59ca-9396-9371b3f98130
md"""
Paul y Toni van a *Diestros*; sus dos flechas, al lazo de *Diestros*. No es una inyección (junta cosas), pero **conserva la conectividad**: aunque algunas flechas quedan encimadas, cada una sigue saliendo de su origen y llegando a su destino. Las condiciones de conmutatividad son exactamente lo que se necesita para que la gráfica no se rompa.

!!! definicion "Definición 5.2 (Morfismo de gráficas)"
    Un **morfismo** ``\alpha \colon X \to Y`` de gráficas es un par de funciones ``\alpha_V \colon V_X \to V_Y`` y ``\alpha_A \colon A_X \to A_Y`` (no necesariamente inyectivas) que hacen conmutar los cuadrados de origen y destino de la Definición 5.1.

!!! clave "Idea clave"
    Un morfismo de gráficas es una buena manera de **identificar una gráfica dentro de otra**: conserva la conectividad de la gráfica de salida (el *dominio*) y puede juntar información. Las inyecciones son el caso particular en que no se junta nada.

El mismo esquema de cuadrados sirve para **cualquier** esquema, no solo para gráficas: hay un cuadrado por cada flecha generadora.

!!! definicion "Definición 5.3 (Morfismo de instancias)"
    Sean ``X, Y`` instancias de un esquema ``\mathcal{C}``. Un **morfismo** ``\alpha \colon X \to Y`` es una familia de funciones ``\alpha_c \colon X(c) \to Y(c)``, una por objeto, tal que para **cada** flecha generadora ``f \colon c \to d`` el **cuadrado de naturalidad** conmuta:
    ```math
    X(f) \mathbin{⨟} \alpha_d = \alpha_c \mathbin{⨟} Y(f), \qquad\text{es decir,}\qquad \alpha_d\big(X(f)(x)\big) = Y(f)\big(\alpha_c(x)\big)\ \ \forall x \in X(c).
    ```

En Julia la definición se lee casi igual: por cada flecha `f` y cada elemento `x`, se comparan la ruta de arriba y la de abajo.
"""

# ╔═╡ 126412ba-1d6e-5f4c-9bf4-e2c9177917a4
md"""
### Un algoritmo para contar

Ya podemos responder la pausa de la sección 5.2. El algoritmo más directo es la definición misma: probar **todas** las parejas de funciones y quedarse con las que hacen conmutar los cuadrados.
"""

# ╔═╡ 1ab79d37-0853-5f7d-9f4b-b8a58a8d0228
md"""
Revisar ``|V_Y|^{|V_X|} \cdot |A_Y|^{|A_X|}`` candidatos se vuelve imposible muy rápido: para el hexágono y el triángulo de abajo serían ``3^6 \cdot 3^6 = 531\,441``. Por eso la función `morfismos` que usamos en todo el cuaderno es más lista: asigna **un elemento a la vez** y abandona una rama en cuanto un cuadrado ya no puede conmutar (búsqueda con *retroceso*). Las dos dan la misma respuesta; su código está en *Detrás del telón*.

!!! margen "Para comprobarlo"
    Escribe en una celda nueva `length(morfismos_ingenuos(hexagono, triangulo_dirigido))`. Tardará un poco más, pero dará lo mismo que `morfismos`.

### Sé como eres

Toda gráfica tiene un morfismo especial a sí misma, que manda cada vértice y cada flecha a sí mismos. El libro lo llama el morfismo **«sé como eres»**; su nombre técnico es la **identidad**, ``\mathrm{id}_X``. Parece aburrido, pero sirve para decir con precisión cuándo dos gráficas son *la misma*.

!!! definicion "Definición 5.4 (Isomorfismo)"
    Un morfismo ``\alpha \colon X \to Y`` es un **isomorfismo** si existe ``\beta \colon Y \to X`` con ``\alpha \mathbin{⨟} \beta = \mathrm{id}_X`` y ``\beta \mathbin{⨟} \alpha = \mathrm{id}_Y``. Entonces decimos que ``X`` y ``Y`` son **isomorfas**: la misma forma con otros nombres.

!!! teorema "Proposición 5.5"
    Un morfismo de instancias ``\alpha`` es un isomorfismo si y solo si cada componente ``\alpha_c`` es biyectiva.

!!! demostracion "Demostración"
    (⇒) Si ``\beta`` es su inversa, en cada objeto ``\alpha_c \mathbin{⨟} \beta_c = \mathrm{id}`` y ``\beta_c \mathbin{⨟} \alpha_c = \mathrm{id}``, así que ``\alpha_c`` es biyectiva. (⇐) Si cada ``\alpha_c`` es biyectiva, sea ``\beta_c = \alpha_c^{-1}``. Falta ver que ``\beta`` es un morfismo: dada ``f \colon c \to d``, partimos de ``\alpha_d \circ X(f) = Y(f) \circ \alpha_c``; componiendo con ``\beta_d`` por la izquierda y con ``\beta_c`` por la derecha queda ``X(f) \circ \beta_c = \beta_d \circ Y(f)``, que es el cuadrado de ``\beta``.

!!! pausa "Pausa para pensar (del libro)"
    Si la gráfica ``X`` se inyecta en ``Y`` y ``Y`` se inyecta en ``X``, ¿qué puedes decir de ``X`` y ``Y``?

!!! teorema "Proposición 5.6"
    Si hay inyecciones ``X \to Y`` y ``Y \to X`` entre gráficas **finitas**, entonces ``X`` y ``Y`` son isomorfas.

!!! demostracion "Demostración"
    Una función inyectiva entre conjuntos finitos no puede tener más elementos en su dominio que en su codominio. Las dos inyecciones dan ``|V_X| \le |V_Y| \le |V_X|`` y ``|A_X| \le |A_Y| \le |A_X|``, así que los tamaños coinciden. Una función inyectiva entre conjuntos finitos del **mismo** tamaño es biyectiva; por lo tanto la inyección ``X \to Y`` tiene componentes biyectivas y, por la Proposición 5.5, es un isomorfismo.

El romance, el folleto de esquí y los platos del capítulo 0 se inyectan unos en otros; por eso son isomorfos. ¿Cuántos isomorfismos hay entre el romance y los platos? (Entre gráficas finitas del mismo tamaño, las inyecciones son justamente los isomorfismos.)
"""

# ╔═╡ 586f206e-2748-5563-acbb-872e7065f967
md"""
### Morfismos de gráficas en Julia

Ahora los rompecabezas 3 a 7 del libro.

!!! rompecabezas "Rompecabezas 3"
    La gráfica de la izquierda es la de verano: dos flechas opuestas. ¿Cuántos morfismos hay de ella a la gráfica de la derecha? (¿La reconoces? Es la del romance, sin nombres.) Ojo: no todos son inyecciones.
"""

# ╔═╡ 3b32ae86-bedc-5502-bed4-8e0101d8953f
md"""
!!! rompecabezas "Rompecabezas 4 y 5"
    ¿De cuántas maneras se puede mandar un triángulo dirigido a un hexágono dirigido? ¿Y el hexágono al triángulo?
"""

# ╔═╡ 68db52cd-56bd-546c-b31f-40036f496190
md"""
### Contar con matrices

!!! margen "Más allá del libro"
    Esta parte no está en el libro. Solo usa multiplicación de matrices.

Se puede contar sin buscar. Guarda la gráfica en su **matriz de adyacencia** ``M``: la entrada ``M_{ij}`` dice cuántas flechas van de ``i`` a ``j``.

!!! teorema "Proposición (los ciclos se cuentan con la traza)"
    La entrada ``(i, j)`` de ``M^k`` es el número de caminos de ``k`` flechas que van de ``i`` a ``j``. Por eso, si ``C_k`` es el ciclo dirigido de ``k`` flechas,
    ```math
    \big|\{\text{morfismos } C_k \to G\}\big| \;=\; \operatorname{tr}(M^k) \;=\; \sum_i (M^k)_{ii}.
    ```

!!! demostracion "Demostración"
    Por inducción. Para ``k = 1`` es la definición de ``M``. Un camino de ``k + 1`` flechas de ``i`` a ``j`` es un camino de ``k`` flechas de ``i`` a algún ``l``, seguido de una flecha de ``l`` a ``j``; al sumar sobre ``l`` queda ``\sum_l (M^k)_{il}\,M_{lj} = (M^{k+1})_{ij}``. Por último, un morfismo ``C_k \to G`` es exactamente un camino de ``k`` flechas que **regresa** al vértice donde empezó: la diagonal de ``M^k``.

Mira las potencias de la matriz de la figura 5.3. En ``M`` y ``M^2`` la diagonal es puro cero: no hay lazos ni caminos de ida y vuelta. En ``M^3`` aparecen los triángulos, y su traza es el **doce** del rompecabezas 2:
"""

# ╔═╡ 6c8e9c42-1679-5b66-b723-8affbd2614ca
md"""
Y la «pregunta tramposa» se contesta sola: ``\operatorname{tr}(M_{\text{hexágono}}^3) = 0`` y ``\operatorname{tr}(M_{\text{triángulo}}^6) = 3``. Julia compara la traza con la búsqueda exhaustiva en varias gráficas del cuaderno:
"""

# ╔═╡ c426b067-4c1f-584b-aff3-879b42a311bc
md"""
!!! rompecabezas "Rompecabezas 6"
    ¿Cuántos morfismos hay de la *hoja* (izquierda: un vértice con lazo y una flecha hacia otro vértice) a la *estrella* (derecha: lazos en el centro y en una punta)?
"""

# ╔═╡ 6aa9a8b0-bb39-5c1b-8690-887ce6ef395a
md"""
!!! rompecabezas "Rompecabezas 7"
    El mismo de antes, pero con **gráficas reflexivas**: cada vértice tiene su lazo especial, y esos son los únicos lazos.
"""

# ╔═╡ 375b1f32-faa1-5557-8d18-a14e86d86963
md"""
!!! rigor "Rigor: una discrepancia que se resuelve con cuidado"
    En la **figura** del libro, los lazos de color de la hoja y de la estrella **son** los lazos especiales (los únicos que hay). En el **código** del libro, en cambio, se crean gráficas reflexivas, que ya traen sus lazos, y **además** se agregan los lazos de color: cada vértice con lazo termina con dos. Julia cuenta las dos versiones:
"""

# ╔═╡ 59d9b97e-c838-591b-b579-cd7ef59e98da
md"""
Con las gráficas de la figura salen **7**, como dice el libro. Con las del código, la respuesta correcta es **16**: el lazo extra multiplica las opciones. Las dos respuestas son correctas *para su gráfica*. Las búsquedas exhaustivas no se cansan ni se confunden; por eso, en matemáticas aplicadas, verificar con la computadora es parte del rigor.

!!! observacion "Observación (por qué cambian las cuentas)"
    En una gráfica reflexiva, un morfismo debe mandar lazos especiales a lazos especiales (lo exige el cuadrado de ``\operatorname{refl}``). A cambio, **cualquier** flecha puede colapsarse en el lazo especial de un vértice: es la manera de «quedarse quieto». Y el libro lo subraya: Julia cuenta igual para gráficas dirigidas que para reflexivas, sin código especial.
"""

# ╔═╡ 64b6fb43-24b0-5453-97bc-6b0ca1c953f5
md"""
## 5.4 La categoría de instancias

Mira otra vez un morfismo: arriba están los datos de ``X``, abajo los de ``Y``, y los mapas verticales van de arriba hacia abajo. Todo el paquete *se siente* como una flecha de ``X`` a ``Y``. Igual que en el capítulo 3, envolvemos todos los detalles en una nueva flecha gorda: una **flecha entre gráficas**. (El libro promete que es la última clase de flecha. Promesa cumplida.)

Para nosotros, un morfismo es el proceso geométrico de colocar una gráfica dentro de otra; para la computadora, es un par de mapas con cuadrados que conmutan. Las dos descripciones coinciden exactamente: si pensamos solo de manera geométrica, todo lo que pensemos se puede codificar. Los tres morfismos del rompecabezas 3 son, en el universo, **tres flechas** entre dos gráficas:
"""

# ╔═╡ 0dea632e-97ac-595e-98c9-e51e0cb320af
md"""
Este universo de gráficas y flechas es una **categoría**: la *categoría de instancias* del esquema. Cuando Julia cuenta los tres morfismos, es como un genio que mira dentro de la categoría y saca todas las flechas que cumplen la descripción. El libro se detiene aquí; nosotros vamos a dar la definición precisa y a comprobarla.

!!! margen "Más allá del libro"
    Lo que sigue (de la Definición 5.7 a la Proposición 5.15) formaliza la palabra *categoría* del libro. Es la teoría de Eilenberg y Mac Lane (1945).

!!! definicion "Definición 5.7 (Categoría)"
    Una **categoría** ``\mathsf{C}`` consta de una colección de **objetos**; para cada par de objetos ``a, b``, un conjunto ``\mathsf{C}(a, b)`` de **flechas** ``f \colon a \to b``; una **composición** que a ``f \colon a \to b`` y ``g \colon b \to c`` les asigna ``f \mathbin{⨟} g \colon a \to c``; y para cada objeto una **identidad** ``\mathrm{id}_a \colon a \to a``; tales que, para todas las flechas componibles,
    ```math
    \mathrm{id}_a \mathbin{⨟} f = f = f \mathbin{⨟} \mathrm{id}_b, \qquad (f \mathbin{⨟} g) \mathbin{⨟} h = f \mathbin{⨟} (g \mathbin{⨟} h).
    ```

Eso es todo. Lo poderoso es cuántas cosas cumplen esta definición. Para categorías **finitas**, la computadora puede revisar todos los casos:
"""

# ╔═╡ 0547dbd0-e438-5d41-a60e-d328964ab04c
md"""
!!! ejemplo "Ejemplo 5.8 (Los conjuntos y las funciones)"
    Los conjuntos ``\{1\}``, ``\{1, 2\}`` y ``\{1, 2, 3\}`` y **todas** las funciones entre ellos: 56 funciones, 1 618 pares componibles y 48 340 ternas componibles.
"""

# ╔═╡ 64c7e805-a1af-5d0b-93b0-4434aa8859b7
md"""
Para *todos* los conjuntos no hace falta la computadora: la composición de funciones es asociativa y tiene identidades (capítulo 4). Esa categoría se llama ``\mathsf{Set}`` (en algunos textos en español, ``\mathsf{Conj}``).

!!! ejemplo "Ejemplo 5.9 (Un orden es una categoría)"
    Los números del 1 al 12 ordenados por divisibilidad (un *conjunto parcialmente ordenado*): hay una flecha ``a \to b`` cuando ``a`` divide a ``b``. Componer es la transitividad; la identidad, que cada número se divide a sí mismo. Este orden aparece en la sección 2.1.1 de la tesis de Libkind, y es una gráfica reflexiva, como anunciaba el capítulo 4.
"""

# ╔═╡ 2eb1af7d-be9b-597f-954b-fe005378cff6
md"""
!!! teorema "Proposición 5.10 (Las instancias forman una categoría)"
    Para cualquier esquema ``\mathcal{C}``, las instancias de ``\mathcal{C}`` y sus morfismos forman una categoría ``\mathcal{C}\text{-}\mathsf{Set}``, con la composición ``(\alpha \mathbin{⨟} \beta)_c = \beta_c \circ \alpha_c`` y las identidades ``(\mathrm{id}_X)_c = \mathrm{id}_{X(c)}``.

!!! demostracion "Demostración"
    Hay que ver que ``\alpha \mathbin{⨟} \beta`` es un morfismo. Para ``f \colon c \to d`` se **pegan** los dos cuadrados: ``(\beta_d \circ \alpha_d) \circ X(f)`` ``{} = \beta_d \circ Y(f) \circ \alpha_c`` ``{} = Z(f) \circ (\beta_c \circ \alpha_c)``, usando primero el cuadrado de ``\alpha`` y luego el de ``\beta``. La identidad conmuta trivialmente. La asociatividad y las leyes de identidad se cumplen componente por componente porque se cumplen para funciones.

Tomemos cinco gráficas y **todos** los morfismos entre ellas (son 27):
"""

# ╔═╡ 0468a7d6-fe96-52d1-888f-aa243c18a275
md"""
!!! ejemplo "Ejemplo 5.11 (¡El esquema también es una categoría!)"
    Los caminos de un esquema se componen pegándolos y el camino vacío es la identidad: es la **categoría libre** sobre la gráfica de flechas generadoras. Si además identificamos dos caminos cuando uno se obtiene del otro reemplazando un tramo ``p`` por ``q`` (o ``q`` por ``p``) para alguna ecuación ``p = q`` —es decir, cocientamos por la **congruencia** generada por las ecuaciones, la menor relación de equivalencia que las contiene y es compatible con la composición—, obtenemos la categoría **presentada** por el esquema. En el esquema reflexivo cada camino se simplifica con las ecuaciones (``\operatorname{refl} \mathbin{⨟} \operatorname{src} \to \mathrm{id}``, ``\operatorname{refl} \mathbin{⨟} \operatorname{tgt} \to \mathrm{id}``) hasta su **forma normal**. Estos son todos los caminos de ``A`` a ``A``:
"""

# ╔═╡ 39a07172-dfce-55ab-aa44-5a45e469bc4c
md"""
Tres flechas: la identidad, «ve a tu origen y toma su lazo» y «ve a tu destino y toma su lazo». Caminos más largos, como ``\operatorname{src} \mathbin{⨟} \operatorname{refl} \mathbin{⨟} \operatorname{src} \mathbin{⨟} \operatorname{refl}``, se reducen a uno de esos tres.
"""

# ╔═╡ 44f2b229-f60a-5e83-9a47-aa8d5d3d1810
md"""
### Funtores y transformaciones naturales

!!! definicion "Definición 5.12 (Funtor)"
    Un **funtor** ``F \colon \mathsf{C} \to \mathsf{D}`` asigna a cada objeto ``a`` de ``\mathsf{C}`` un objeto ``F(a)`` de ``\mathsf{D}`` y a cada flecha ``f \colon a \to b`` una flecha ``F(f) \colon F(a) \to F(b)``, de modo que ``F(\mathrm{id}_a) = \mathrm{id}_{F(a)}`` y ``F(f \mathbin{⨟} g) = F(f) \mathbin{⨟} F(g)``.

!!! teorema "Proposición 5.13 (Una instancia es un funtor)"
    Una instancia de un esquema ``\mathcal{C}`` es exactamente un funtor de la categoría presentada por ``\mathcal{C}`` en ``\mathsf{Set}`` cuyos valores ``F(c)`` son conjuntos finitos.

!!! demostracion "Demostración"
    Un funtor queda determinado por lo que hace en las flechas generadoras, porque cualquier otra flecha es un camino y ``F`` debe respetar la composición: ``F(f_1 \mathbin{⨟} \cdots \mathbin{⨟} f_k) = F(f_k) \circ \cdots \circ F(f_1)``. Esa asignación está **bien definida** en la categoría presentada exactamente cuando ``F(p) = F(q)`` para cada ecuación ``p = q``, que es la condición de la Definición 3.2: si las ecuaciones se respetan, también se respeta la congruencia que generan, porque ``F(u \mathbin{⨟} p \mathbin{⨟} w) = F(u) \mathbin{⨟} F(p) \mathbin{⨟} F(w) = F(u \mathbin{⨟} q \mathbin{⨟} w)``. Recíprocamente, una instancia define así un funtor, y las dos construcciones son inversas una de la otra.

!!! margen "¿Finitos o no?"
    La Definición 3.2 pide conjuntos finitos porque deben caber en la computadora. Nada en las demostraciones usa esa finitud, salvo la Proposición 5.6; por eso escribimos ``\mathcal{C}\text{-}\mathsf{Set}`` y ``[\mathcal{C}, \mathsf{Set}]``, como en los libros, aunque aquí todos los ejemplos sean finitos.

Julia revisa que la gráfica reflexiva del capítulo 4 respeta composición, identidades y ecuaciones en todos los caminos de longitud a lo más 4:
"""

# ╔═╡ a2b148d4-1e2e-5a78-9371-c3e023a25f54
md"""
!!! definicion "Definición 5.14 (Transformación natural)"
    Dados funtores ``F, G \colon \mathsf{C} \to \mathsf{D}``, una **transformación natural** ``\alpha \colon F \Rightarrow G`` es una flecha ``\alpha_a \colon F(a) \to G(a)`` por objeto tal que ``F(f) \mathbin{⨟} \alpha_b = \alpha_a \mathbin{⨟} G(f)`` para toda ``f \colon a \to b``.

¡Es exactamente la Definición 5.3! Un morfismo de instancias **es** una transformación natural, y sus cuadrados son los mismos que pedimos que conmuten desde la sección 5.2. Por eso ``\mathcal{C}\text{-}\mathsf{Set}`` también se escribe ``[\mathcal{C}, \mathsf{Set}]``: la categoría de funtores de ``\mathcal{C}`` en ``\mathsf{Set}``. A un funtor ``\mathcal{C} \to \mathsf{Set}`` también se le llama **copregavilla** sobre ``\mathcal{C}`` (una *pregavilla* es un funtor ``\mathcal{C}^{\mathrm{op}} \to \mathsf{Set}``).

!!! pausa "Pausa para pensar"
    En el esquema reflexivo, ¿cuántas flechas tiene ``\operatorname{Hom}(V, A)``?
"""

# ╔═╡ 79612b3d-2b76-5d80-95de-ecf0f8d3eedd
md"""
### Dime con quién andas: el lema de Yoneda en miniatura

!!! margen "Más allá del libro"
    El libro usa este dicho en el capítulo 6. Aquí demostramos que, para las gráficas, es literalmente cierto.

Toma las dos gráficas más pequeñas que se te ocurran: el **punto** ``\bullet`` (un vértice y ninguna flecha) y la **flecha** ``\bullet \to \bullet``. ¿Qué es un morfismo del punto a ``G``? Escoger **un vértice** de ``G``. ¿Y de la flecha a ``G``? Escoger **una flecha** de ``G``, porque sus dos extremos quedan obligados. Además hay dos morfismos ``s, t \colon \bullet \rightrightarrows (\bullet \to \bullet)``, que mandan el punto al inicio o al final de la flecha.

!!! teorema "Proposición 5.15 (Una gráfica es lo que las demás ven en ella)"
    Cualquier gráfica ``G`` se reconstruye, salvo isomorfismo, sin mirar nunca sus datos: basta conocer los morfismos que **llegan** a ella desde ``\bullet`` y desde ``\bullet \to \bullet``, y cómo se componen con ``s`` y ``t``.

!!! demostracion "Demostración"
    Define una gráfica ``G'`` cuyos vértices son los morfismos ``x \colon \bullet \to G`` y cuyas flechas son los morfismos ``a \colon (\bullet \to \bullet) \to G``, con ``\operatorname{src}(a) = s \mathbin{⨟} a`` y ``\operatorname{tgt}(a) = t \mathbin{⨟} a``. A cada ``x`` le corresponde el vértice que escoge, y a cada ``a``, la flecha que escoge; las dos correspondencias son biyectivas. El morfismo ``s \mathbin{⨟} a`` escoge el origen de la flecha que escoge ``a``, y ``t \mathbin{⨟} a``, su destino. Los cuadrados conmutan y, por la Proposición 5.5, ``G' \cong G``.

La demostración es un algoritmo:
"""

# ╔═╡ d3f61a65-9317-585e-9c81-ee8617a31a1d
md"""
Es un caso del **lema de Yoneda**, quizá el resultado más citado de la teoría de categorías: un objeto queda determinado, salvo isomorfismo, por la red completa de sus relaciones con los demás. «Dime con quién andas y te diré quién eres» no es solo un dicho: es un teorema. En el capítulo 6 lo usaremos para **definir** un objeto diciendo únicamente cómo se relaciona con los otros.
"""

# ╔═╡ 3286dadb-1d56-52f4-9e4a-f7ccdd2a0b39
md"""
| Peldaño | Lo que es | Su nombre en teoría de categorías |
|:--------|:----------|:----------------------------------|
| 1. Dibujos | puntos y flechas | — |
| 2. Datos | conjuntos y funciones `src`, `tgt` | una instancia: un funtor ``\mathcal{C} \to \mathsf{Set}`` |
| 3. Planos | objetos, flechas, ecuaciones | un esquema: una categoría finitamente presentada |
| 4. Universos | todas las instancias y sus morfismos | la categoría ``[\mathcal{C}, \mathsf{Set}]`` |

## 5.5 Resumen

!!! resumen "Resumen del capítulo 5"
    Desarrollamos la idea crucial de **morfismo de gráficas** desde dos puntos de vista, el geométrico (humano) y el de los cuadrados conmutativos (computacional), y vimos que coinciden exactamente (Definiciones 5.1 a 5.4). Los diagramas conmutativos son el pan de cada día de la teoría de categorías. Las instancias y sus morfismos forman una **categoría** (Proposición 5.10), y una gráfica queda determinada por los morfismos que llegan a ella (Proposición 5.15). En los capítulos 6 y 7 descubriremos patrones de morfismos que corresponden a operaciones útiles —pegar, borrar, reemplazar— y veremos que nos ponen en una posición muy ventajosa frente a las flechas colgantes. Para profundizar, el libro recomienda *Conceptual Mathematics* de Lawvere y Schanuel.
"""

# ╔═╡ 41701be6-a662-5692-acdc-3338e7142fa9
md"""
## 6.1 Introducción

Hasta aquí: las gráficas modelan relaciones, un morfismo identifica una gráfica dentro de otra (puede juntar cosas, pero **siempre conserva la conectividad**), y todas las gráficas con sus morfismos forman un universo, una **categoría**. En este capítulo *vivimos* dentro de la categoría de gráficas no dirigidas (simétricas) y aprendemos a **combinar dos gráficas en una**, algo parecido a sumar dos números (al final veremos que sumar números **es** combinar gráficas sin aristas).

Un ejemplo. Paul dice ser amigo de Tuco (otro Tuco: el gato de su vecino). Paul también es amigo de Brendan, Angeline y Priyaa, autores del libro. Si **pegamos** las dos gráficas de amistad por el vértice común, Paul, aparece información nueva: Tuco es *amigo de un amigo* de los tres.
"""

# ╔═╡ 7e197b89-2f00-519b-9e95-9ebc0d920afa
md"""
El ejemplo engaña por sencillo: a ojo, todos sabemos pegar dos gráficas pequeñas. Las gráficas del mundo real, en cambio, son enormes, y pegarlas con lápiz y papel es imposible. La meta del capítulo es capturar nuestro sentido común en una forma **computable**, para que todos estemos de acuerdo, sin ambigüedad, en qué *significa* pegar dos gráficas. Lo haremos con un juego de mímica.

## 6.2 Combinar gráficas con memes

!!! clave "El juego"
    **Meta:** describir el resultado de pegar dos gráficas que se traslapan, al que llamaremos su **pushout**. **Regla:** la descripción **no puede mencionar** los vértices, las aristas ni los mapas de origen y destino del pushout.

¿Por qué esa regla? Porque una gráfica pegada debe «saber» qué gráficas pegó; si miramos adentro, nos encerramos en un solo mundo y perdemos de vista a los demás. Hay que quedarse en el nivel de la categoría (el peldaño 4) y hablar solo de **relaciones**. Usaremos dos «memes» del capítulo anterior: los morfismos y los diagramas conmutativos.

### La forma del traslape

Para pegar hay que saber qué tienen en común las dos gráficas. Un morfismo identifica una gráfica dentro de otra, así que la parte común es una gráfica ``K`` con **dos** morfismos que salen de ella:

!!! definicion "Definición 6.1 (Span, traslape)"
    Un **span** de ``X`` a ``Y`` es un objeto ``K`` con dos flechas ``X \xleftarrow{\ f\ } K \xrightarrow{\ g\ } Y``. Cuando ``X`` y ``Y`` son gráficas, decimos que ``K`` es su **traslape** (*overlap*): las regiones donde ``K`` cae en ``X`` y en ``Y`` son las que tienen en común.

!!! margen "Palabras"
    *Span* no tiene traducción establecida en español, así que se usa en inglés.

Como el traslape es él mismo una gráfica, la parte común **nunca** tiene flechas colgantes. En el ejemplo de los amigos, ``K`` es el vértice Paul. Los morfismos del traslape no tienen que ser inyectivos: lo que importa es la conectividad. Piensa en pegar el asa rota de una taza con dos gotas de pegamento: la taza, el asa y las gotas.

### Primera pasada: el cuadrado conmuta

Preguntémosle a otras gráficas: *¿cómo te relacionas con el pushout?* («Dime con quién andas y te diré quién eres».) Las primeras en contestar son ``X`` y ``Y``: como el pushout las pega, **las dos deben vivir dentro de él**, con morfismos ``i_X \colon X \to P`` e ``i_Y \colon Y \to P``. Además, el traslape debe caer en el **mismo lugar** del pushout, llegue por ``X`` o por ``Y``:
```math
\begin{array}{ccc}
K & \xrightarrow{\ f\ } & X \\[2pt]
{\scriptstyle g}\big\downarrow & & \big\downarrow{\scriptstyle i_X} \\[2pt]
Y & \xrightarrow{\ i_Y\ } & P
\end{array}
\qquad\qquad f \mathbin{⨟} i_X = g \mathbin{⨟} i_Y .
```
En la taza: los puntos de la taza y del asa que se pegaron ya no se distinguen en el objeto pegado.

!!! rompecabezas "Rompecabezas"
    El traslape es una arista; ``X`` y ``Y`` son triángulos que la contienen. ¿Puedes proponer **dos** gráficas distintas que hagan conmutar el cuadrado?
"""

# ╔═╡ 883029ef-550b-5ae4-9654-b14f45a11ca9
md"""
### Segunda pasada: la propiedad universal

Muchos candidatos pasan la primera prueba. ¿Cuál es el «más natural»? El libro propone el principio del **mínimo esfuerzo**: el candidato 1 mantiene separados a ``X`` y ``Y`` salvo en el traslape; no junta información (como 2 y 4) ni agrega nada (como 3). Para precisar esa intuición, ``P`` le pregunta a cada candidato *¿cómo te relacionas conmigo?* La tabla de arriba lleva la cuenta, contando solo las flechas que hacen conmutar los dos triángulos:

- desde el candidato 1 hay **exactamente una** flecha hacia **cada** candidato (columna ``P \to Z``);
- del candidato 2 **no** hay flechas de regreso: lo que se juntó ya no se puede separar;
- del candidato 3 hay **dos**: el vértice extra (el 5) cuelga del 3, así que puede mandarse a cualquiera de los dos vecinos del 3, que son los vértices 1 y 2 del traslape;
- del candidato 4 **no** hay: su lazo no cabe en una gráfica sin lazos.

Esa armonía de relaciones tiene nombre: **propiedad universal**.

!!! definicion "Definición 6.2 (Pushout)"
    Dado un span ``X \xleftarrow{f} K \xrightarrow{g} Y``, un **pushout** es un objeto ``P`` con flechas ``i_X \colon X \to P`` e ``i_Y \colon Y \to P`` tales que
    1. ``f \mathbin{⨟} i_X = g \mathbin{⨟} i_Y`` (el cuadrado conmuta), y
    2. **(propiedad universal)** para todo objeto ``Z`` con flechas ``c_X \colon X \to Z`` y ``c_Y \colon Y \to Z`` tales que ``f \mathbin{⨟} c_X = g \mathbin{⨟} c_Y``, existe **una única** flecha ``u \colon P \to Z`` con ``i_X \mathbin{⨟} u = c_X`` e ``i_Y \mathbin{⨟} u = c_Y``.

!!! info "Cómo se dice «pushout» en español"
    En las tesis mexicanas es común dejar **pushout** en inglés. También encontrarás **suma amalgamada** (sobre todo para conjuntos y grupos), **cuadrado cocartesiano** y **coproducto fibrado**. La construcción dual, con las flechas al revés, es el *pullback* o **producto fibrado**.

### Tercera pasada: unicidad (gratis)

No hay que pedir nada más: la propiedad universal ya obliga a que todos los ganadores sean, en la práctica, el mismo.

!!! teorema "Teorema 6.3 (El pushout es único salvo un único isomorfismo)"
    Si ``(P, i_X, i_Y)`` y ``(P', i'_X, i'_Y)`` son pushouts del mismo span, existe un único isomorfismo ``\varphi \colon P \to P'`` con ``i_X \mathbin{⨟} \varphi = i'_X`` e ``i_Y \mathbin{⨟} \varphi = i'_Y``.

!!! demostracion "Demostración"
    Como ``P'`` hace conmutar el cuadrado, la propiedad universal de ``P`` da una única ``\varphi \colon P \to P'`` con ``i_X \mathbin{⨟} \varphi = i'_X`` e ``i_Y \mathbin{⨟} \varphi = i'_Y``. Por simetría hay una única ``\psi \colon P' \to P`` con las propiedades análogas. Entonces ``\varphi \mathbin{⨟} \psi \colon P \to P`` cumple ``i_X \mathbin{⨟} \varphi \mathbin{⨟} \psi = i_X`` e ``i_Y \mathbin{⨟} \varphi \mathbin{⨟} \psi = i_Y``. Pero el morfismo «sé como eres» ``\mathrm{id}_P`` también las cumple, y la propiedad universal (con ``Z = P``) dice que hay **una sola** flecha así; luego ``\varphi \mathbin{⨟} \psi = \mathrm{id}_P``. Igualmente ``\psi \mathbin{⨟} \varphi = \mathrm{id}_{P'}``, así que ``\varphi`` es un isomorfismo.

!!! clave "Importante"
    La tercera pasada **no** impuso ningún requisito nuevo: que todos los ganadores sean isomorfos es *consecuencia* de las dos primeras.

## 6.3 ¿Qué es un pushout?

Un pushout es cualquier gráfica que pasa la primera y la segunda pasada, y todas las que pasan son «prácticamente la misma». El pensamiento relacional encuentra la solución preguntando **qué** buscamos, en lugar de construir **cómo** y luego verificar que la construcción funciona en todos los casos. En ese sentido, dice el libro, es *no invasivo*.

Aun así, la computadora necesita un **cómo**. Afortunadamente, para instancias de un esquema el pushout se calcula de manera muy concreta:

!!! teorema "Proposición 6.4 (Pushouts de instancias, objeto por objeto)"
    En ``\mathcal{C}\text{-}\mathsf{Set}`` todo span tiene pushout, y se calcula en cada objeto por separado: ``P(c)`` es el cociente de la unión disjunta ``X(c) \sqcup Y(c)`` por la menor relación de equivalencia que identifica ``f_c(k)`` con ``g_c(k)`` para cada ``k \in K(c)``. Las funciones ``X(h)`` y ``Y(h)`` de cada flecha ``h`` del esquema pasan juntas al cociente y definen ``P(h)``.

!!! demostracion "Demostración"
    En conjuntos, ese cociente es el pushout: una función que sale de él es lo mismo que dos funciones que coinciden en lo que se identificó, y eso da la existencia y la unicidad de ``u``. Las funciones pasan al cociente porque ``f`` y ``g`` son morfismos: para cada generador de la relación, ``X(h)(f_c(k)) = f_d(K(h)(k))`` ``{} \sim g_d(K(h)(k)) = Y(h)(g_c(k))``; como la función ``X(h) \sqcup Y(h)`` manda generadores de ``\sim_c`` a elementos ``\sim_d``-equivalentes, también respeta la relación de equivalencia que generan. La ``u`` construida componente a componente es un morfismo porque los dos lados de cada cuadrado de naturalidad son funciones que salen del cociente y coinciden en ``X`` y en ``Y``; por unicidad son iguales. Por último, ``P`` cumple las ecuaciones del esquema porque ``X`` y ``Y`` las cumplen y todo elemento de ``P(c)`` es la clase de un elemento de ``X(c)`` o de ``Y(c)``.

El código es la proposición, línea por línea. La «menor relación de equivalencia» se calcula con una estructura de **unión-búsqueda** (*union-find*): cada elemento apunta a un representante de su clase y, para identificar dos clases, una apunta a la otra.
"""

# ╔═╡ 9c4770be-adac-5b00-814a-99383663899a
md"""
### El algoritmo, paso a paso

Mueve el deslizador para ver cómo la unión-búsqueda va juntando clases en el ejemplo de los dos triángulos: primero en los vértices y después en las flechas. Las ``x_i`` son elementos de ``X`` y las ``y_j`` de ``Y``; los vértices que ya son **el mismo** se pintan del mismo color.
"""

# ╔═╡ b8a1cd21-6998-5977-92ef-13038f3fd80e
md"""
## 6.4 ¡Hora de rompecabezas!

Dibuja cada pushout en papel antes de abrir la respuesta.

!!! rompecabezas "Rompecabezas 1 (pegar por un vértice)"
    El traslape es un solo vértice; ``X`` es un triángulo; ``Y`` es una arista con un lazo en su segundo vértice. El vértice del traslape cae en el vértice **sin** lazo de ``Y``.
"""

# ╔═╡ d3640fd5-fa1e-5219-9e27-71610a21f945
md"""
!!! rompecabezas "Rompecabezas 2 (pegar por una arista que se dobla)"
    El traslape es una arista ``a — b``. En el triángulo cae en una arista normal, pero en ``Y`` **los dos extremos** caen en el vértice con lazo: la arista del traslape se manda al lazo. ¿Cómo queda el traslape dentro del pushout?
"""

# ╔═╡ a433fdbc-2c34-5cef-91f2-a624a6461927
md"""
Como ``Y`` ya identificó los dos extremos, el pushout **también** debe identificarlos: el triángulo se dobla, una de sus aristas se vuelve el lazo y las otras dos quedan como aristas paralelas. Nadie programó ese caso especial; lo obliga el cuadrado conmutativo.

!!! rompecabezas "Rompecabezas 3 (pegar sin pegamento)"
    El traslape es la gráfica **vacía**, ``X`` tiene 3 vértices sueltos y ``Y`` tiene 2. ¿Cuántos vértices tiene el pushout? ¿Qué tiene que ver esto con sumar?
"""

# ╔═╡ b9275d2b-8a8f-59f5-ab29-142d7a028028
md"""
!!! ejercicio "Ejercicio 4 (pushouts finitos)"
    ¿Y si queremos pegar **más** de dos gráficas, ``X_1, \dots, X_n``, todas a lo largo de un mismo traslape ``K``? ¿Qué requisitos debe cumplir el resultado? Pista: extiende las dos pasadas de 2 a ``n`` gráficas.
"""

# ╔═╡ 98d3841f-6799-50f1-bb6b-900379fde91d
md"""
## 6.5 Pushouts en AlgebraicJulia

El libro termina el capítulo mostrando cómo se calcula un pushout con la biblioteca profesional AlgebraicJulia. Nuestro `pegar` hace exactamente lo mismo con unas cuantas líneas de Julia puro; despliega el recuadro para comparar.
"""

# ╔═╡ 33982fc5-eeeb-5da5-8c58-d3b1e403575e
md"""
## 6.6 Resumen

!!! resumen "Resumen del capítulo 6"
    Las cosas se vuelven complejas rápidamente cuando agregamos relaciones y les pedimos cumplir cada vez más restricciones. Pero plantear las cosas bien, de manera relacional, hace la vida más fácil: los matices se resuelven al principio y no hay que pensar con astucia en casos especiales cuando el sistema crece. El **pushout** se define por un cuadrado conmutativo y una propiedad universal (Definición 6.2), es único salvo isomorfismo (Teorema 6.3) y se calcula objeto por objeto (Proposición 6.4). En el capítulo 7 lo usaremos para «buscar y reemplazar» en gráficas. ¡De aquí en adelante todo es más fácil!
"""

# ╔═╡ b5b60642-d548-53fe-80d7-bb002a55dee1
md"""
## 7.1 Introducción

«Buscar y reemplazar» es una de las funciones más útiles de un procesador de texto. Pero, recuerda el libro, en el mundo real *encontrar* algo y *reemplazarlo* sin atender a sus conexiones ha causado mucho daño. Un ejemplo sencillo y sin política: **dejar el azúcar**. El plan ingenuo es quitar el azúcar de la vida y ya. Pero el azúcar está **conectado** con otras cosas (con estar contento, por ejemplo); al arrancarla, esas conexiones quedan rotas, el sistema se vuelve inestable y la manera más fácil de estabilizarlo es… regresar al azúcar.

Si queremos cambiar algo, conviene empezar por algo simple. En este capítulo construiremos una manera de modificar gráficas **bien**: sin conexiones rotas (flechas colgantes) y haciendo exactamente los cambios que queremos.

## 7.2 Cómo especificar «buscar y reemplazar»

En un procesador de texto hay dos casillas: *Buscar* y *Reemplazar con*. En una gráfica, las dos se llenan con gráficas: un **patrón** que se busca y su **reemplazo**. Por ejemplo, buscar un vértice con lazo y reemplazarlo por un camino de tres vértices con un lazo en medio, dentro de esta gráfica anfitriona:
"""

# ╔═╡ 4b6bf99f-6030-5789-9fb2-10fff3231856
md"""
El patrón aparece en el vértice 3 de la anfitriona. Pero hay **dos** maneras de reemplazarlo: poner ahí el vértice de en medio del reemplazo *conservando* el lazo (reemplazo 1), o poner ahí el vértice de la izquierda del reemplazo, **borrando** el lazo viejo (reemplazo 2). En un texto solo hay una manera de reemplazar; en una gráfica hay que decir además **cómo se relacionan** el patrón y su reemplazo, es decir, **dónde se traslapan**. ¡Ya sabemos especificar traslapes! Con un span, como en el capítulo 6.

!!! definicion "Definición 7.1 (Regla de reescritura)"
    Una **regla** es un span ``L \xleftarrow{\ l\ } K \xrightarrow{\ r\ } R`` con ``l`` y ``r`` **inyectivos**: ``L`` es lo que se busca, ``R`` el reemplazo y ``K`` lo que comparten. Lo que está en ``L`` pero no viene de ``K`` **se borra**; lo que está en ``R`` pero no viene de ``K`` **se agrega**. Así, ``l`` es la **regla de borrado** y ``r`` la **regla de adición**.

!!! margen "En la literatura"
    Para la teoría basta que ``l`` sea inyectivo; ``r`` puede juntar elementos (lo usaremos en el capítulo 8).

!!! rompecabezas "Rompecabezas 1"
    ¿Cuál es el traslape ``K`` en el reemplazo 1? ¿Y en el reemplazo 2? Piénsalo y compara con el código.
"""

# ╔═╡ a7122288-56f5-5268-9287-30853564128d
md"""
En el reemplazo 1, el vértice 3 conserva su lazo y gana dos vecinos. En el reemplazo 2, el lazo viejo desaparece y el vértice 3 queda unido a un camino nuevo con el lazo en medio. Misma búsqueda, mismo reemplazo, distinto traslape: resultados distintos.

### Reemplazar = borrar y luego agregar

Fíjate en lo que pasó: lo que estaba en ``L`` fuera del traslape se **borró** de la anfitriona; lo que está en ``R`` fuera del traslape se **agregó**. El traslape mismo no cambia: es exactamente lo que queda de ``L`` después de borrar.

!!! rompecabezas "Rompecabezas 2"
    Buscar: dos vértices sueltos. Reemplazar con: una arista entre ellos. Anfitriona: dos vértices unidos por **dos** aristas. ¿Qué queda?
"""

# ╔═╡ bf33ae92-2a30-5fcf-a87e-c179ed2d6457
md"""
Tres aristas paralelas: la regla agrega una arista y no le importa que ya hubiera otras.

!!! rompecabezas "Rompecabezas 3"
    Buscar: tres vértices sueltos, 1, 2 y 3. Traslape: los vértices 1 y 2. Reemplazar con: una arista de 1 a 2. La coincidencia manda 1, 2 y 3 a los vértices con esos números de la anfitriona.
"""

# ╔═╡ b69978e4-808b-599e-bab0-1c68a3928afd
md"""
El vértice 3 se borra (está en ``L`` pero no en ``K``) y aparece una segunda arista entre 1 y 2.

!!! clave "Idea clave"
    La interfaz de «buscar y reemplazar» es un span ``L \leftarrow K \rightarrow R``: el morfismo inyectivo ``K \to L`` especifica qué se **borra** y el morfismo inyectivo ``K \to R`` qué se **agrega**.

## 7.3 Encontrar una coincidencia

Un procesador de texto busca coincidencias **exactas** de una cadena. En una gráfica, lo que importa es la **conectividad**: buscamos lugares con la misma conectividad que el patrón. «Misma conectividad» suena a morfismo.

!!! definicion "Definición 7.2 (Coincidencia)"
    Una **coincidencia** (*match*) del patrón ``L`` en la anfitriona ``G`` es un morfismo ``m \colon L \to G``. Puede haber muchas coincidencias, o ninguna, y no tienen que ser inyectivas.

Por ejemplo, dos vértices sueltos tienen **cuatro** coincidencias en dos vértices sueltos: dos inyectivas y dos que mandan ambos vértices al mismo lugar.
"""

# ╔═╡ 7e168e42-073d-57c4-be37-ceef85c967bd
md"""
!!! rompecabezas "Rompecabezas 4"
    Encuentra al menos dos coincidencias de un camino de tres vértices en un triángulo. ¿Cuántas hay en total?
"""

# ╔═╡ 34397ce1-c3b9-5927-9ccd-2ba918e2c2f2
md"""
!!! rigor "Rigor: la cuenta correcta de las 12"
    Son 12, pero la explicación es más sencilla que la del libro: el vértice de en medio del camino puede caer en cualquiera de los 3 vértices del triángulo, y cada una de sus dos aristas en cualquiera de las **2** aristas que tocan ese vértice: ``3 \times 2 \times 2 = 12``. De ellas, 6 son inyectivas (las dos aristas van a aristas distintas) y 6 doblan el camino sobre una sola arista.

## 7.4 Borrar vértices y aristas

### Encontrar una coincidencia para borrar

**Borrar requiere cuidado.** Considera esta regla: buscar un vértice 1 suelto y una arista ``a`` entre 2 y 3; conservar 1 y 3. Se borran el vértice 2 y la arista ``a``. En la anfitriona de abajo, si el vértice 2 cae en un vértice que tiene **otras** aristas, borrarlo las dejaría colgando:
"""

# ╔═╡ eccd5b94-8ca4-50d3-a048-e22a3d7b61d9
md"""
Con la coincidencia mala, el 2 cae en el vértice 3 de la casa, que tiene **tres** aristas; al borrarlo junto con ``a`` quedarían **dos** colgando (las punteadas del dibujo). Con la buena, el 2 cae en la punta, cuya única arista es ``a``, y todo lo demás queda intacto.

Hay otra situación peligrosa: que la coincidencia mande a un mismo vértice de la anfitriona un vértice que se **borra** y otro que se **conserva**. ¿Qué hacemos con ese vértice: lo borramos o lo dejamos? Las dos respuestas son incorrectas.
"""

# ╔═╡ e0192187-1093-5131-ae83-ea5c3de9d0c1
md"""
!!! clave "Una buena coincidencia (para borrar)"
    - cumple la **condición de no colgantes**: nada que se conserve apunta a algo que se borra;
    - cumple la **condición de identificación**: no junta lo que se borra con otra cosa.

### Cómo se borra: el complemento del pushout

Tenemos la regla de borrado ``K \to L``, la anfitriona ``G`` y la coincidencia ``m \colon L \to G``. La gráfica que resulta de borrar, llamémosla ``D``, tiene todo lo de ``G`` que está fuera de la coincidencia y, de lo que está dentro, solo lo que viene de ``K``. Así, ``K`` cae dentro de ``D`` y ``D`` dentro de ``G``, y el cuadrado conmuta:
```math
\begin{array}{ccc}
K & \xrightarrow{\ l\ } & L \\[2pt]
\big\downarrow & & \big\downarrow{\scriptstyle m} \\[2pt]
D & \longrightarrow & G
\end{array}
```
¿Te recuerda algo? **La anfitriona es el pushout** de ``L \leftarrow K \rightarrow D``: si pegas lo que borraste (``L``) con lo que quedó (``D``) a lo largo de ``K``, recuperas ``G``.

!!! definicion "Definición 7.3 (Complemento del pushout)"
    Dados ``l \colon K \to L`` y ``m \colon L \to G``, un **complemento del pushout** es un objeto ``D`` con flechas ``k \colon K \to D`` y ``d \colon D \to G`` tales que ``G`` (con ``m`` y ``d``) es el pushout de ``L \xleftarrow{l} K \xrightarrow{k} D``.

*Complemento* quiere decir «lo que completa»: el complemento del pushout completa el cuadrado. El libro lo dice así: *un complemento del pushout es lo que completa al pushout.*

!!! ejemplo "Ejemplo 1"
    Buscar: cuatro vértices sueltos; traslape: los vértices 1 y 2. La anfitriona tiene seis vértices sueltos y la coincidencia es inyectiva. El complemento tiene todo lo que no está en la coincidencia más los vértices 1 y 2: **cuatro** vértices.
"""

# ╔═╡ a76ace55-7d79-5ae3-8aaf-5600617d08b7
md"""
!!! rompecabezas "Rompecabezas 5 (como en el libro)"
    Mismo patrón y misma anfitriona, pero ahora la coincidencia **junta**: los vértices 1 y 2 caen en el mismo vértice de la anfitriona, y los vértices 3 y 4 también.
"""

# ╔═╡ f58fd378-e4a4-57a1-a49c-49a0f3ced396
md"""
!!! rigor "Rigor: el rompecabezas 5 del libro viola la condición de identificación"
    El libro responde que el complemento tiene cinco vértices (la anfitriona menos el vértice donde cayeron 3 y 4). Pero los vértices 3 y 4 **se borran los dos**, y la coincidencia los junta. La condición de identificación del libro («no juntar lo que se borra con lo que se conserva») no prohíbe esto, pero la condición correcta (Teorema 7.4) sí, y con razón: si pegamos ``L`` con esa ``D`` de cinco vértices a lo largo de ``K``, **no** sale la anfitriona.
"""

# ╔═╡ d22fda23-5284-5c1b-ab98-88df410b7c17
md"""
Siete contra seis: en el pegado, los vértices 3 y 4 de ``L`` quedan **separados** (nada los identifica), mientras que en la anfitriona estaban juntos. No existe ningún complemento: el código del libro lo «encuentra» porque llama a `pushout_complement` sin verificar antes las condiciones de pegado.

Si solo se juntan los vértices que se **conservan** (1 y 2) y 3 y 4 caen en vértices distintos, todo está bien:
"""

# ╔═╡ f76a363e-19f2-5cea-ac5a-aaa22dfe5b3b
md"""
!!! rompecabezas "Rompecabezas 6"
    Buscar: el vértice 1 suelto y una arista ``a`` entre 2 y 3; traslape: 1 y 3. La anfitriona es un camino de seis vértices y la coincidencia manda 1 ↦ 5, 2 ↦ 1, 3 ↦ 2.
"""

# ╔═╡ 9d4d90ce-a7fb-5036-9998-362685d270d3
md"""
### Las preguntas del millón

!!! pausa "Preguntas del millón (del libro)"
    1. ¿Qué pasa si le damos al procedimiento una coincidencia que viola la condición de no colgantes?
    2. ¿Y una que viola la condición de identificación?

Si el complemento diera resultados malos, esas violaciones serían **casos especiales** que habría que atender fuera del procedimiento, con código extra. La buena noticia es que la **naturaleza universal** de los pushouts garantiza que el complemento existe **solo** para coincidencias adecuadas:

!!! teorema "Teorema 7.4 (Condiciones de pegado)"
    Sean ``l \colon K \to L`` un morfismo inyectivo y ``m \colon L \to G`` un morfismo de instancias. Llamemos **borrados** a los elementos de ``m(L \setminus l(K))`` y **conservados** a los demás elementos de ``G``. Existe un complemento del pushout **si y solo si** ``m`` cumple:
    1. **condición de identificación:** si ``m(x) = m(x')`` con ``x \neq x'``, entonces ``x`` y ``x'`` están ambos en ``l(K)``;
    2. **condición de no colgantes:** los conservados son cerrados bajo todas las flechas del esquema, es decir, si ``y`` se conserva, ``G(h)(y)`` también se conserva para toda flecha ``h``.

    En ese caso el complemento es único salvo isomorfismo: ``D`` son los conservados.

!!! demostracion "Demostración (idea y referencias)"
    Si ``D`` existe, cada elemento de ``G`` viene de ``D`` o de ``L``, y los que vienen de ambos son exactamente las imágenes de ``K``. (Esto usa que en ``\mathcal{C}\text{-}\mathsf{Set}`` un pushout a lo largo de un monomorfismo es también un *pullback*.) Un elemento conservado que apunte a uno borrado, o dos elementos de ``L`` identificados sin estar ambos en ``l(K)``, contradirían que el cuadrado es un pushout (el cálculo objeto por objeto de la Proposición 6.4 lo muestra). Recíprocamente, si se cumplen las dos condiciones, los conservados forman una subinstancia ``D`` y se verifica directamente que el cuadrado es un pushout. El caso de gráficas es clásico: Ehrig, Ehrig, Prange y Taentzer, *Fundamentals of Algebraic Graph Transformation* (Springer, 2006). La versión para cualquier ``\mathcal{C}\text{-}\mathsf{Set}``, la que implementa este cuaderno, está en Brown, Patterson, Hanks y Fairbanks, *Computational category-theoretic rewriting* (2022). La unicidad del complemento cuando ``l`` es mono vale en toda categoría **adhesiva** (Lack y Sobociński, 2005), y ``\mathcal{C}\text{-}\mathsf{Set}`` lo es.

!!! ejemplo "Ejemplos 2 y 3 del libro"
    Buscar una arista ``1 — 2`` conservando solo el vértice 1. En un camino ``1 — 2 — 3`` con el 2 de la regla en el vértice de en medio, el complemento **no existe** (colgante). En un vértice con un lazo, donde 1 y 2 caen en el mismo vértice, tampoco (identificación).
"""

# ╔═╡ c83f40a3-7c06-5ed2-afb7-073288bee72f
md"""
### Explora todas las coincidencias

La misma regla (borrar el vértice 2 de la arista ``1 — 2``) en un camino de cuatro vértices tiene seis coincidencias. Recórrelas: el procedimiento decide solo cuáles se pueden usar.
"""

# ╔═╡ fc9641d2-ea1c-50ca-a489-bad2ee521a80
md"""
Solo funcionan las dos coincidencias que mandan el vértice que se borra a una **punta** del camino.

!!! clave "El procedimiento es la barandilla"
    No hay una lista de casos raros que atender uno por uno: el Teorema 7.4 los reduce a **dos** condiciones, y cuando alguna falla es porque el complemento del pushout **no existe**. El código revisa justo esas dos condiciones y nada más. Hicimos el trabajo pesado al principio, pensando relacionalmente; la recompensa es que todo fluye sin intervenciones. Y como la regla de borrado es inyectiva, el complemento, cuando existe, es único.

## 7.5 Agregar vértices y aristas

Ya borramos; ahora agregamos lo que está en ``R`` fuera del traslape. Tenemos ``K \to D`` (del paso anterior) y ``K \to R``. ¿Te suena la forma? Sí: **¡pushouts!** Pegamos ``R`` al complemento a lo largo de ``K`` y el diagrama queda completo:
```math
\begin{array}{ccccc}
L & \xleftarrow{\ l\ } & K & \xrightarrow{\ r\ } & R \\[2pt]
{\scriptstyle m}\big\downarrow & & \big\downarrow & & \big\downarrow \\[2pt]
G & \longleftarrow & D & \longrightarrow & H
\end{array}
```

!!! definicion "Definición 7.5 (Reescritura de doble pushout)"
    Aplicar la regla ``L \xleftarrow{l} K \xrightarrow{r} R`` en la coincidencia ``m \colon L \to G`` es (1) calcular un complemento del pushout ``D`` de ``K \to L \to G`` y (2) calcular el pushout ``H`` de ``D \leftarrow K \rightarrow R``. Como hay dos pushouts, se llama **reescritura de doble pushout** (*double pushout rewriting*, DPO).

El código de las definiciones 7.1 a 7.5 y del Teorema 7.4 cabe en una celda:
"""

# ╔═╡ f84039b3-a818-5ac2-8337-4f0643f734a6
md"""
!!! ejemplo "Ejemplo 1 (continuación)"
    La regla de adición del ejemplo 1 tiene una arista entre 1 y 2. Como esa arista no está en el traslape, se agrega al complemento. Este es el diagrama completo de la reescritura:
"""

# ╔═╡ 998c0dd9-fe8f-58c7-a43c-f84ee92caf45
md"""
!!! rompecabezas "Rompecabezas 7 (continuación del 5)"
    Con la versión correcta del rompecabezas 5 (1 y 2 juntos, 3 y 4 separados), agrega una arista entre 1 y 2. Como 1 y 2 cayeron en el mismo vértice, la arista nueva aparece como un **lazo**.

!!! rompecabezas "Rompecabezas 8 (continuación del 6)"
    En el rompecabezas 6 agrega una arista entre los vértices 1 y 3 del traslape (que cayeron en 5 y 2).
"""

# ╔═╡ 3bd21b02-1eeb-51cd-b467-3c293272ec46
md"""
En el rompecabezas 8, el camino ``1 — 2 — \cdots — 6`` pierde su punta 1 y gana la arista ``5 — 2``: queda un ciclo ``2 — 3 — 4 — 5`` con la punta 6 colgando de 5.

!!! clave "La máquina de buscar y reemplazar"
    Un patrón encontrado en una gráfica se transforma en otro calculando un **complemento del pushout** (borrar) y después un **pushout** (agregar). ¡Una belleza!

## 7.6 Algunos usos de buscar y reemplazar en gráficas

### Química

En química, las **reacciones clic** rinden mucho, piden poco y producen subproductos inofensivos. Una de las más útiles es la **reacción de Diels–Alder** (Nobel de Química de 1950 para Otto Diels y Kurt Alder): un dieno (cuatro carbonos con dos dobles enlaces alternados) y un dienófilo (un doble enlace) forman un anillo de seis carbonos. Si los átomos son vértices y los enlaces aristas (un doble enlace son **dos** aristas paralelas), la reacción es una regla DPO: se conservan los seis carbonos y los enlaces sencillos; de cada uno de los tres dobles enlaces se borra una arista (se rompen los tres enlaces π), y se agregan los dos enlaces sencillos que cierran el anillo y una segunda arista entre los carbonos 2 y 3, que se vuelven doble enlace. Aplicada al isopreno (un dieno con un grupo metilo en el carbono 2, el vértice 7) y al eteno:
"""

# ╔═╡ 07ad9969-f61f-5bf8-932b-8d331c3e9db7
md"""
El resultado es el **1-metilciclohexeno**: un anillo de seis carbonos con un doble enlace entre 2 y 3, y el metilo, que estaba fuera de la coincidencia, intacto sobre un carbono del doble enlace.

### Diseño de videojuegos

Bob diseña niveles de un juego de calabozos. Su editor guarda el plano como una gráfica dirigida: los cuartos son vértices y hay una flecha cuando el jugador puede pasar de un cuarto a otro. Bob tiene el cuarto 1 con acceso directo al cuarto 2, y se le ocurre: *¿y si pongo un pasillo entre los dos?* Es una regla que **subdivide** una flecha:
"""

# ╔═╡ 746ce55c-e43b-545e-889b-5bc332814b1a
md"""
Si Bob aplica la regla a **todas** las flechas, ronda tras ronda, cada ronda duplica las flechas y el calabozo crece sin que jamás aparezca una flecha colgante.
"""

# ╔═╡ 9bf32df4-b935-5c64-9b12-c928e4e4784c
md"""
## 7.7 Buscar y reemplazar en AlgebraicJulia

En AlgebraicJulia una regla es un *span* ``L \leftarrow K \rightarrow R`` y `rewrite_match` aplica el doble pushout. Nuestro `reescribir` sigue los mismos pasos (condiciones de pegado, complemento, pushout); despliega el recuadro para ver la versión del libro.
"""

# ╔═╡ a3b3b246-9a98-5789-9594-f2edfb7dca81
md"""
## 7.8 Pensar relacionalmente es difícil, pero vale la pena

**El pensamiento relacional cambia el vocabulario.** «Buscar y reemplazar» es una idea burda: no sabe del contexto. Un procesador de texto te deja cambiar «verdad» por «mentira» en todo un documento. Las matemáticas que usamos dicen que no se trata de *reemplazar* sino de **integrar** con cuidado un patrón nuevo en el lugar de uno viejo.

!!! clave "Lema del libro"
    Reemplaza «reemplazar» por «integrar».

**El orden de los procesos.** Primero borramos y después agregamos. En un mundo libre podríamos agregar primero y borrar después, pero tendríamos que cuidar accidentes como borrar lo que acabamos de agregar. Borrar primero es más limpio, y el doble pushout lo hace **solo**: la matemática «sabe» que primero va el complemento y después el pushout.

!!! clave "Lema del libro"
    Piensa relacionalmente para acertar a la primera.

## 7.9 Resumen

!!! resumen "Resumen del capítulo 7"
    Para modificar una gráfica calculamos primero un **complemento del pushout** (borrar) y después un **pushout** (agregar): la reescritura de doble pushout (Definición 7.5). Los casos especiales que aparecerían al borrar se resuelven solos gracias a la naturaleza universal de los pushouts: el complemento existe exactamente cuando se cumplen las condiciones de pegado (Teorema 7.4). Los ejemplos y rompecabezas del libro se inspiran en materiales de Georg Fischer y Hannah Gschwentner, y de Mark Gritter.
"""

# ╔═╡ f92cc18c-4050-53a2-a3bf-b5e0c653d880
md"""
## 8.1 Introducción

Con los **esquemas** empaquetamos los datos de una gráfica; con la **reescritura de doble pushout** los editamos. ¿Podemos modelar cosas que no son gráficas, como las piezas de un coche o los objetos de una cocina? Con gráficas haríamos mucha contabilidad mental: una arista entre un refresco de cola y el refrigerador significaría «está dentro de», pero una arista entre el refresco y unas pastillas de menta significaría «nunca los juntes» (si echas mentas al refresco, explota). Cada arista significaría otra cosa. Por suerte, todo lo que aprendimos funciona para **cualquier** esquema.

## 8.2 La configuración de un cubo

Extendamos el esquema de gráficas con un concepto nuevo: **caras**. Una cara de un cubo tiene cuatro aristas: la de arriba, la de la derecha, la de abajo y la de la izquierda.
"""

# ╔═╡ 7c30704b-34c8-5b21-abd5-a4dec678a5e2
md"""
El esquema `CUBO` *extiende* al de gráficas: si olvidas las caras, te queda una gráfica (sus aristas y vértices). Una caja cerrada para un pastel de cumpleaños tiene seis caras ``f_1, \dots, f_6`` (la tapa ``f_1``, cuatro paredes ``f_2, \dots, f_5`` y el fondo ``f_6``), doce aristas y ocho vértices. El libro la describe con ecuaciones, como ``\operatorname{arriba}(f_1) = \operatorname{arriba}(f_5)`` (la arista de arriba de la tapa es la de arriba de la pared 5) o ``\operatorname{tgt}(\operatorname{arriba}(f_1)) = \operatorname{src}(\operatorname{derecha}(f_1))``. Resolviendo esas 28 ecuaciones con unión-búsqueda (pegando, ¡otra vez!) se obtienen estos datos, y Julia comprueba que cumplen **todas** las ecuaciones del libro:
"""

# ╔═╡ d60f2264-637f-5fb6-9a4c-521628d87c25
md"""
!!! observacion "Observación 8.1 (Característica de Euler)"
    Para una superficie hecha de caras, aristas y vértices, el número ``\chi = V - A + C`` (vértices menos aristas más caras) es la **característica de Euler**. Mientras cada cara sea un disco, no depende de cómo se divida la superficie, sino solo de su forma: para la superficie de un cubo (una esfera deformada) vale ``8 - 12 + 6 = 2``. Es un ejemplo de algo que se calcula con **solo contar** los datos de una instancia.
"""

# ╔═╡ 86c57d8e-bcad-5854-ace1-5693c8274c7a
"La característica de Euler V − A + C de una instancia de `CUBO`."
χ(X) = X.tam[:Vertice] - X.tam[:Arista] + X.tam[:Cara];

# ╔═╡ b07627fb-fbd1-5fdd-b7de-20945233e340
md"""
### Abrir la caja

Entregamos el pastel y hay que abrir la caja. Lo modelamos con una regla de doble pushout que **busca** la tapa (con sus cuatro paredes, para reconocerla), **borra** la cara de la tapa y **agrega** una tapa nueva unida al resto por **una sola** arista, la bisagra, con tres aristas y dos vértices nuevos para sus bordes libres.
"""

# ╔═╡ e3e45db4-9e65-564b-9ca4-327626d6f0a4
md"""
La búsqueda encontró **exactamente una** coincidencia: la regla reconoce la tapa por la orientación de sus aristas (cuál es la de arriba, cuál la de la derecha…). Por eso, dice el libro, *la caja nunca se abre por abajo*: el fondo ``f_6`` no tiene paredes cuyas aristas de arriba sean las suyas. ¿Y la característica de Euler?
"""

# ╔═╡ f89b585d-b51d-519b-b759-9f4c72325d1c
md"""
De ``2`` a ``1``: la caja abierta, con su tapa colgando de la bisagra, es (topológicamente) un **disco**, y la característica de Euler de un disco es ``1``. La regla cambió la forma de la superficie, y un simple conteo de los datos lo detecta: pura topología, calculada con Julia.
"""

# ╔═╡ 1c9318f7-640b-5fb4-83f5-7fab27dae033
md"""
!!! ejercicio "Ejercicio 8.1"
    Ahora no abras la tapa: **arráncala** (borra su cara y no agregues nada). ¿Cuánto vale ``\chi``? ¿Y si además arrancas el fondo?
"""

# ╔═╡ a7b10c23-82b7-5a16-bd79-22017dcfca97
md"""
## 8.3 Trabajar en una cocina

Las mismas herramientas sirven para describir **dónde están las cosas** en una cocina. El esquema del libro tiene **entidades**, **comidas** y **utensilios**; cada comida y cada utensilio *es* una entidad y *está sobre* una entidad; una rebanada de pan y un queso *son* comidas, un plato *es* un utensilio y el mostrador *es* una entidad.
"""

# ╔═╡ 759dd431-70fd-54fb-82f1-1210bd1c56cd
md"""
!!! margen "Detalle"
    Escribimos `vacios` para no repetir las partes vacías en las reglas que solo hablan de comida.

### Poner queso sobre el pan

La regla del libro busca un queso y una rebanada (cada uno con su comida y sus entidades) y, en el reemplazo, **identifica** la comida del queso con la de la rebanada: se vuelven una sola cosa, un sándwich. Aquí el morfismo ``r \colon K \to R`` **no es inyectivo**: junta elementos.
"""

# ╔═╡ 10a9af67-55ed-5eec-8c75-d11033c41ba0
md"""
Elegir «fundir» el queso con el pan es una decisión de modelado: también podríamos haber agregado una relación «está sobre». Eso muestra la flexibilidad de las reglas.

### Poner la rebanada en el plato

El libro propone una regla parecida: identificar la entidad sobre la que está la rebanada con la entidad del plato. Veamos qué pasa en nuestra cocina, donde la rebanada 2 está sobre el mostrador:
"""

# ╔═╡ 94a091d5-d3e3-5d8f-b89d-ca539b562d36
md"""
!!! rigor "Rigor: identificar no es mover"
    ¡El mostrador y el plato se volvieron **la misma entidad**! En una instancia, «estar sobre» es una **función**: cada comida está sobre exactamente una entidad. Una regla que solo *identifica* elementos no puede cambiar el valor de una función; lo que hace es **juntar** el valor viejo (el mostrador) con el nuevo (el plato). Para *mover* la rebanada hay que **borrarla y volver a crearla** sobre el plato: la regla correcta borra la rebanada y su comida, y agrega una rebanada nueva cuya comida está sobre la entidad del plato.
"""

# ╔═╡ 603e578f-c3ea-557d-8540-5540d9c402fe
md"""
Ahora sí: el mostrador sigue siendo el mostrador, el plato sigue siendo el plato y una rebanada está sobre el plato.

!!! pausa "Pausa para pensar (del libro)"
    ¿Cómo se ve el cuadrado de doble pushout de esta regla? Dibuja ``L``, ``K`` y ``R``, y debajo la cocina antes, el complemento y la cocina después.

Las reglas actualizan lo que sabemos del mundo **explícitamente** (lo que la regla dice) e **implícitamente** (todo lo demás se acomoda solo). En robótica y planeación con inteligencia artificial, llevar la cuenta de los efectos explícitos e implícitos de una acción se llama el **problema del marco** (*frame problem*); la reescritura de doble pushout da una respuesta elegante a una parte del problema: todo lo que la coincidencia no toca se conserva **automáticamente**, sin escribir una sola regla para ello.

## 8.4 Resumen

!!! resumen "Resumen del capítulo 8"
    Los esquemas y la reescritura de doble pushout modelan transformaciones en contextos muy distintos: la configuración de una caja (donde la característica de Euler detectó el cambio de forma) y el arreglo de una cocina (donde aprendimos que identificar no es mover). El libro termina recomendando *The Joy of Abstraction* de Eugenia Cheng, y los foros *Category Theory Zulip* y *localcharts*.
"""

# ╔═╡ 5c9f3f76-5ed4-5fea-9336-8f9cd6716c10
md"""
## 9.1 Dos estilos de composición

La tesis estudia sistemas dinámicos **abiertos**: sistemas que pueden interactuar con otros. Kiki y Bouba (capítulo 2) eran de este tipo: el ánimo de cada uno entraba al sistema del otro. La tesis distingue dos estilos:

| | **Dirigido** (máquinas) | **No dirigido** (comparten recursos) |
|:--|:--|:--|
| comunicación | del emisor al receptor, en un solo sentido | todos afectan y son afectados por un recurso común |
| ejemplo | Kiki le transmite su ánimo a Bouba | hablar: todos mueven el mismo aire |
| sintaxis | diagramas de cableado **dirigidos** | diagramas de cableado **no dirigidos** |

Aquí nos concentramos en el estilo no dirigido, porque su matemática es justo la del capítulo 6: **pegar**. La idea de modelado: en lugar de escribir de golpe las ecuaciones de un ecosistema, escribimos **piezas pequeñas** (los conejos crecen, los zorros cazan conejos, los zorros mueren) y un **diagrama** que dice qué variables comparten. El sistema completo se obtiene **componiendo**. Si cambias una pieza, cambias una pieza; el resto queda igual.

## 9.2 Sistemas abiertos y diagramas

!!! definicion "Definición 9.1 (Sistema abierto que comparte recursos)"
    Un **sistema abierto** con puertos ``M`` (un conjunto finito) es una terna ``(S, v, p)`` donde ``S`` es un conjunto finito de **variables de estado** (el espacio de estados es ``\mathbb{R}^S``), ``v \colon \mathbb{R}^S \to \mathbb{R}^S`` es un **campo vectorial** (la dinámica ``\dot x = v(x)``) y ``p \colon M \to S`` dice qué variable **expone** cada puerto.

!!! definicion "Definición 9.2 (Diagrama de cableado no dirigido; tesis, Def. 3.2.1)"
    Un diagrama con cajas de tipos ``M_1, \dots, M_n`` y tipo exterior ``N`` es un **cospan** de conjuntos finitos
    ```math
    M_1 + \cdots + M_n \xrightarrow{\ q\ } J \xleftarrow{\ r\ } N,
    ```
    donde ``+`` es la unión disjunta y ``J`` es el conjunto de **uniones**: ``q`` conecta cada puerto de cada caja a una unión y ``r`` conecta los puertos exteriores. Estos diagramas forman el **operad** ``\mathsf{UWD}`` (el operad subyacente a la categoría monoidal simétrica ``(\mathsf{Cospan}(\mathsf{FinSet}), +, 0)``). Los propios diagramas son instancias de un esquema, ``\mathrm{Th}(\mathsf{UWD})``, con objetos *cajas*, *puertos*, *uniones* y *puertos exteriores*: ¡otra vez el capítulo 4!

!!! margen "Palabras"
    *Cospan* y *operad* se usan en inglés también en los textos en español.

!!! definicion "Definición 9.3 (Composición: el álgebra Dynam)"
    Sean ``(S_i, v_i, p_i)`` sistemas, ``S = \sum_i S_i`` (unión disjunta), ``v = \sum_i v_i`` (cada uno en sus coordenadas) y ``p = \sum_i p_i \colon \sum_i M_i \to S``. El sistema compuesto según el diagrama ``M \xrightarrow{q} J \xleftarrow{r} N`` es
    ```math
    \big(\,S +_M J,\ \ \tilde q_* \circ v \circ \tilde q^{\,*},\ \ \tilde p \circ r\,\big),
    ```
    donde ``S +_M J`` es el **pushout** de ``S \xleftarrow{p} M \xrightarrow{q} J`` con flechas ``\tilde q \colon S \to S +_M J`` y ``\tilde p \colon J \to S +_M J``; ``\tilde q^{\,*}`` **jala** (``(\tilde q^{\,*}x)(s) = x(\tilde q(s))``) y ``\tilde q_*`` **empuja sumando** (``(\tilde q_* y)(t) = \sum_{\tilde q(s) = t} y(s)``).

En palabras: los estados que se conectan a la misma unión **se vuelven uno solo** (eso es el pushout) y la velocidad de cambio de ese estado es **la suma** de lo que cada pieza le aporta. ¡Es la regla de toda la física de reacciones: los efectos se suman! El código es otra vez una unión-búsqueda:
"""

# ╔═╡ a219e98a-2b57-5ebc-835d-af252ba0b70b
md"""
### Cambiar una sola pieza

!!! pausa "Pausa para pensar"
    ¿Qué le pasa al centro del ciclo si los zorros mueren más rápido, es decir, si aumenta ``\delta``? Piénsalo antes de mover el deslizador.

Esta es la promesa del enfoque composicional: para averiguarlo **no** hay que reescribir las ecuaciones. Cambiamos una de las tres piezas, *mueren zorros*, y volvemos a componer con el mismo diagrama.
"""

# ╔═╡ a7d8fbb1-13c0-517e-96d3-ba7bb7bac92f
md"""
El centro ``(\delta/\gamma,\ \alpha/\beta)`` se mueve **a la derecha**: si los zorros mueren más rápido, lo que aumenta en promedio… son los **conejos**; la población promedio de zorros no cambia. Volterra encontró este efecto, tan poco intuitivo, al estudiar la pesca en el mar Adriático.

## 9.4 Composición jerárquica: la funtorialidad, comprobada

La gran promesa del enfoque composicional (tesis, Ejemplo 14, en versión simplificada: la tesis usa seis especies —conejos, zorros, halcones, peces chicos, peces grandes y tiburones— y aquí usamos cuatro; las tasas numéricas son nuestras): un ecosistema se puede armar **por partes**. Primero un subsistema de **tierra** (conejos, zorros, halcones) y uno de **río** (peces, halcones); luego se pegan por los halcones, que viven en ambos. ¿Da lo mismo que armarlo todo de golpe con las siete piezas? La tesis dice que sí: es la **funtorialidad** del álgebra ``\mathsf{Dynam}``, que respeta la sustitución de diagramas dentro de diagramas (la composición del operad). Ojo: el sistema total solo está definido salvo isomorfismo (como todo pushout), así que comparamos los campos **especie por especie**. Comprobémoslo.
"""

# ╔═╡ 6408e4a5-a780-55a1-898d-15b622798a3c
md"""
## 9.5 El método de Euler es una transformación natural

Las computadoras no resuelven ecuaciones continuas: dan pasos. El método de Euler (capítulo 2) convierte un campo ``v`` en un sistema **discreto** ``x \mapsto x + h\,v(x)``. ¿Qué pasa si discretizamos **antes** de componer? En la versión discreta, la composición es ``u \mapsto 1 + \tilde q_* \circ (u - 1) \circ \tilde q^{\,*}`` (tesis, Teorema 3.2.4). La tesis demuestra que el orden no importa:

!!! teorema "Proposición 9.4 (tesis, Prop. 3.3.2: Euler conmuta con la composición)"
    Para todo paso ``h > 0``, ``\mathrm{Euler}_h`` es una transformación natural del álgebra continua a la discreta: discretizar y luego componer da lo mismo que componer y luego discretizar.

!!! demostracion "Demostración (el cálculo clave)"
    Basta ver que el cuadrado de naturalidad conmuta para cada ``f \colon S \to S'``. Como ``\mathrm{Euler}_h(v) = 1 + h v``,
    ```math
    1 + f_* \circ (\mathrm{Euler}_h(v) - 1) \circ f^* = 1 + f_* \circ (h v) \circ f^* = 1 + h\,(f_* \circ v \circ f^*) = \mathrm{Euler}_h(f_* \circ v \circ f^*),
    ```
    usando que ``f_*`` es **lineal** (empujar es sumar). Falta ver que ``\mathrm{Euler}_h`` respeta la suma de sistemas independientes (la estructura monoidal), lo cual es inmediato porque actúa coordenada por coordenada. Lo demás se sigue de la maquinaria de *cospans decorados* (Fong, 2015).

Comprobación numérica sobre el ecosistema completo:
"""

# ╔═╡ f2aeb010-4491-53ee-9dfa-d095440fc3da
md"""
## 9.6 Una epidemia armada con una red de Petri

En el capítulo 4 dibujamos la red de Petri del modelo SIR, pero ahí nadie se enferma. Ya tenemos todo para echarla a andar, porque la red misma dice cómo armar el diagrama:

- cada **transición** (infección, recuperación) es una **caja**;
- cada **lugar** (``S``, ``I``, ``R``) es una **unión**: lo comparten todas las transiciones que lo tocan.

Falta decir qué sistema vive dentro de cada caja. En química y en epidemiología se usa la **ley de acción de masas**: una transición ocurre con una rapidez proporcional al producto de todo lo que consume.

!!! definicion "Definición 9.5 (La dinámica de una transición)"
    Una transición con tasa ``k > 0`` consume ``e_s`` unidades de cada lugar ``s`` y produce ``p_s``. Su sistema abierto tiene como estados los lugares que toca, todos expuestos, y como campo
    ```math
    \dot x_s = (p_s - e_s)\; k \prod_{j} x_j^{\,e_j}.
    ```

!!! margen "En la literatura"
    Baez y Pollard (2017) demuestran que este paso, de la red a las ecuaciones, es un **funtor**. Libkind y colaboradores (2022) usan esta idea para armar modelos de epidemias.
"""

# ╔═╡ 9707f589-475a-5f74-878e-eccf2b171fef
md"""
Midamos el tiempo en «lo que dura enferma una persona»; así, la tasa de recuperación es ``\gamma = 1``. La tasa de infección es entonces el famoso ``R_0``: a cuántas personas contagia cada enfermo cuando todas las demás son susceptibles. Empezamos con el 1 % de la población infectada.
"""

# ╔═╡ 95471a6e-7517-501b-9c57-f63e4d89eb58
md"""
!!! ejercicio "Ejercicio 9.1"
    Con ``R_0 = 2.5``, ¿qué porcentaje de la población sigue siendo susceptible en el momento en que hay **más** infectados? No hace falta medir la gráfica: sale de la ecuación de ``\dot I``.
"""

# ╔═╡ 38b3b7a0-bd97-5535-ad12-fd72607363ac
md"""
### Pegar dos redes

¿Y si la inmunidad se olvida con el tiempo? Hace falta una transición más, *olvido*, que regrese a los recuperados con los susceptibles. La dibujamos aparte, como una red diminuta, y la **pegamos** a la red SIR por los lugares que comparten, ``S`` y ``R``. Es el pushout del capítulo 6, y la función `pegar` sirve tal cual: nunca supo que trabajaba con gráficas.
"""

# ╔═╡ 98e95be8-694c-5fc7-bd0d-5a4c5b679b41
md"""
Cambiar el modelo fue agregar **una** pieza: nadie volvió a escribir las ecuaciones de la infección ni las de la recuperación. Y el orden no importa: pegar las redes y después darles vida es lo mismo que darles vida por separado y después componerlas. Es la funtorialidad de la sección 9.4, ahora desde el dibujo.
"""

# ╔═╡ cdfc29ae-0035-5951-bbc9-d25c23f113b7
md"""
Las mismas ideas de las gráficas (instancias, morfismos, **pushouts**, funtores, transformaciones naturales) organizan algo tan serio como el modelado científico: la **sintaxis** (el diagrama) y la **semántica** (las ecuaciones) se separan, se pueden cambiar por separado, y las leyes de la teoría garantizan que armar por partes, en cualquier orden, da el mismo resultado.

!!! tesis "Y más allá"
    La segunda parte de la tesis va en la dirección contraria: muestra cómo los sistemas **continuos computan**. Con **retículas de atractores** y **esqueletos computacionales** lee, en una red neuronal recurrente entrenada, el autómata discreto que implementa. Su capítulo 2 empieza justo con conjuntos parcialmente ordenados y retículas (sección 2.1.1), como el orden de divisibilidad del capítulo 5.
"""

# ╔═╡ 1d133a2d-5eaa-548d-be5a-0439d6fef8ca
md"""
## 9.7 Resumen

!!! resumen "Resumen del capítulo 9"
    Un **sistema abierto** expone algunos estados por sus puertos; un **diagrama** (un cospan) dice qué puertos comparten recurso (Definiciones 9.1 y 9.2). Componer es calcular el **pushout** de los estados y **sumar** los campos empujados (Definición 9.3). Armar por partes o de golpe da lo mismo, y el método de Euler conmuta con la composición (Proposición 9.4): leyes que Julia comprobó en estados al azar. Con la misma receta, una red de Petri se volvió una epidemia, y un pushout le agregó el olvido.
"""

# ╔═╡ 4cb9060e-6d52-590e-af5c-66abf3f0885c
md"""
### ¿Y ahora qué?

- **Cámbiale algo.** En Pluto, edita cualquier gráfica y mira qué se vuelve a calcular.
- **Usa las herramientas profesionales.** Catlab.jl, AlgebraicRewriting.jl y AlgebraicDynamics.jl hacen lo mismo que este cuaderno, pero rápido y con datos grandes.
- **Sigue leyendo.** Para las ideas, *Conceptual Mathematics*; para las aplicaciones, *Seven Sketches in Compositionality*; para las demostraciones, *Category Theory in Context*. Están en el apéndice B.
"""

# ╔═╡ 48a901d1-6514-5d6f-bd50-478b91b3a895
md"""

| Término | Significado | Otros nombres (español · inglés) |
|:--------|:------------|:---------------------------------|
| **Gráfica dirigida** | Conjuntos ``A``, ``V`` y funciones ``\mathrm{src}, \mathrm{tgt} : A \to V`` (permite lazos y flechas paralelas) | multidigráfica con lazos, carcaj; *grafo* en España · *graph*, *quiver* |
| **Vértice · flecha · lazo** | Punto · elemento de ``A`` · flecha con el mismo origen y destino | nodo · arco, arista dirigida · bucle · *vertex · edge, arrow · loop* |
| **Origen · destino** | ``\mathrm{src}(a)`` · ``\mathrm{tgt}(a)`` | fuente · meta · *source · target* |
| **Flecha colgante** | Una flecha sin origen o sin destino; la definición con funciones la hace imposible | *dangling edge* |
| **Esquema (plano)** | Objetos, flechas generadoras y ecuaciones entre caminos | categoría finitamente presentada · *schema* |
| **Instancia** | Conjuntos y funciones que llenan un esquema cumpliendo sus ecuaciones; un funtor ``\mathcal{C} \to \mathsf{Set}`` | 𝒞-conjunto, copregavilla · *C-set, copresheaf* |
| **Morfismo** | Funciones por objeto que hacen conmutar los cuadrados de naturalidad; una transformación natural | homomorfismo (de gráficas) · *homomorphism* |
| **Isomorfismo** | Morfismo con inverso; misma forma, otros nombres | *isomorphism* |
| **Matriz de adyacencia** | La tabla ``M_{ij}`` de cuántas flechas van de ``i`` a ``j``; sus potencias cuentan caminos | *adjacency matrix* |
| **Categoría** | Objetos y flechas con composición asociativa e identidades | *category* |
| **Funtor** | Asignación entre categorías que respeta composición e identidades | *functor* |
| **Transformación natural** | Una flecha por objeto que hace conmutar los cuadrados de naturalidad | *natural transformation* |
| **Lema de Yoneda** | Un objeto queda determinado, salvo isomorfismo, por las flechas que le llegan | *Yoneda lemma* |
| **Diagrama conmutativo** | Todos los caminos con el mismo inicio y fin dan la misma flecha | cuadrado que cierra · *commutative diagram* |
| **Span / cospan** | ``X \leftarrow K \rightarrow Y`` / ``X \rightarrow J \leftarrow Y`` | (se usan en inglés) |
| **Pushout** | El pegado de un span, definido por su propiedad universal | suma amalgamada, cuadrado cocartesiano, coproducto fibrado |
| **Pullback** | El dual del pushout (no lo usamos, pero lo encontrarás) | producto fibrado, cuadrado cartesiano |
| **Propiedad universal** | Existe una única flecha hacia cualquier otro candidato | *universal property* |
| **Unión disjunta** ``+``, ``\sqcup`` | Juntar dos conjuntos sin identificar nada | suma, coproducto (en conjuntos) · *disjoint union* |
| **Regla DPO** | ``L \leftarrow K \rightarrow R``: qué buscar, qué conservar, qué pegar | regla de doble pushout · *DPO rewrite rule* |
| **Coincidencia** | Un morfismo ``m : L \to G`` que encuentra ``L`` dentro de ``G`` | *match* |
| **Condiciones de pegado** | De identificación y de no colgantes; garantizan el complemento del pushout | *gluing conditions* |
| **Característica de Euler** | ``\chi = V - A + C``: vértices menos aristas más caras | *Euler characteristic* |
| **Sistema abierto** | ``(S, v, p)``: variables de estado, campo vectorial y puertos | sistema que comparte recursos · *resource sharer* |
| **Diagrama de cableado** | Cajas con puertos conectados por cables (dirigido o no dirigido) | *wiring diagram* (DWD, UWD) |
| **Red de Petri** | Lugares, transiciones y arcos de entrada y de salida | *Petri net* |
| **Acción de masas** | Una transición ocurre con rapidez proporcional al producto de lo que consume | *mass action* |
| **Operad** | Una estructura para componer muchas cosas a la vez, como los diagramas de cableado | (se usa en inglés) |
| **Conjunto parcialmente ordenado** | Conjunto con un orden reflexivo, antisimétrico y transitivo | orden parcial · *poset* |
| **Retícula** | Orden parcial donde todo par tiene ínfimo y supremo | retículo · *lattice* |

!!! info "Fuentes de la terminología en español"
    Las equivalencias de la tabla salen de tesis, notas y programas de estudio, casi todos mexicanos:
    - **gráfica** con dos funciones: R. Hernández Barajas, *Teoría de categorías*, tesis de licenciatura, Facultad de Ciencias, UNAM ("una gráfica consiste de dos clases y dos funciones"). [PDF](https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000199181/3/0199181.pdf)
    - **gráfica**, **digráfica**, **flecha**, **lazo**: R. A. Torres Cruz (2011), *Primeros resultados sobre las digráficas localmente multipartitas semicompletas*, Facultad de Ciencias, UNAM, dir. H. Galeana Sánchez. [PDF](https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000670335/3/0670335_A1.pdf) · I. A. Goldfeder (2018), *A través de las gráficas*, notas de curso. [PDF](https://www.matem.unam.mx/~ilan/atraves/clase005ec.pdf) · Programa de *Teoría de Gráficas*, FES Acatlán, UNAM. [PDF](https://mac.acatlan.unam.mx/media/temarios/1644/1310.pdf)
    - **carcaj** (*quiver*): J. A. Jiménez González (2015), *Geometría en los inescindibles de un álgebra hereditaria*, Posgrado Conjunto UNAM–UMSNH. [PDF](https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000725838/3/0725838.pdf)
    - **cuadrado cocartesiano**, **cuadrado cartesiano**, **funtor**, **transformación natural**: V. A. Samayoa Donado (2013), *Homotopía, homología y bordismo*, Facultad de Ciencias, UNAM, dir. C. Prieto de Castro. [PDF](https://ru.dgb.unam.mx/server/api/core/bitstreams/da81e085-044c-4a16-a8b6-125e5df1444f/content)
    - **producto fibrado**: A. Cruz Cigarroa (2011), *La 2-categoría monoidal cerrada de categorías extensivas*, Facultad de Ciencias, UNAM, dir. F. Marmolejo Rivas. [PDF](https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000679736/3/0679736_A1.pdf)
    - **pregavilla**: J. R. Rosas Mendoza (2023), *Una visión de la categoría de gavillas como "modelo" de la teoría de conjuntos*, Facultad de Ciencias, UNAM. [PDF](https://ru.dgb.unam.mx/jspui/bitstream/20.500.14330/TES01000841265/3/0841265.pdf)
    - **suma amalgamada** y *pushout*: Ó. Andrade Hernández (2014), *Estructura homotópica de Quillen en la categoría de conjuntos simpliciales*, FCFM, BUAP. [PDF](https://www.fcfm.buap.mx/assets/docs/docencia/tesis/ma/OscarAndradeHernandez.pdf)
    - **coproducto fibrado**: J. L. León Medina (2015), *Un estudio algebraico de la teoría de conjuntos*, FCFM, BUAP. [PDF](https://www.fcfm.buap.mx/assets/docs/docencia/tesis/matematicas/JoseLuisLeonMedina.pdf)
    - **operad** en español: M. O. Ronco, *Introducción a la teoría de operads*, FaMAF, Universidad Nacional de Córdoba (Argentina). [PDF](https://www.famaf.unc.edu.ar/documents/883/BMat45-5.pdf)
"""

# ╔═╡ 67cc7686-6086-50aa-be90-b65950b31e5f
md"""

**Las dos fuentes de este cuaderno**
- Aguinaldo, A., Dancstep, P., Fong, B. y Srinivasan, P. V. *Relational Thinking: from abstractions to applications*. Topos Institute. [toposinstitute.github.io/RelationalThinking-Book](https://toposinstitute.github.io/RelationalThinking-Book/) · código: [RelationalThinking-code](https://github.com/ToposInstitute/RelationalThinking-code)
- Libkind, S. S. (2023). *Composition and Computation in Dynamical Systems*. Tesis doctoral, Stanford University. [purl.stanford.edu/pg155jp4457](https://purl.stanford.edu/pg155jp4457)

**Para profundizar**
- Lawvere, F. W. y Schanuel, S. H. (2009). *Conceptual Mathematics: A First Introduction to Categories* (2.ª ed.). Cambridge University Press.
- Fong, B. y Spivak, D. I. (2019). *An Invitation to Applied Category Theory: Seven Sketches in Compositionality*. Cambridge University Press.
- Spivak, D. I. (2012). Functorial data migration. *Information and Computation*, 217, 31–51.
- Baez, J. C. y Pollard, B. S. (2017). A compositional framework for reaction networks. *Reviews in Mathematical Physics*, 29(9).
- Ehrig, H., Ehrig, K., Prange, U. y Taentzer, G. (2006). *Fundamentals of Algebraic Graph Transformation*. Springer.
- Brown, K., Patterson, E., Hanks, T. y Fairbanks, J. (2022). Computational category-theoretic rewriting. *ICGT 2022*.
- Eilenberg, S. y Mac Lane, S. (1945). General theory of natural equivalences. *Transactions of the AMS*, 58(2), 231–294.
- Rupel, D. y Spivak, D. I. (2013). The operad of temporal wiring diagrams. arXiv:1307.6894.
- Fong, B. (2015). Decorated cospans. *Theory and Applications of Categories*, 30(33), 1096–1120.
- Lack, S. y Sobociński, P. (2005). Adhesive and quasiadhesive categories. *RAIRO – Theoretical Informatics and Applications*, 39(3), 511–545.
- Cheng, E. (2022). *The Joy of Abstraction*. Cambridge University Press.
- Riehl, E. (2016). *Category Theory in Context*. Dover.

**Los modelos del capítulo 9**
- Volterra, V. (1926). Fluctuations in the abundance of a species considered mathematically. *Nature*, 118, 558–560. [doi:10.1038/118558a0](https://doi.org/10.1038/118558a0)
- Kermack, W. O. y McKendrick, A. G. (1927). A contribution to the mathematical theory of epidemics. *Proceedings of the Royal Society of London A*, 115(772), 700–721.
- Libkind, S., Baas, A., Halter, M., Patterson, E. y Fairbanks, J. P. (2022). An algebraic framework for structured epidemic modelling. *Philosophical Transactions of the Royal Society A*, 380(2233), 20210309. [arXiv:2203.16345](https://arxiv.org/abs/2203.16345)

**Software:** [AlgebraicJulia](https://www.algebraicjulia.org): Catlab.jl, AlgebraicRewriting.jl, AlgebraicDynamics.jl.

**Este cuaderno.** NeoCats, *Pensar en relaciones*, edición 2026. Todo el código es Julia puro (sin paquetes) y está en las celdas visibles y en el apéndice C.
"""

# ╔═╡ 4b2509aa-e159-54b3-bcc0-34224193d9e2
md"""
Aquí abajo está el resto de la maquinaria: los controles interactivos (incluido el editor de gráficas), la búsqueda de morfismos con retroceso, las categorías finitas, la colocación de dibujos y todas las figuras y animaciones (SVG con animaciones SMIL, sin JavaScript salvo en los controles). En Pluto, pulsa el ojo de cada celda para ver su código; en la versión en línea, usa el botón *Ver código* (*View code*) de arriba a la derecha. Es un buen proyecto de lectura para cuando termines el recorrido.

El cuaderno también se revisa solo. Si cambias una celda y un número del texto deja de ser cierto, esta tabla te avisa:
"""

# ╔═╡ 38f5fc7f-721c-50e1-a6da-3c48359ec943
begin
    # Controles interactivos propios: HTML + JavaScript puro, sin PlutoUI.
    # El cuaderno no instala ni precompila ningún paquete: arranca rápido.
    struct Entrada
        html::String
        inicial::Any
    end
    Base.show(io::IO, ::MIME"text/html", w::Entrada) = print(io, w.html)
    Base.get(w::Entrada) = w.inicial

    escapar_html(s) = replace(string(s), "&" => "&amp;", "<" => "&lt;", ">" => "&gt;", "\"" => "&quot;")

    "Un deslizador para `@bind`: Julia recalcula todo lo que dependa de su valor."
    function deslizador(rango; default = first(rango))
        Entrada("""<span class="deslizador"><input type="range" min="$(first(rango))" max="$(last(rango))" step="$(step(rango))" value="$default"><output>$default</output><script>
            const root = currentScript.parentElement;
            const barra = root.querySelector('input');
            const salida = root.querySelector('output');
            root.value = barra.valueAsNumber;
            root.addEventListener('input', () => {
                root.value = barra.valueAsNumber;
                salida.textContent = barra.value;
            }, true);
        </script></span>""", default)
    end

    """
        editor_grafica(; inicial = "", ancho = 520, alto = 280)

    Un lienzo para DIBUJAR una gráfica dirigida con el ratón o con el dedo:
    clic en el fondo = nuevo vértice; clic en un vértice y luego en otro = nueva flecha
    (dos veces el mismo = lazo); arrastrar = mover; botón «Borrador» o clic derecho = borrar.
    Los vectores `src` y `tgt` y los dos mapas los dibuja el navegador, sin esperar a Julia.
    Su valor es un texto `"n|x,y;x,y;…|src|tgt"` que `leer_grafica` convierte en gráfica.
    """
    function editor_grafica(; inicial = "", ancho = 520, alto = 280)
        limpio = filter(c -> c in "0123456789,;|.-", string(inicial))
        Entrada("""<div class="editor" data-inicial="$limpio"><svg class="lienzo" viewBox="0 0 $ancho $alto" width="$ancho" height="$alto" role="img" aria-label="Lienzo para dibujar una gráfica"></svg>
        <div class="barra"><button type="button" data-a="borrador" aria-pressed="false">Borrador</button><button type="button" data-a="deshacer">Deshacer</button><button type="button" data-a="limpiar">Borrar todo</button>
        <span class="ayuda">clic: vértice · clic, clic: flecha · arrastrar: mover</span></div>
        <div class="datos-vivos"></div><svg class="mapas" role="img" aria-label="Mapas de origen y destino de tu dibujo"></svg>""" * raw"""
        <script>
        const root = currentScript.parentElement;
        const svg = root.querySelector('svg.lienzo'), mapas = root.querySelector('svg.mapas'), datos = root.querySelector('.datos-vivos');
        const goma = root.querySelector('[data-a=borrador]');
        const NS = 'http://www.w3.org/2000/svg';
        const LETRA = "'CM Serif', 'CMU Serif', Georgia, serif";
        const color = k => `var(--c${k % 12 + 1})`;
        let V = [], A = [], sel = null, hist = [], borrando = false;
        function cargar(txt) {
            V = []; A = [];
            if (!txt) return;
            const p = txt.split('|');
            if (p.length < 4) return;
            const n = parseInt(p[0]) || 0;
            const xy = p[1] ? p[1].split(';') : [];
            for (let i = 0; i < n; i++) { const c = (xy[i] || '0,0').split(','); V.push({x: +c[0], y: +c[1]}); }
            const s = p[2] ? p[2].split(',') : [], t = p[3] ? p[3].split(',') : [];
            for (let k = 0; k < s.length; k++) if (s[k] && t[k]) A.push([+s[k] - 1, +t[k] - 1]);
        }
        function texto() {
            return V.length + '|' + V.map(v => Math.round(v.x) + ',' + Math.round(v.y)).join(';') + '|' +
                   A.map(a => a[0] + 1).join(',') + '|' + A.map(a => a[1] + 1).join(',');
        }
        function avisar() { root.value = texto(); root.dispatchEvent(new CustomEvent('input')); }
        function guardar() { hist.push(texto()); if (hist.length > 60) hist.shift(); }
        function el(tag, at, dentro) { const e = document.createElementNS(NS, tag); for (const k in at) e.setAttribute(k, at[k]); if (dentro !== undefined) e.textContent = dentro; return e; }
        function punto(ev) {
            const pt = svg.createSVGPoint(); pt.x = ev.clientX; pt.y = ev.clientY;
            return pt.matrixTransform(svg.getScreenCTM().inverse());
        }
        function quitarFlecha(k) { guardar(); A.splice(k, 1); sel = null; dibujar(); avisar(); }
        function quitarVertice(i) {
            guardar();
            A = A.filter(a => a[0] !== i && a[1] !== i).map(a => a.map(x => x > i ? x - 1 : x));
            V.splice(i, 1); sel = null; dibujar(); avisar();
        }
        function dibujar() {
            svg.replaceChildren();
            const R = 13, grupos = {};
            A.forEach((a, k) => { const c = Math.min(a[0], a[1]) + '-' + Math.max(a[0], a[1]); (grupos[c] = grupos[c] || []).push(k); });
            const cx = V.reduce((s, v) => s + v.x, 0) / Math.max(V.length, 1), cy = V.reduce((s, v) => s + v.y, 0) / Math.max(V.length, 1);
            for (const c in grupos) grupos[c].forEach((k, j) => {
                const [s, t] = A[k], m = grupos[c].length;
                let k1, k2, ini, fin;
                if (s === t) {
                    const v = V[s]; let th = Math.atan2(v.y - cy, v.x - cx); if (Math.hypot(v.x - cx, v.y - cy) < 1) th = -Math.PI / 2;
                    th += (j - (m - 1) / 2) * 0.95;
                    const en = (r, a) => [v.x + r * Math.cos(a), v.y + r * Math.sin(a)];
                    ini = en(R, th - .42); fin = en(R + 2, th + .42); k1 = en(52, th - .62); k2 = en(52, th + .62);
                } else {
                    const p = V[s], q = V[t], dx = q.x - p.x, dy = q.y - p.y, L = Math.hypot(dx, dy) || 1;
                    const off = (j - (m - 1) / 2) * 30 * (s < t ? 1 : -1), nx = -dy / L * off, ny = dx / L * off;
                    k1 = [p.x + dx / 3 + nx, p.y + dy / 3 + ny]; k2 = [p.x + 2 * dx / 3 + nx, p.y + 2 * dy / 3 + ny];
                    const a = Math.atan2(k1[1] - p.y, k1[0] - p.x), b = Math.atan2(k2[1] - q.y, k2[0] - q.x);
                    ini = [p.x + R * Math.cos(a), p.y + R * Math.sin(a)]; fin = [q.x + (R + 2) * Math.cos(b), q.y + (R + 2) * Math.sin(b)];
                }
                const d = `M ${ini} C ${k1} ${k2} ${fin}`, g = el('g', {});
                g.appendChild(el('path', {d, fill: 'none', stroke: color(k), 'stroke-width': 1.9}));
                const Ld = Math.hypot(fin[0] - k2[0], fin[1] - k2[1]) || 1, tx = (fin[0] - k2[0]) / Ld, ty = (fin[1] - k2[1]) / Ld;
                const bx = fin[0] - 10 * tx, by = fin[1] - 10 * ty;
                g.appendChild(el('path', {d: `M ${fin} L ${bx - 4.3 * ty} ${by + 4.3 * tx} L ${fin[0] - 6.5 * tx} ${fin[1] - 6.5 * ty} L ${bx + 4.3 * ty} ${by - 4.3 * tx} Z`, fill: color(k)}));
                const zona = el('path', {d, fill: 'none', stroke: 'transparent', 'stroke-width': 16, 'pointer-events': borrando ? 'stroke' : 'none', style: 'cursor: pointer'});
                zona.addEventListener('pointerdown', ev => { ev.stopPropagation(); ev.preventDefault(); quitarFlecha(k); });
                g.appendChild(zona);
                g.addEventListener('contextmenu', ev => { ev.preventDefault(); ev.stopPropagation(); quitarFlecha(k); });
                svg.appendChild(g);
            });
            V.forEach((v, i) => {
                const g = el('g', {style: 'cursor: pointer'});
                g.appendChild(el('circle', {cx: v.x, cy: v.y, r: 20, fill: 'transparent'}));
                g.appendChild(el('circle', {cx: v.x, cy: v.y, r: 13, fill: sel === i ? 'var(--tinta)' : color(i), stroke: 'var(--papel-2)', 'stroke-width': 1.6}));
                g.appendChild(el('text', {x: v.x, y: v.y + 4.5, 'text-anchor': 'middle', 'font-size': 13, fill: 'var(--sobre)', 'font-family': LETRA}, i + 1));
                g.addEventListener('pointerdown', ev => {
                    ev.stopPropagation(); ev.preventDefault();
                    if (ev.button === 2) return;
                    if (borrando) { quitarVertice(i); return; }
                    const ini = punto(ev); let movido = false; guardar();
                    const mover = e2 => { const q = punto(e2); if (Math.hypot(q.x - ini.x, q.y - ini.y) > 4) movido = true; if (movido) { v.x = q.x; v.y = q.y; dibujar(); } };
                    const soltar = () => {
                        window.removeEventListener('pointermove', mover); window.removeEventListener('pointerup', soltar);
                        if (movido) { avisar(); return; }
                        hist.pop();
                        if (sel === null) { sel = i; dibujar(); }
                        else { guardar(); A.push([sel, i]); sel = null; dibujar(); avisar(); }
                    };
                    window.addEventListener('pointermove', mover); window.addEventListener('pointerup', soltar);
                });
                g.addEventListener('contextmenu', ev => { ev.preventDefault(); ev.stopPropagation(); quitarVertice(i); });
                svg.appendChild(g);
            });
            dibujarMapas();
        }
        // Lo que ve la computadora: los dos vectores y los dos mapas (Definición 1.1)
        function dibujarMapas() {
            const n = V.length, m = A.length, f = Math.max(n, m, 1), alto = 48 + 34 * f;
            const lista = c => '[' + A.map(a => a[c] + 1).join(', ') + ']';
            datos.textContent = `src = ${lista(0)}    tgt = ${lista(1)}`;
            mapas.replaceChildren();
            mapas.setAttribute('viewBox', `0 0 560 ${alto}`); mapas.setAttribute('width', 560); mapas.setAttribute('height', alto);
            if (!m) { mapas.appendChild(el('text', {x: 280, y: 40, 'text-anchor': 'middle', 'font-size': 15, 'font-style': 'italic', fill: 'var(--tinta-suave)', 'font-family': LETRA}, 'Dibuja al menos una flecha para ver sus mapas.')); return; }
            ['mapa de origen', 'mapa de destino'].forEach((titulo, c) => {
                const x0 = 20 + 270 * c, ya = a => 48 + 34 * a + 17 * (f - m), yv = v => 48 + 34 * v + 17 * (f - n);
                mapas.appendChild(el('text', {x: x0 + 115, y: 18, 'text-anchor': 'middle', 'font-size': 15, 'font-style': 'italic', fill: 'var(--tinta)', 'font-family': LETRA}, titulo));
                A.forEach((par, a) => {
                    const y1 = ya(a), y2 = yv(par[c]);
                    mapas.appendChild(el('path', {d: `M ${x0 + 62} ${y1} C ${x0 + 120} ${y1}, ${x0 + 130} ${y2}, ${x0 + 186} ${y2}`, fill: 'none', stroke: color(a), 'stroke-width': 1.6}));
                    mapas.appendChild(el('rect', {x: x0 + 6, y: y1 - 12, width: 56, height: 24, rx: 3, fill: 'var(--pieza-2)', stroke: 'var(--tinta)', 'stroke-width': .9}));
                    mapas.appendChild(el('path', {d: `M ${x0 + 32} ${y1 + 6} L ${x0 + 52} ${y1 - 5}`, stroke: color(a), 'stroke-width': 2}));
                    mapas.appendChild(el('path', {d: `M ${x0 + 56} ${y1 - 7} L ${x0 + 47} ${y1 - 6.5} L ${x0 + 51.5} ${y1 + .5} Z`, fill: color(a)}));
                    mapas.appendChild(el('text', {x: x0 + 20, y: y1 + 5, 'text-anchor': 'middle', 'font-size': 14, fill: 'var(--tinta)', 'font-family': LETRA}, a + 1));
                });
                V.forEach((_, v) => {
                    mapas.appendChild(el('circle', {cx: x0 + 200, cy: yv(v), r: 12, fill: color(v), stroke: 'var(--borde-nodo)', 'stroke-width': 1.4}));
                    mapas.appendChild(el('text', {x: x0 + 200, y: yv(v) + 4.5, 'text-anchor': 'middle', 'font-size': 13, fill: 'var(--sobre)', 'font-family': LETRA}, v + 1));
                });
            });
        }
        svg.addEventListener('pointerdown', ev => {
            if (ev.button !== 0 || borrando) return;
            if (sel !== null) { sel = null; dibujar(); return; }
            const q = punto(ev); guardar(); V.push({x: q.x, y: q.y}); dibujar(); avisar();
        });
        svg.addEventListener('contextmenu', ev => ev.preventDefault());
        const boton = (a, f) => root.querySelector(`[data-a=${a}]`).addEventListener('click', ev => { ev.preventDefault(); f(); });
        boton('borrador', () => { borrando = !borrando; sel = null; goma.setAttribute('aria-pressed', borrando); svg.classList.toggle('borrando', borrando); dibujar(); });
        boton('deshacer', () => { if (hist.length) { cargar(hist.pop()); sel = null; dibujar(); avisar(); } });
        boton('limpiar', () => { guardar(); V = []; A = []; sel = null; dibujar(); avisar(); });
        // En la versión en línea Pluto avisa que falta Julia al tocar un control; este no la necesita.
        root.addEventListener('click', ev => ev.stopPropagation());
        cargar(root.dataset.inicial);
        root.value = texto();
        dibujar();
        </script></div>""", inicial)
    end
end;

# ╔═╡ a9fe1ee1-c721-5b99-8a36-3ee3509a4f97
@bind dibujo editor_grafica(inicial = "3|110,150;260,150;410,150|1,2,2,3|2,1,3,3")

# ╔═╡ 1238dd90-af2d-5e5e-acce-baa50ebbb553
md"""
!!! pausa "Para pensar"
    El libro dice: *los ánimos nunca llegan a cero.* ¿Por qué?

!!! teorema "Proposición 2.3"
    Si ``\dot x = -c\,x`` con ``c > 0`` y ``x(0) = x_0 \neq 0``, entonces ``x(t) \neq 0`` para todo ``t \ge 0``. Lo mismo pasa con la simulación de Euler si ``0 < h c < 1``.

!!! demostracion "Demostración"
    La solución es ``x(t) = x_0 e^{-ct}``, y la exponencial nunca se anula. Con Euler, ``x_{n+1} = x_n + h(-c\,x_n) = (1 - hc)\,x_n``, así que ``x_n = (1 - hc)^n x_0``, que no se anula porque ``0 < 1 - hc < 1``. Ambas se acercan a ``0`` tanto como queramos, pero nunca lo alcanzan.

### Kiki y Bouba platican

Se encuentran a cenar. Ahora hay una flecha de Kiki a Bouba y otra de Bouba a Kiki: el ánimo de cada uno entra al sistema del otro. Las reglas del libro:

- en cada instante, cada uno absorbe una fracción del ánimo del otro, según su **susceptibilidad** ``s``;
- si alguno llega a su **tolerancia** de euforia ``e`` o de mal humor ``g``, deja de escuchar al otro para calmarse.

```math
\dot k = \begin{cases} -c\,k & \text{si } k \le g \text{ o } k \ge e,\\[2pt] s\,b - c\,k & \text{en otro caso,} \end{cases}
```

y lo mismo para Bouba, con sus propios parámetros (``s = 0.2,\ 0.1``; ``c = 0.05,\ 0.03``; ``g = -4,\ -4.8``; ``e = 4.5,\ 4``).

**susceptibilidad de Kiki** ``s_K`` = $(@bind susc_kiki deslizador(0.0:0.02:0.4, default = 0.2))

**ánimo inicial de Kiki** ``k(0)`` = $(@bind animo_kiki deslizador(-5.0:0.5:5.0, default = 4.5))
"""

# ╔═╡ 0102f647-2fa9-555f-a953-d2ad15cd8446
md"""
## 9.3 Lotka–Volterra armado con tres piezas

Tres sistemas pequeñísimos: los conejos crecen, ``\dot r = \alpha r``; los zorros cazan conejos, ``\dot r = -\beta r z`` y ``\dot z = \gamma r z``; y los zorros mueren, ``\dot z = -\delta z``.

``\alpha`` (crecen los conejos) = $(@bind lv_alfa deslizador(0.3:0.05:1.5, default = 0.9))

``\beta`` (cazan) = $(@bind lv_beta deslizador(0.02:0.01:0.2, default = 0.08))

``\gamma`` (se alimentan los zorros) = $(@bind lv_gamma deslizador(0.01:0.01:0.12, default = 0.05))

``\delta`` (mueren los zorros) = $(@bind lv_delta deslizador(0.2:0.05:1.2, default = 0.6))
"""

# ╔═╡ 2d7df016-758f-5577-8ba1-25c0df486596
begin
    "Convierte `código`, **negritas** e *itálicas* de un texto corto a HTML."
    en_linea(s) = replace(replace(replace(escapar_html(s), r"`([^`]*)`" => s"<code>\1</code>"),
        r"\*\*([^*]*)\*\*" => s"<b>\1</b>"), r"\*([^*]+)\*" => s"<i>\1</i>")

    "Un número con sus miles separados: 48340 se escribe 48 340."
    miles(n::Integer) = replace(string(n), r"(?<=\d)(?=(\d{3})+$)" => "\u202f")

    "`cuantos(1, \"flecha\", \"flechas\")` da \"1 flecha\"; con otro número, el plural."
    cuantos(n, singular, plural) = "$(miles(n)) " * (n == 1 ? singular : plural)

    "Escribe un camino como texto: `refl ⨟ src`, o `id_V` si es el camino vacío."
    texto_camino(c, o) = isempty(c) ? "id_$o" : join(string.(c), " ⨟ ")

    aviso(tipo, titulo, mensaje) = Markdown.MD(Markdown.Admonition(tipo, titulo, [Markdown.parse(mensaje)]))
    html_de(c) = sprint(show, MIME("text/html"), c)
    plegable(titulo, contenido) = HTML("<details class=\"plegable\"><summary>$titulo</summary>" * html_de(contenido) * "</details>")
    juntar(cosas...) = HTML(join(html_de.(cosas)))
    "Una nota que solo aparece en la versión en línea (la página sin Julia)."
    solo_en_linea(texto) = HTML("<span class=\"solo-linea\">$(en_linea(texto))</span>")
    lado_a_lado(cosas...) = HTML("<div class=\"lado-a-lado\">" * join(html_de.(cosas)) * "</div>")

    """
        capitulo(n, titulo; epigrafe, autor, libro, metas)

    Encabezado de capítulo al estilo de un libro de LaTeX.
    """
    function capitulo(n, titulo; epigrafe = "", autor = "", libro = "", metas = String[])
        ep = isempty(epigrafe) ? "" : """<div class="epigrafe">$(en_linea(epigrafe))<small>$(en_linea(autor))</small></div>"""
        lb = isempty(libro) ? "" : """<div class="cap-libro">$(en_linea(libro))</div>"""
        mt = isempty(metas) ? "" : """<div class="cap-metas"><i>Al terminar este capítulo sabrás:</i><ul>""" *
            join(["<li>$(en_linea(m))</li>" for m in metas]) * "</ul></div>"
        HTML("""<div class="capitulo"><div class="cap-num">$(n isa AbstractString ? n : "Capítulo $n")</div><h1>$(escapar_html(titulo))</h1>
            <div class="cap-regla"></div>$ep$lb$mt</div>""")
    end

    "Una figura numerada con su pie, como `\\begin{figure}…\\caption{…}`."
    figura(contenido, num, pie) = HTML("""<figure class="figura">$(html_de(contenido))<figcaption><b>Figura $num.</b> $(en_linea(pie))</figcaption></figure>""")
end;

# ╔═╡ b577b727-b2e3-5148-8919-44821267da51
capitulo("Antes de empezar", "Cómo leer este cuaderno")

# ╔═╡ 9e4ae011-d26e-54be-b4c1-7ca8969772f9
capitulo(0, "Gráficas dirigidas";
    libro = "Sigue el capítulo 0 del libro.",
    metas = ["reconocer una gráfica dirigida en situaciones de la vida diaria;",
             "ver que historias distintas pueden tener **la misma forma**;",
             "entender por qué las gráficas son **frágiles**: el problema de las flechas colgantes."])

# ╔═╡ 96f50f02-2a37-59e8-a327-aef825925957
capitulo(1, "Datos";
    epigrafe = "El atasco en el que ni siquiera sabes que estás se rompe con un cambio de representación.",
    autor = "Michael Sorkin, *Two Hundred Fifty Things an Architect Should Know*",
    libro = "Sigue el capítulo 1 del libro.",
    metas = ["describir una gráfica con dos **funciones**, origen y destino;",
             "pasar de un dibujo a sus datos y de los datos a un dibujo;",
             "demostrar por qué la representación **flechas primero** no tiene flechas colgantes."])

# ╔═╡ 8bbafa21-be8a-5043-a703-e68a480d55c2
md"""
Tu dibujo ya es una gráfica de Julia: se llama `mi_grafica` y puedes usarla en cualquier celda nueva. $(solo_en_linea("En esta página la celda de abajo se queda con el dibujo inicial: para que siga al tuyo, abre el cuaderno en Pluto."))
"""

# ╔═╡ e55d7307-7fa2-5215-a98a-98b3c54d2913
plegable("Solución", md"(a) `src = [2, 1]`, `tgt = [1, 2]`. (b) `src = [1, 4, 5]`, `tgt = [2, 3, 6]`. Si numeraste las flechas en otro orden, también está bien: son las mismas flechas.")

# ╔═╡ 451f3eab-7dca-5d46-b14b-4ca13e70128e
plegable("Rompecabezas 4: así se escribe en AlgebraicJulia", md"""
```julia
using Catlab
g = Graph(6)                                  # seis vértices
add_parts!(g, :E, 3, src = [1, 4, 5], tgt = [2, 3, 6])
to_graphviz(g)
```
En este cuaderno no usamos paquetes: `grafica(6, [1, 4, 5], [2, 3, 6])` hace lo mismo.
""")

# ╔═╡ cd06c528-7d45-5c0a-8536-be675826faa8
capitulo(2, "Sistemas dinámicos con Kiki y Bouba";
    libro = "Sigue el capítulo 2 del libro.",
    metas = ["convertir una gráfica en un **sistema dinámico** con estados y reglas de actualización;",
             "simular sistemas **discretos** (focos, semáforos) y **continuos** (estados de ánimo);",
             "ver que el comportamiento depende de las reglas **y** del estado inicial."])

# ╔═╡ 39a777b6-f913-538d-9ecf-75b4c70fafc4
md"""
$(solo_en_linea("En esta página los dos deslizadores de arriba están quietos: para moverlos, abre el cuaderno en Pluto. Los tres casos de abajo sí se pueden recorrer."))

El libro estudia tres casos. Julia los recalcula (estado final después de 100 minutos):
"""

# ╔═╡ c3a29bb2-1f2e-5c77-88f7-0b87df52356d
capitulo(3, "Planos (I)";
    libro = "Sigue el capítulo 3 del libro (*Blueprints, Part I*).",
    metas = ["esconder los detalles de un mapa en una **flecha gorda**;",
             "definir **esquema** e **instancia** con precisión;",
             "ver que una gráfica dirigida es exactamente una instancia del esquema de gráficas."])

# ╔═╡ 339e6c59-7db1-52cf-8736-4484d74e7256
plegable("Así se escribe en AlgebraicJulia", md"""
```julia
@present SchGraph(FreeSchema) begin
    V::Ob
    A::Ob
    src::Hom(A, V)
    tgt::Hom(A, V)
end
```
`Ob` declara objetos y `Hom(A, V)` una flecha gorda de `A` a `V`.
""")

# ╔═╡ bcb5858a-cd31-5607-9b54-0a0ac7884b75
capitulo(4, "Planos (II)";
    libro = "Sigue el capítulo 4 del libro (*Blueprints, Part II*).",
    metas = ["escribir **ecuaciones entre caminos** (condiciones de conmutatividad);",
             "construir los esquemas de gráficas **reflexivas** y **no dirigidas**;",
             "reconocer otros esquemas: conjuntos simpliciales, redes de Petri y bases de datos."])

# ╔═╡ 32ab4ce0-ccce-5ed3-b886-f3fb3c67ed0f
plegable("Pista", md"El lazo del vértice 1 es la flecha que va de 1 a 1. ¿Cuál es? Los datos completos son `src = [1, 2, 1, 2, 3]` y `tgt = [2, 3, 1, 2, 3]`. En Pluto puedes comprobarlo en una celda nueva: `instancia(REFLEXIVA; V = 3, A = 5, src = [1, 2, 1, 2, 3], tgt = [2, 3, 1, 2, 3], refl = [3, 4, 5])`.")

# ╔═╡ 67b930ef-355c-5a30-bde8-6dff41bbc305
plegable("Así se escribe en AlgebraicJulia", md"""
```julia
@present SchReflexiveGraph <: SchGraph begin
    refl::Hom(V, A)
    compose(refl, src) == id(V)
    compose(refl, tgt) == id(V)
end
```
`<:` dice que el nuevo plano se construye **sobre** el de las gráficas; `compose(refl, src)` es `refl ⨟ src`.
""")

# ╔═╡ 19084c06-ede8-5d62-a651-b1ad1fcb7011
plegable("Ver la deducción", md"""
Se empieza con ``\operatorname{inv} \mathbin{⨟} \operatorname{src}`` y se usa la primera ecuación, ``\operatorname{src} = \operatorname{inv} \mathbin{⨟} \operatorname{tgt}``, y luego la tercera:
```math
\operatorname{inv} \mathbin{⨟} \operatorname{src} \;=\; \operatorname{inv} \mathbin{⨟} (\operatorname{inv} \mathbin{⨟} \operatorname{tgt}) \;=\; (\operatorname{inv} \mathbin{⨟} \operatorname{inv}) \mathbin{⨟} \operatorname{tgt} \;=\; \mathrm{id}_A \mathbin{⨟} \operatorname{tgt} \;=\; \operatorname{tgt}.
```
Dejarla escrita no estorba y ayuda a leer el esquema, pero revisarla es trabajo repetido. Calcular con ecuaciones entre caminos, sin mirar ni una sola gráfica, es ya hacer teoría de categorías.
""")

# ╔═╡ 279fe285-6167-5f60-82bf-b705049f2553
capitulo(5, "Categorías";
    libro = "Sigue el capítulo 5 del libro. Las secciones marcadas al margen van más allá del libro.",
    metas = ["definir **inyección**, **morfismo** e **isomorfismo** de gráficas con cuadrados conmutativos;",
             "contar morfismos con Julia y **comprobar** las respuestas del libro;",
             "definir **categoría**, **funtor** y **transformación natural**, y verificar los axiomas."])

# ╔═╡ 9131bf1c-300c-5649-a0b3-ab1582b0d492
plegable("Así se escribe en AlgebraicJulia", md"""
```julia
homomorphisms(G1, G2)                  # todos los morfismos
homomorphisms(G1, G2; monic = true)    # solo los inyectivos
is_natural(ACSetTransformation(G1, G2; V = [1, 2], E = [1, 2]))
```
""")

# ╔═╡ 092fe119-095c-58d9-a9d8-27e722110e4b
capitulo(6, "Combinar gráficas";
    libro = "Sigue el capítulo 6 del libro.",
    metas = ["describir la parte común de dos gráficas con un **span**;",
             "definir el **pushout** por lo que *hace* (cuadrado conmutativo y propiedad universal), no por lo que contiene;",
             "demostrar que es único salvo isomorfismo y **calcularlo** con unión-búsqueda."])

# ╔═╡ e0e8ffa8-c59c-5d8d-a33f-4c54e8391842
plegable("Una respuesta", md"""
*Primera pasada:* hay flechas ``i_k \colon X_k \to P`` con ``f_1 \mathbin{⨟} i_1 = \cdots = f_n \mathbin{⨟} i_n``. *Segunda pasada:* para cualquier otro ``Z`` con flechas ``c_k \colon X_k \to Z`` que cumplan lo mismo, hay una única ``u \colon P \to Z`` con ``i_k \mathbin{⨟} u = c_k`` para todo ``k``. Es el **colímite** del diagrama en forma de estrella. Se calcula pegando de dos en dos: primero ``X_1`` con ``X_2``, luego el resultado con ``X_3``, etcétera. La propiedad universal garantiza que el orden no importa (salvo isomorfismo). La celda de abajo pega tres gráficas por Paul.
""")

# ╔═╡ 3504760c-508a-5771-80d4-94db1413538b
plegable("Ver el código de AlgebraicJulia", md"""
```julia
using Catlab
K, X = SymmetricGraph(1), cycle_graph(SymmetricGraph, 3)
Y = path_graph(SymmetricGraph, 2); add_edge!(Y, 2, 2)
f = homomorphism(K, X)
g = ACSetTransformation(K, Y; V = [1])
P = apex(colimit(Span(f, g)))       # el pushout
```
""")

# ╔═╡ d76ec8b1-f33f-5288-a995-a21c152f04de
capitulo(7, "Gráficas que evolucionan";
    libro = "Sigue el capítulo 7 del libro.",
    metas = ["especificar un «buscar y reemplazar» en gráficas con una **regla** *L* ← *K* → *R*;",
             "entender las **condiciones de pegado** y por qué eliminan los casos especiales;",
             "aplicar la **reescritura de doble pushout** (química, videojuegos) y verificar los rompecabezas del libro."])

# ╔═╡ eb047405-25c5-5351-bb78-d40c7cfc499d
plegable("Ver el código de AlgebraicJulia", md"""
```julia
using Catlab, AlgebraicRewriting
regla = Rule(l, r)                          # l : K → L,  r : K → R
can_pushout_complement(l, m)                # ¿se cumplen las condiciones de pegado?
gluing_conditions(ComposablePair(l, m))     # cuáles fallan
H = rewrite_match(regla, m)                 # la reescritura; `nothing` si no hay complemento
```
""")

# ╔═╡ 4ad2b31d-c238-5d2e-80f3-ba37cd3f3efe
capitulo(8, "Una mirada más allá: modelos del mundo que evolucionan";
    libro = "Sigue el capítulo 8 del libro.",
    metas = ["extender esquemas más allá de las gráficas (caras de un cubo, objetos de una cocina);",
             "abrir una caja con una regla de doble pushout y medir el cambio con la **característica de Euler**;",
             "descubrir qué puede y qué no puede hacer una regla que **identifica** elementos."])

# ╔═╡ 174ca263-4ddf-54de-a27c-3467550cbfaa
capitulo(9, "Nivel tesis: componer sistemas dinámicos";
    libro = "Va más allá del libro: sigue el capítulo 3 de la tesis de Sophie Libkind, *Composition and Computation in Dynamical Systems* (Stanford, 2023).",
    metas = ["distinguir composición **dirigida** y **no dirigida**;",
             "definir un **sistema abierto** y un **diagrama de cableado** como cospan;",
             "componer Lotka–Volterra con piezas y **comprobar** la funtorialidad y la naturalidad del método de Euler;",
             "convertir una red de Petri en una epidemia, y agregarle piezas con un **pushout**."])

# ╔═╡ 513f3289-7739-55ff-b1c6-7b8689283662
md"""
Ahora resolvemos las ecuaciones (Runge–Kutta de orden 4, programado a mano) y las vemos moverse: primero las poblaciones en el tiempo; después el **retrato de fase**, donde cada punto es un estado ``(r, z)``, las flechitas grises son el campo vectorial y la trayectoria da vueltas alrededor del **equilibrio** ``r^* = \delta/\gamma``, ``z^* = \alpha/\beta``, donde las dos derivadas se anulan.

$(solo_en_linea("En esta página los cuatro deslizadores de arriba están quietos: para moverlos, abre el cuaderno en Pluto. Más abajo hay uno que sí se mueve."))
"""

# ╔═╡ ee8f7076-fb65-5ca3-acc5-774cfd8c0d72
plegable("Así se escribe en AlgebraicJulia (AlgebraicDynamics.jl)", md"""
```julia
using AlgebraicDynamics, Catlab
crecen = ContinuousResourceSharer{Float64}(1, (u, p, t) -> [p.α * u[1]])
cazan  = ContinuousResourceSharer{Float64}(2, (u, p, t) -> [-p.β * u[1] * u[2], p.γ * u[1] * u[2]])
mueren = ContinuousResourceSharer{Float64}(1, (u, p, t) -> [-p.δ * u[1]])
d = @relation (conejos, zorros) begin
    crecen(conejos)
    cazan(conejos, zorros)
    mueren(zorros)
end
lv = oapply(d, [crecen, cazan, mueren])     # ¡la composición!
```
""")

# ╔═╡ 5e724bee-5c03-52c0-9c45-d7322fcd4ba5
capitulo("Repaso", "¿Cuánto te llevas?")

# ╔═╡ 905b6f4f-6005-5c1e-9c0e-fa8b1b4a093e
capitulo("Apéndice A", "Glosario")

# ╔═╡ 2b2ce078-d00a-5a32-bca6-05ac7f0db1e4
capitulo("Apéndice B", "Referencias")

# ╔═╡ 5111cd59-202e-5745-9553-5f46019e51fc
capitulo("Apéndice C", "Detrás del telón")

# ╔═╡ 1da9c72a-a651-5bf7-9073-c48ad956c59d
begin
    # ═════════════ GEOMETRÍA (estilo TikZ) ═════════════
    # Los colores son variables de CSS definidas en la primera celda: en modo oscuro cambian solas.
    PALETA = ["var(--c$k)" for k in 1:12]
    color_de(i) = PALETA[mod1(i, length(PALETA))]
    TINTA = "var(--tinta)"
    TENUE = "var(--tenue)"
    FUENTE_SVG = "'CM Serif', 'Latin Modern Roman', 'CMU Serif', Georgia, serif"
    RV = 13.0
    f2(x) = string(round(Float64(x); digits = 1))

    # Estas funciones solo miran los campos de una instancia: no necesitan saber qué es una `Instancia`.
    flecha_de(S, f::Symbol) = S.flechas[findfirst(x -> x.nombre == f, S.flechas)]
    es_grafica(X) = all(o -> haskey(X.tam, o), (:V, :A)) && all(f -> haskey(X.fun, f), (:src, :tgt))
    es_petri(X) = all(f -> haskey(X.fun, f), (:is, :it, :os, :ot))

    "Posiciones de los vértices: las guardadas en la instancia o, si no hay, en fila (1 o 2) o en círculo."
    function posiciones_de(X)
        n = X.tam[:V]
        length(X.pos) == n && return X.pos
        n == 1 && return [(260.0, 150.0)]
        n == 2 && return [(170.0, 150.0), (350.0, 150.0)]
        [(260 + 105cos(2π * (k - 1) / n - π / 2), 150 + 105sin(2π * (k - 1) / n - π / 2)) for k in 1:n]
    end

    "Escala y centra unas posiciones dentro del rectángulo (x0, y0, w, h)."
    function encajar(pos, x0, y0, w, h; margen = 40.0)
        isempty(pos) && return pos
        xs, ys = first.(pos), last.(pos)
        bw, bh = max(maximum(xs) - minimum(xs), 1.0), max(maximum(ys) - minimum(ys), 1.0)
        e = min((w - 2margen) / bw, (h - 2margen) / bh, 1.0)
        mx, my = (maximum(xs) + minimum(xs)) / 2, (maximum(ys) + minimum(ys)) / 2
        [(x0 + w / 2 + e * (x - mx), y0 + h / 2 + e * (y - my)) for (x, y) in pos]
    end

    unitario(dx, dy) = (L = max(hypot(dx, dy), 1e-9); (dx / L, dy / L))

    """
        relajar(pos, aristas; fijos, pasos, ideal)

    Separa los vértices que quedaron encimados: todos se repelen y cada arista jala como un resorte.
    Los de `fijos` no se mueven. No usa azar: el mismo dibujo sale siempre igual.
    """
    function relajar(pos, aristas; fijos = Int[], pasos = 240, ideal = 92.0)
        n = length(pos)
        n <= 1 && return pos
        P = [(p[1] + 0.31k, p[2] + 0.17k^2) for (k, p) in enumerate(pos)]     # un empujoncito para deshacer empates
        for paso in 1:pasos
            F = fill((0.0, 0.0), n)
            for i in 1:n, j in i+1:n
                dx, dy = P[i] .- P[j]
                L = max(hypot(dx, dy), 4.0)
                r = 0.32ideal^2 / L^2
                F[i] = F[i] .+ (r * dx, r * dy) ; F[j] = F[j] .- (r * dx, r * dy)
            end
            for (i, j) in aristas
                i == j && continue
                dx, dy = P[j] .- P[i]
                L = max(hypot(dx, dy), 4.0)
                r = 0.32 * (L - ideal) / L
                F[i] = F[i] .+ (r * dx, r * dy) ; F[j] = F[j] .- (r * dx, r * dy)
            end
            tope = 14 * (1 - paso / pasos) + 0.4
            for i in 1:n
                i in fijos && continue
                L = max(hypot(F[i]...), 1e-9)
                P[i] = P[i] .+ F[i] .* (min(L, tope) / L)
            end
        end
        for i in fijos
            P[i] = (Float64(pos[i][1]), Float64(pos[i][2]))
        end
        P
    end

    "Flecha curva de p a q: (inicio, control 1, control 2, fin) como 8 números."
    function geo_flecha(p, q, curva; r = RV)
        (x1, y1), (x2, y2) = p, q
        ux, uy = unitario(x2 - x1, y2 - y1)
        nx, ny = -uy, ux
        c1 = (x1 + (x2 - x1) / 3 + nx * curva, y1 + (y2 - y1) / 3 + ny * curva)
        c2 = (x1 + 2(x2 - x1) / 3 + nx * curva, y1 + 2(y2 - y1) / 3 + ny * curva)
        a1, a2 = unitario(c1[1] - x1, c1[2] - y1)
        b1, b2 = unitario(c2[1] - x2, c2[2] - y2)
        (Float64(x1 + r * a1), Float64(y1 + r * a2), Float64(c1[1]), Float64(c1[2]),
         Float64(c2[1]), Float64(c2[2]), Float64(x2 + (r + 2) * b1), Float64(y2 + (r + 2) * b2))
    end

    "Lazo que sale del punto p en la dirección θ y se aleja hasta `tam`."
    function geo_lazo(p, θ; r = RV, tam = 54.0)
        x, y = p
        d(t) = (cos(t), sin(t))
        a, b, ca, cb = d(θ - 0.42), d(θ + 0.42), d(θ - 0.62), d(θ + 0.62)
        (Float64(x + r * a[1]), Float64(y + r * a[2]), Float64(x + tam * ca[1]), Float64(y + tam * ca[2]),
         Float64(x + tam * cb[1]), Float64(y + tam * cb[2]), Float64(x + (r + 2) * b[1]), Float64(y + (r + 2) * b[2]))
    end

    invertir_geo(g) = (g[7], g[8], g[5], g[6], g[3], g[4], g[1], g[2])
    trazo(g) = "M $(f2(g[1])) $(f2(g[2])) C $(f2(g[3])) $(f2(g[4])), $(f2(g[5])) $(f2(g[6])), $(f2(g[7])) $(f2(g[8]))"
    "El punto medio de la curva."
    medio(g) = (0.125g[1] + 0.375g[3] + 0.375g[5] + 0.125g[7], 0.125g[2] + 0.375g[4] + 0.375g[6] + 0.125g[8])

    "Dónde poner el rótulo de una flecha: del lado hacia el que se curva (o arriba, si es recta), a distancia `d`."
    function lugar_rotulo(g; d = 13.0)
        mx, my = medio(g)
        bx, by = mx - (g[1] + g[7]) / 2, my - (g[2] + g[8]) / 2
        if hypot(bx, by) < 1.5
            ux, uy = unitario(g[7] - g[1], g[8] - g[2])
            bx, by = uy, -ux
            by > 0 && ((bx, by) = (-bx, -by))
        end
        ux, uy = unitario(bx, by)
        (mx + d * ux, my + d * uy + 4)
    end

    "Punta de flecha tipo `stealth` de TikZ."
    function punta(g; largo = 10.0, ancho = 4.3)
        tx, ty = unitario(g[7] - g[5], g[8] - g[6])
        nx, ny = -ty, tx
        bx, by = g[7] - largo * tx, g[8] - largo * ty
        ix, iy = g[7] - 0.65largo * tx, g[8] - 0.65largo * ty
        "M $(f2(g[7])) $(f2(g[8])) L $(f2(bx + ancho * nx)) $(f2(by + ancho * ny)) L $(f2(ix)) $(f2(iy)) L $(f2(bx - ancho * nx)) $(f2(by - ancho * ny)) Z"
    end

    "¿La recta de p a q pasa encima de otro vértice? (Entonces la flecha se curva para rodearlo.)"
    function hay_estorbo(p, q, pos; r = RV)
        dx, dy = q .- p
        L2 = max(dx^2 + dy^2, 1e-9)
        any(pos) do o
            t = ((o[1] - p[1]) * dx + (o[2] - p[2]) * dy) / L2
            0.05 < t < 0.95 && hypot(o[1] - p[1] - t * dx, o[2] - p[2] - t * dy) < 1.15r
        end
    end

    "Geometría de una lista de pares (origen, destino): separa flechas paralelas y reparte los lazos."
    function geometrias(pares, pos; r = RV, sep = 30.0, lazo = 54.0)
        n = length(pos)
        cx = n == 0 ? 0.0 : sum(first.(pos)) / n
        cy = n == 0 ? 0.0 : sum(last.(pos)) / n
        out = Vector{NTuple{8,Float64}}(undef, length(pares))
        grupos = Dict{Tuple{Int,Int},Vector{Int}}()
        for (k, (s, t)) in enumerate(pares)
            push!(get!(grupos, (min(s, t), max(s, t)), Int[]), k)
        end
        for (_, ks) in grupos, (j, k) in enumerate(ks)
            s, t = pares[k]
            m = length(ks)
            if s == t
                px, py = pos[s]
                θ0 = abs(px - cx) + abs(py - cy) < 1 ? -π / 2 : atan(py - cy, px - cx)
                out[k] = geo_lazo(pos[s], θ0 + (j - (m + 1) / 2) * 0.95; r = r, tam = lazo)
            else
                p, q = pos[min(s, t)], pos[max(s, t)]
                rodeo = hay_estorbo(p, q, pos; r = r) ? max(3.2r, 0.24hypot((q .- p)...)) : 0.0
                c = (j - (m + 1) / 2) * sep - rodeo
                out[k] = geo_flecha(pos[s], pos[t], s < t ? c : -c; r = r)
            end
        end
        out
    end

    "Flechas que se dibujan: todas, salvo en gráficas simétricas (una por cada par inverso)."
    aristas_visibles(X) = haskey(X.fun, :inv) ? [a for a in 1:X.tam[:A] if a <= X.fun[:inv][a]] : collect(1:X.tam[:A])
    es_refl(X, a) = haskey(X.fun, :refl) && a in X.fun[:refl]

    "Geometría de cada flecha de X (en gráficas simétricas, la de su representante)."
    function geo_de_flechas(X, pos; kw...)
        reps = aristas_visibles(X)
        geos = geometrias([(X.fun[:src][a], X.fun[:tgt][a]) for a in reps], pos; kw...)
        rep_de = Dict(a => k for (k, a) in enumerate(reps))
        [haskey(rep_de, a) ? geos[rep_de[a]] : invertir_geo(geos[rep_de[X.fun[:inv][a]]]) for a in 1:X.tam[:A]]
    end

    "¿Dónde cabe el nombre de cada vértice? 1 = abajo, -1 = arriba, según por dónde salen sus flechas."
    function lado_del_nombre(X, geos)
        abajo, arriba = zeros(Int, X.tam[:V]), zeros(Int, X.tam[:V])
        function anota(v, dx, dy)
            sube = unitario(dx, dy)[2]
            sube > 0.5 && (abajo[v] += 1)
            sube < -0.5 && (arriba[v] += 1)
        end
        for (a, g) in enumerate(geos)
            anota(X.fun[:src][a], g[3] - g[1], g[4] - g[2])
            anota(X.fun[:tgt][a], g[5] - g[7], g[6] - g[8])
        end
        [abajo[v] > arriba[v] ? -1 : 1 for v in 1:X.tam[:V]]
    end

    "El nombre del elemento `x` del objeto `o` (solo los vértices tienen nombre propio)."
    nombre_de(X, o, x) = o == :V && length(X.nombres) >= x && !isempty(X.nombres[x]) ? X.nombres[x] : string(x)

    "Una gráfica dicha con palabras (la leen los lectores de pantalla)."
    function en_palabras(X)
        n, visibles = X.tam[:V], aristas_visibles(X)
        une = haskey(X.fun, :inv) ? "—" : "→"
        cuales = join(["$(nombre_de(X, :V, X.fun[:src][a]))$une$(nombre_de(X, :V, X.fun[:tgt][a]))" for a in first(visibles, 16)], ", ")
        "Gráfica con $n $(n == 1 ? "vértice" : "vértices")" * (isempty(visibles) ? " y sin flechas" : ": $cuales" * (length(visibles) > 16 ? "…" : ""))
    end
end;

# ╔═╡ f1aa92b9-d3f5-5e61-8adb-9f6441918262
begin
    # ═════════════ LIENZO Y GRÁFICAS ═════════════
    # Aquí no se menciona ningún tipo (`Instancia`, `Morfismo`…): son funciones que reciben datos y
    # devuelven HTML. Cada tipo las usa desde su propia celda para decir cómo se muestra; así Pluto
    # sabe que el dibujo va primero y nada sale en blanco al abrir el cuaderno.

    """
    Un lienzo SVG. `dice` es su descripción para lectores de pantalla. Si `anim = true` se pausa fuera
    de pantalla y lleva un botón de pausa; `quieto` es el segundo que mejor lo resume cuando está detenido.
    """
    lienzo_svg(contenido; ancho = 520, alto = 300, anim = false, quieto = 0.0, dice = "Dibujo") =
        """<div class="lienzo-marco"><svg $(anim ? "class=\"anim\" data-quieto=\"$(f2(quieto))\" " : "")xmlns="http://www.w3.org/2000/svg" viewBox="0 0 $ancho $alto" width="$ancho" height="$alto" role="img" aria-label="$(escapar_html(dice))">$contenido</svg></div>"""

    texto_svg(x, y, s; tam = 14, ancla = "middle", color = TINTA, estilo = "normal", peso = "normal", clase = "") =
        """<text x="$(f2(x))" y="$(f2(y))" text-anchor="$ancla" font-size="$tam" font-style="$estilo" font-weight="$peso" fill="$color" font-family="$FUENTE_SVG"$(isempty(clase) ? "" : " class=\"$clase\"")>$s</text>"""

    nodo_svg(x, y; r = RV, color = TINTA, borde = "var(--borde-nodo)", grosor = 1.6, extra = "", dentro = "") =
        """<circle cx="$(f2(x))" cy="$(f2(y))" r="$r" fill="$color" stroke="$borde" stroke-width="$grosor" $extra>$dentro</circle>"""

    "El rótulo de un vértice: su número adentro o, si tiene nombre, su nombre abajo (o arriba, si abajo estorba)."
    function etiqueta_vertice(X, v, x, y; fantasma = false, lado = 1, r = RV)
        nombre = length(X.nombres) >= v ? X.nombres[v] : ""
        isempty(nombre) ?
            texto_svg(x, y + 0.35r, v; tam = round(Int, r), color = fantasma ? TENUE : "var(--sobre)") :
            texto_svg(x, y + (lado > 0 ? r + 17 : -r - 7), escapar_html(nombre); tam = 14, estilo = "italic", color = fantasma ? "var(--tinta-suave)" : TINTA)
    end

    "Elementos SVG de una gráfica (dirigida, reflexiva, simétrica o con triángulos rellenos)."
    function svg_grafica(X; pos = posiciones_de(X), fantasma = false, r = RV, lazo = 54.0, sep = 30.0,
                         color_v = color_de, color_a = color_de, grosor = 1.9, rotulos = false, etiquetas = true)
        geos = geo_de_flechas(X, pos; r = r, lazo = lazo, sep = sep)
        lado = lado_del_nombre(X, geos)
        dirigida = !haskey(X.fun, :inv)
        io = IOBuffer()
        if all(k -> haskey(X.fun, k), (:c0, :c1, :c2)) && !fantasma        # el relleno de cada triángulo
            for t in 1:X.tam[:T]
                esquinas = (X.fun[:src][X.fun[:c2][t]], X.fun[:tgt][X.fun[:c2][t]], X.fun[:tgt][X.fun[:c0][t]])
                print(io, "<polygon points=\"", join(["$(f2(pos[v][1])),$(f2(pos[v][2]))" for v in esquinas], " "), "\" fill=\"", color_de(t + 4), "\" fill-opacity=\".2\"/>")
            end
        end
        for a in aristas_visibles(X)
            g = geos[a]
            tenue = es_refl(X, a)
            col = fantasma || tenue ? TENUE : color_a(a)
            guion = (fantasma || tenue) ? " stroke-dasharray=\"4 3\"" : ""
            print(io, "<path d=\"", trazo(g), "\" fill=\"none\" stroke=\"", col, "\" stroke-width=\"", grosor, "\"", guion, "/>")
            dirigida && print(io, "<path d=\"", punta(g; largo = min(10.0, r), ancho = min(4.3, 0.4r)), "\" fill=\"", col, "\"/>")
            if rotulos && !fantasma
                x, y = lugar_rotulo(g)
                print(io, texto_svg(x, y, a; tam = 13, estilo = "italic", color = col))
            end
        end
        for v in 1:X.tam[:V]
            x, y = pos[v]
            print(io, fantasma ? nodo_svg(x, y; r = r, color = "none", borde = TENUE, grosor = 1.4, extra = "stroke-dasharray=\"3 2.5\"") :
                                 nodo_svg(x, y; r = r, color = color_v(v)))
            etiquetas && print(io, etiqueta_vertice(X, v, x, y; fantasma = fantasma, lado = lado[v], r = r))
        end
        String(take!(io))
    end

    "Dibuja una gráfica en un lienzo."
    dibujar(X; ancho = 520, alto = 280, kw...) =
        HTML(lienzo_svg(svg_grafica(X; pos = encajar(posiciones_de(X), 0, 0, ancho, alto), kw...); ancho = ancho, alto = alto, dice = en_palabras(X)))

    """
    Una red de Petri: los lugares son redondos y las transiciones cuadradas. Los `nombres` y las
    posiciones `pos` de la instancia van en ese orden: primero los lugares, luego las transiciones.
    """
    function svg_petri(X; ancho = 520)
        nS, nT = X.tam[:S], X.tam[:T]
        pos = length(X.pos) == nS + nT ? X.pos :
            vcat([(ancho * (k - 0.5) / nS, 50.0) for k in 1:nS], [(ancho * (k - 0.5) / nT, 140.0) for k in 1:nT])
        alto = max(190, round(Int, maximum(last.(pos)) + 55))
        nombre(k) = length(X.nombres) == nS + nT ? X.nombres[k] : string(k <= nS ? k : k - nS)
        arcos = vcat([(X.fun[:is][i], nS + X.fun[:it][i]) for i in 1:X.tam[:I]],
                     [(nS + X.fun[:ot][o], X.fun[:os][o]) for o in 1:X.tam[:O]])
        io = IOBuffer()
        for ((s, _), g) in zip(arcos, geometrias(arcos, pos; r = 20.0, sep = 34.0))
            col = s <= nS ? color_de(s) : TINTA                 # las entradas, del color de su lugar
            print(io, "<path d=\"", trazo(g), "\" fill=\"none\" stroke=\"", col, "\" stroke-width=\"1.8\"/><path d=\"", punta(g), "\" fill=\"", col, "\"/>")
        end
        for k in 1:nS+nT
            x, y = pos[k]
            if k <= nS
                print(io, nodo_svg(x, y; r = 19, color = color_de(k)), texto_svg(x, y + 6, escapar_html(nombre(k)); tam = 17, estilo = "italic", color = "var(--sobre)"))
            else
                print(io, """<rect x="$(f2(x - 16))" y="$(f2(y - 16))" width="32" height="32" rx="3" fill="var(--pieza)" stroke="$TINTA" stroke-width="1.6"/>""",
                    texto_svg(x, y + 42, escapar_html(nombre(k)); tam = 15, estilo = "italic"))
            end
        end
        lienzo_svg(String(take!(io)); ancho = ancho, alto = alto,
            dice = "Red de Petri con lugares $(join(nombre.(1:nS), ", ")) y transiciones $(join(nombre.(nS+1:nS+nT), ", "))")
    end

    "Una matriz con la diagonal resaltada y su traza."
    function dibujar_matriz(M, nombre)
        filas = join(["<tr>" * join(["<td$(i == j ? " class=\"diag\"" : M[i, j] == 0 ? " class=\"cero\"" : "")>$(M[i, j])</td>" for j in axes(M, 2)]) * "</tr>" for i in axes(M, 1)])
        base, expo = match(r"^([^^]*)\^?(.*)$", nombre).captures
        HTML("<div class=\"matriz\"><div class=\"mini-titulo\"><i>$base</i>$(isempty(expo) ? "" : "<sup>$expo</sup>")</div><table>$filas</table><div class=\"mini-titulo\">traza = <b>$(sum(M[i, i] for i in axes(M, 1)))</b></div></div>")
    end

    "Tabla con los datos de una instancia: lo que ve la computadora."
    function tabla_datos(X)
        filas = join(["<tr><th>$o</th><td>{" * join(1:X.tam[o], ", ") * "}</td></tr>" for o in X.esquema.objetos])
        filas *= join(["<tr><th>$(f.nombre) : $(f.dom) → $(f.cod)</th><td>" *
                       join(["<span class=\"mapa\">$x ↦ $y</span>" for (x, y) in enumerate(X.fun[f.nombre])], " ") *
                       "</td></tr>" for f in X.esquema.flechas])
        "<table class=\"datos\">$filas</table>"
    end

    "Cómo se muestra una instancia: su dibujo (si sabemos dibujarla) y la tabla de sus datos."
    function html_instancia(X, malos = String[])
        estado = isempty(malos) ? "<span class=\"ok\">✓ válida</span>" : "<span class=\"mal\">✗ no es una instancia</span>"
        dibujo = if !isempty(malos)
            "<div class=\"problemas\"><i>No se puede dibujar:</i><ul>" * join(["<li>$(en_linea(m))</li>" for m in malos]) * "</ul></div>"
        elseif es_grafica(X)
            lienzo_svg(svg_grafica(X; pos = encajar(posiciones_de(X), 0, 0, 400, 240)); ancho = 400, alto = 240, dice = en_palabras(X))
        elseif es_petri(X)
            svg_petri(X)
        else
            ""
        end
        """<div class="instancia"><div class="instancia-titulo">Instancia de <i>$(X.esquema.nombre)</i> $estado</div>
            <div class="instancia-cuerpo">$(isempty(dibujo) ? "" : "<div$(es_petri(X) ? " class=\"ancho\"" : "")>$dibujo</div>")<div><div class="mini-titulo">Lo que ve la computadora</div>$(tabla_datos(X))</div></div></div>"""
    end

    # ═════════════ EL ESQUEMA DIBUJADO (flechas gordas) ═════════════
    "Acomoda n objetos en un círculo para que las flechas queden cortas y se crucen poco (prueba todos los órdenes)."
    function orden_circular(n, pares)
        mejor, menor = collect(1:n), typemax(Int)
        lugar = zeros(Int, n)
        function probar(k, libres)
            if k > n
                costo = sum(min(mod(lugar[s] - lugar[t], n), mod(lugar[t] - lugar[s], n))^2 for (s, t) in pares; init = 0)
                costo < menor && (menor = costo; mejor = copy(lugar))
                return
            end
            for l in libres
                lugar[k] = l
                probar(k + 1, setdiff(libres, l))
            end
        end
        lugar[1] = 1
        probar(2, collect(2:n))
        mejor
    end

    "Cómo se muestra un esquema: sus objetos en esferas, sus flechas gordas y sus ecuaciones."
    function html_esquema(S)
        n = length(S.objetos)
        idx = Dict(o => k for (k, o) in enumerate(S.objetos))
        pares = [(idx[f.dom], idx[f.cod]) for f in S.flechas]
        ancho, alto = 520, n <= 3 ? 210 : 300
        pos = if n <= 3
            [(n == 1 ? 260.0 : 120 + 290 * (k - 1) / (n - 1), 108.0) for k in 1:n]
        else
            lugar = orden_circular(n, pares)
            [(260 + 185cos(2π * (lugar[k] - 1) / n - π / 2), 152 + 108sin(2π * (lugar[k] - 1) / n - π / 2)) for k in 1:n]
        end
        r = n <= 4 ? 31.0 : 27.0
        letra = maximum(length(string(o)) for o in S.objetos) > 7 ? 12 : maximum(length(string(o)) for o in S.objetos) > 2 ? 14 : 17
        cuerpo = IOBuffer()
        for (k, g) in enumerate(geometrias(pares, pos; r = r + 2, sep = 48.0, lazo = 96.0))
            col = color_de(k + 1)
            print(cuerpo, "<path d=\"", trazo(g), "\" fill=\"none\" stroke=\"", col, "\" stroke-opacity=\".18\" stroke-width=\"12\" stroke-linecap=\"round\"/>",
                "<path d=\"", trazo(g), "\" fill=\"none\" stroke=\"", col, "\" stroke-width=\"1.9\"/>",
                "<path d=\"", punta(g; largo = 13, ancho = 6), "\" fill=\"", col, "\"/>")
        end
        for (k, g) in enumerate(geometrias(pares, pos; r = r + 2, sep = 48.0, lazo = 96.0))     # los rótulos van encima de todo
            x, y = lugar_rotulo(g; d = pares[k][1] == pares[k][2] ? 16.0 : 15.0)
            print(cuerpo, """<text x="$(f2(x))" y="$(f2(y))" text-anchor="middle" font-size="14" font-style="italic" fill="$(color_de(k + 1))" font-family="$FUENTE_SVG" class="con-halo">$(S.flechas[k].nombre)</text>""")
        end
        for (k, o) in enumerate(S.objetos)
            x, y = pos[k]
            print(cuerpo, nodo_svg(x, y; r = r, color = "var(--pieza)", borde = TINTA, grosor = 1.3), texto_svg(x, y + 5, o; tam = letra, estilo = "italic"))
        end
        ecs = isempty(S.ecuaciones) ? "<i class=\"tenue\">sin ecuaciones</i>" :
            join(["<code>$(texto_camino(e.izq, e.objeto)) = $(texto_camino(e.der, e.objeto))</code>" for e in S.ecuaciones], " &nbsp; ")
        string("""<div class="instancia"><div class="instancia-titulo">Esquema <i>$(S.nombre)</i></div>""",
            lienzo_svg(String(take!(cuerpo)); ancho = ancho, alto = alto,
                dice = "Esquema con objetos $(join(S.objetos, ", ")) y flechas $(join(["$(f.nombre) de $(f.dom) a $(f.cod)" for f in S.flechas], ", "))"),
            """<div class="ecuaciones">Ecuaciones: $ecs</div></div>""")
    end

    # ═════════════ ANIMACIONES ═════════════
    "Animación SMIL de ida y vuelta: quieto en a, viaja a b, quieto en b, regresa."
    anim(attr, a, b; dur = 6.0, tiempos = "0;0.18;0.5;0.82;1") =
        """<animate attributeName="$attr" values="$a;$a;$b;$b;$a" keyTimes="$tiempos" calcMode="spline" keySplines="0 0 1 1;0.45 0 0.2 1;0 0 1 1;0.45 0 0.2 1" dur="$(dur)s" repeatCount="indefinite"/>"""

    anim_valores(attr, valores, tiempos; dur = 8.0, modo = "linear") =
        """<animate attributeName="$attr" values="$(join(valores, ";"))" keyTimes="$(join(tiempos, ";"))" dur="$(dur)s" calcMode="$modo" repeatCount="indefinite"/>"""

    "Un texto que viaja de (x0, y0) a (x1, y1)."
    texto_viajero(x0, y0, x1, y1, s; tam = 13, color = "var(--sobre)", estilo = "normal", kw...) =
        """<text x="$(f2(x0))" y="$(f2(y0))" text-anchor="middle" font-size="$tam" font-style="$estilo" fill="$color" font-family="$FUENTE_SVG">$s""" *
            anim("x", f2(x0), f2(x1); kw...) * anim("y", f2(y0), f2(y1); kw...) * "</text>"

    "Anima un morfismo de gráficas: cada vértice y cada flecha de X viaja a su imagen en Y."
    function animar_morfismo(α; dur = 6.0, ancho = 620, alto = 290)
        X, Y = α.dom, α.cod
        pX = encajar(posiciones_de(X), 6, 26, 0.4ancho, alto - 40)
        pY = encajar(posiciones_de(Y), 0.52ancho, 26, 0.46ancho, alto - 40)
        gX, gY = geo_de_flechas(X, pX), geo_de_flechas(Y, pY)
        dirigida = !haskey(X.fun, :inv)
        lado = lado_del_nombre(X, gX)
        io = IOBuffer()
        print(io, texto_svg(0.2ancho, 20, "X"; tam = 16, estilo = "italic"), texto_svg(0.75ancho, 20, "Y"; tam = 16, estilo = "italic"),
                  texto_svg(0.46ancho, 20, "α"; tam = 16, estilo = "italic", color = "var(--tinta-suave)"))
        print(io, svg_grafica(Y; pos = pY, fantasma = true))
        for v in 1:X.tam[:V]                                    # los nombres de X se quedan en su lugar de salida
            length(X.nombres) >= v && !isempty(X.nombres[v]) && print(io, etiqueta_vertice(X, v, pX[v]...; fantasma = true, lado = lado[v]))
        end
        for a in aristas_visibles(X)
            g0, g1 = gX[a], gY[α.comp[:A][a]]
            col = es_refl(X, a) ? TENUE : color_de(a)
            print(io, "<path d=\"", trazo(g0), "\" fill=\"none\" stroke=\"", col, "\" stroke-width=\"2\">", anim("d", trazo(g0), trazo(g1); dur = dur), "</path>")
            dirigida && print(io, "<path d=\"", punta(g0), "\" fill=\"", col, "\">", anim("d", punta(g0), punta(g1); dur = dur), "</path>")
        end
        for v in 1:X.tam[:V]
            (x0, y0), (x1, y1) = pX[v], pY[α.comp[:V][v]]
            print(io, nodo_svg(x0, y0; color = color_de(v), extra = "opacity=\".95\"", dentro = anim("cx", f2(x0), f2(x1); dur = dur) * anim("cy", f2(y0), f2(y1); dur = dur)),
                texto_viajero(x0, y0 + 4.5, x1, y1 + 4.5, v; dur = dur))
        end
        lienzo_svg(String(take!(io)); ancho = ancho, alto = alto, anim = true, quieto = 0.0, dice = "Animación: cada vértice y cada flecha de X viaja a su imagen en Y")
    end

    function tabla_componentes(α)
        filas = join(["<tr><th>α<sub>$o</sub></th><td>" * join(["<span class=\"mapa\">$(escapar_html(nombre_de(α.dom, o, x))) ↦ $(escapar_html(nombre_de(α.cod, o, y)))</span>" for (x, y) in enumerate(α.comp[o])], " ") * "</td></tr>"
                      for o in α.dom.esquema.objetos])
        "<table class=\"datos\">$filas</table>"
    end

    "Cómo se muestra un morfismo: animado si es de gráficas, y siempre con la tabla de sus componentes."
    function html_morfismo(α, malos = String[])
        if isempty(malos)
            inyectivo = all(allunique, values(α.comp))
            tipo = inyectivo && α.dom.tam == α.cod.tam ? "Un <i>isomorfismo</i>" : inyectivo ? "Una <i>inyección</i>" : "Un <i>morfismo</i>"
            string("""<div class="instancia"><div class="instancia-titulo">$tipo <span class="ok">✓ todos los cuadrados conmutan</span></div>""",
                es_grafica(α.dom) ? animar_morfismo(α) : "", tabla_componentes(α), "</div>")
        else
            string("""<div class="instancia"><div class="instancia-titulo">No es un morfismo <span class="mal">✗</span></div><div class="problemas"><ul>""",
                join(["<li>$(en_linea(m))</li>" for m in malos]), "</ul></div>", tabla_componentes(α), "</div>")
        end
    end

    "Galería de morfismos (se dibujan a lo más 12)."
    function html_galeria(lista)
        isempty(lista) && return """<div class="vacio">∅ — no hay ningún morfismo (la lista está vacía)</div>"""
        tarjetas = [("<div class=\"galeria-morfismo\">($k)" * (es_grafica(α.dom) ? animar_morfismo(α; ancho = 400, alto = 230) : tabla_componentes(α)) * "</div>") for (k, α) in enumerate(first(lista, 12))]
        extra = length(lista) > 12 ? " (se muestran 12)" : ""
        """<div class="contador">$(cuantos(length(lista), "morfismo", "morfismos"))$extra</div><div class="galeria-morfismos">$(join(tarjetas))</div>"""
    end

    # ═════════════ PUSHOUT ANIMADO ═════════════
    function animar_pushout(po; dur = 7.0)
        X, Y, P = po.iX.dom, po.iY.dom, po.objeto
        pX, pY = encajar(posiciones_de(X), 20, 20, 250, 260), encajar(posiciones_de(Y), 290, 20, 250, 260)
        pP = posiciones_de(P)
        gP = geo_de_flechas(P, pP)
        dirigida = !haskey(X.fun, :inv)
        en_K = Set(vcat([(1, v) for v in po.f.comp[:V]], [(2, v) for v in po.g.comp[:V]]))
        lado_P = lado_del_nombre(P, gP)
        io = IOBuffer()
        tiempos = "0;0.22;0.5;0.8;1"
        for (lado, Z, pZ, i, desfase) in ((1, X, pX, po.iX, 0), (2, Y, pY, po.iY, 5))
            gZ = geo_de_flechas(Z, pZ)
            for a in aristas_visibles(Z)
                g0, g1 = gZ[a], gP[i.comp[:A][a]]
                col = es_refl(Z, a) ? TENUE : color_de(a + desfase)
                print(io, "<path d=\"", trazo(g0), "\" fill=\"none\" stroke=\"", col, "\" stroke-width=\"2\" opacity=\".9\">",
                    anim("d", trazo(g0), trazo(g1); dur = dur, tiempos = tiempos), "</path>")
                dirigida && print(io, "<path d=\"", punta(g0), "\" fill=\"", col, "\">", anim("d", punta(g0), punta(g1); dur = dur, tiempos = tiempos), "</path>")
            end
            for v in 1:Z.tam[:V]
                (x0, y0), (x1, y1) = pZ[v], pP[i.comp[:V][v]]
                print(io, nodo_svg(x0, y0; color = color_de(v + desfase), borde = (lado, v) in en_K ? "var(--oro)" : "var(--borde-nodo)", grosor = 3, extra = "opacity=\".93\"",
                    dentro = anim("cx", f2(x0), f2(x1); dur = dur, tiempos = tiempos) * anim("cy", f2(y0), f2(y1); dur = dur, tiempos = tiempos)))
                nombre = length(Z.nombres) >= v ? Z.nombres[v] : ""
                dy = lado_P[i.comp[:V][v]] > 0 ? RV + 17 : -RV - 7
                isempty(nombre) || print(io, texto_viajero(x0, y0 + dy, x1, y1 + dy, escapar_html(nombre); tam = 14, color = TINTA, estilo = "italic", dur = dur, tiempos = tiempos))
            end
        end
        for (x, s) in ((145, "X"), (415, "Y"))
            print(io, """<text x="$x" y="302" text-anchor="middle" font-size="14" font-style="italic" fill="var(--tinta-suave)" font-family="$FUENTE_SVG">$s""", anim("opacity", 1, 0; dur = dur, tiempos = tiempos), "</text>")
        end
        print(io, """<text x="280" y="302" text-anchor="middle" font-size="14" font-style="italic" fill="var(--c3)" font-family="$FUENTE_SVG" opacity="0">P: ya están pegadas""", anim("opacity", 0, 1; dur = dur, tiempos = tiempos), "</text>")
        lienzo_svg(String(take!(io)); ancho = 560, alto = 310, anim = true, quieto = 0.62dur, dice = "Animación: X e Y se pegan por su parte común. Resultado: $(en_palabras(P))")
    end

    "Cómo se muestra un pushout."
    function html_pushout(po)
        P = po.objeto
        resumen = join(["$(P.tam[o]) en $o" for o in P.esquema.objetos], ", ")
        hay_comun = po.f.dom.tam[first(P.esquema.objetos)] + sum(values(po.f.dom.tam)) > 0
        string("""<div class="instancia"><div class="instancia-titulo">Pushout de <i>X</i> ← <i>K</i> → <i>Y</i> <span class="ok">$resumen</span></div>""",
            es_grafica(P) ? animar_pushout(po) : tabla_datos(P),
            """<div class="mini-titulo">$(hay_comun ? "Los vértices con anillo dorado vienen de la parte común <i>K</i>: por eso se funden." : "La parte común <i>K</i> está vacía: no se funde nada.")</div></div>""")
    end

    # ═════════════ REESCRITURA ANIMADA ═════════════
    function animar_reescritura(rw; dur = 9.0)
        G, H, m = rw.m.cod, rw.H, rw.m
        juntos = encajar(vcat(posiciones_de(G), posiciones_de(H)), 0, 30, 560, 280)      # el antes y el después, a la misma escala
        pG, pH = juntos[1:G.tam[:V]], juntos[G.tam[:V]+1:end]
        gG, gH = geo_de_flechas(G, pG), geo_de_flechas(H, pH)
        lado_G, lado_H = lado_del_nombre(G, gG), lado_del_nombre(H, gH)
        dirigida = !haskey(G.fun, :inv)
        borr = rw.borrados
        g_a_h(o, y) = (d = findfirst(==(y), rw.conservados[o]); d === nothing ? 0 : rw.de_D[o][d])
        nuevos_V = [h for h in 1:H.tam[:V] if !(h in rw.de_D[:V])]
        nuevos_A = [h for h in aristas_visibles(H) if !(h in rw.de_D[:A])]
        io = IOBuffer()
        T = "0;0.12;0.3;0.42;0.55;0.67;0.92;1"
        aparece(; de_inicio) = anim_valores("opacity", de_inicio ? (1, 1, 1, 0, 0, 0, 0, 1) : (0, 0, 0, 0, 0, 1, 1, 0), split(T, ";"); dur = dur)
        for (k, txt) in enumerate(["1. Encontrar la coincidencia", "2. Borrar (complemento del pushout)", "3. Pegar lo nuevo (pushout)"])
            vals = k == 1 ? "1;1;1;0;0;0;0;1" : k == 2 ? "0;0;0;1;0;0;0;0" : "0;0;0;0;1;1;1;0"
            print(io, """<text x="280" y="20" text-anchor="middle" font-size="15" font-style="italic" fill="$TINTA" font-family="$FUENTE_SVG" opacity="0">$txt<animate attributeName="opacity" values="$vals" keyTimes="$T" dur="$(dur)s" repeatCount="indefinite"/></text>""")
        end
        for v in Set(m.comp[:V])
            print(io, nodo_svg(pG[v]...; r = 22, color = "var(--halo)", borde = "none", extra = "opacity=\"0\"",
                dentro = anim_valores("opacity", (0, 0.6, 0.6, 0, 0, 0, 0, 0), split(T, ";"); dur = dur)))
        end
        for a in aristas_visibles(G)
            col = es_refl(G, a) ? TENUE : TINTA
            if a in borr[:A]
                op = aparece(de_inicio = true)
                print(io, "<path d=\"", trazo(gG[a]), "\" fill=\"none\" stroke=\"var(--c1)\" stroke-width=\"2.2\">", op, "</path>")
                dirigida && print(io, "<path d=\"", punta(gG[a]), "\" fill=\"var(--c1)\">", op, "</path>")
            else
                h = g_a_h(:A, a)
                tiempos = "0;0.42;0.55;0.92;1"
                print(io, "<path d=\"", trazo(gG[a]), "\" fill=\"none\" stroke=\"", col, "\" stroke-width=\"1.9\">", anim("d", trazo(gG[a]), trazo(gH[h]); dur = dur, tiempos = tiempos), "</path>")
                dirigida && print(io, "<path d=\"", punta(gG[a]), "\" fill=\"", col, "\">", anim("d", punta(gG[a]), punta(gH[h]); dur = dur, tiempos = tiempos), "</path>")
            end
        end
        for h in nuevos_A
            op = aparece(de_inicio = false)
            print(io, "<path d=\"", trazo(gH[h]), "\" fill=\"none\" stroke=\"var(--c3)\" stroke-width=\"2.3\" opacity=\"0\">", op, "</path>")
            dirigida && print(io, "<path d=\"", punta(gH[h]), "\" fill=\"var(--c3)\" opacity=\"0\">", op, "</path>")
        end
        for v in 1:G.tam[:V]
            x, y = pG[v]
            if v in borr[:V]                                    # lo borrado se desvanece con todo y su rótulo
                print(io, "<g>", aparece(de_inicio = true), nodo_svg(x, y; color = "var(--c1)"), etiqueta_vertice(G, v, x, y; lado = lado_G[v]), "</g>")
            else
                print(io, nodo_svg(x, y; color = color_de(v)), etiqueta_vertice(G, v, x, y; lado = lado_G[v]))
            end
        end
        for h in nuevos_V
            print(io, "<g opacity=\"0\">", aparece(de_inicio = false), nodo_svg(pH[h]...; color = "var(--c3)"),
                texto_svg(pH[h][1], pH[h][2] + 5, "+"; tam = 16, color = "var(--sobre)"), "</g>")
        end
        lienzo_svg(String(take!(io)); ancho = 560, alto = 320, anim = true, quieto = 0.8dur, dice = "Animación de la reescritura. Antes: $(en_palabras(G)). Después: $(en_palabras(H))")
    end

    "Cómo se muestra una reescritura."
    function html_reescritura(rw)
        nb = sum(length(v) for v in values(rw.borrados))
        G, H = rw.m.cod, rw.H
        borrado = nb == 0 ? "No se borró nada" : nb == 1 ? "Se borró 1 elemento" : "Se borraron $nb elementos"
        string("""<div class="instancia"><div class="instancia-titulo">Reescritura de doble pushout <span class="ok">✓ se cumplen las condiciones de pegado</span></div>""",
            es_grafica(H) ? animar_reescritura(rw) :
                "<details class=\"plegable\"><summary>Ver todos los datos, antes y después</summary><div class=\"lado-a-lado\"><div><div class=\"mini-titulo\">Antes (<i>G</i>)</div>$(tabla_datos(G))</div><div><div class=\"mini-titulo\">Después (<i>H</i>)</div>$(tabla_datos(H))</div></div></details>",
            """<div class="mini-titulo">$(es_grafica(H) ? "En rojo lo que se borra, en verde lo que se agrega. " : "")$borrado. Resultado: """ *
            join(["$(H.tam[o]) en $o" for o in H.esquema.objetos], ", ") * ".</div></div>")
    end

    """
    Por qué no se puede aplicar la regla, en un dibujo: en rojo lo que se borraría, punteadas las flechas
    que quedarían colgando y, en morado, los vértices donde la coincidencia junta de más.
    """
    function dibujar_falla(f)
        L, G, m = f.m.dom, f.m.cod, f.m
        pG = encajar(posiciones_de(G), 0, 6, 520, 190)
        gG = geo_de_flechas(G, pG)
        lado = lado_del_nombre(G, gG)
        dirigida = !haskey(G.fun, :inv)
        borrV, borrA = f.borrados[:V], f.borrados[:A]
        se_borra(x) = !(x in f.regla.l.comp[:V])
        choca(v) = (xs = findall(==(v), m.comp[:V]); length(xs) > 1 && any(se_borra, xs) ? xs : Int[])
        io = IOBuffer()
        for v in Set(m.comp[:V])
            print(io, nodo_svg(pG[v]...; r = 22, color = "var(--halo)", borde = "none", extra = "opacity=\".55\""))
        end
        for a in aristas_visibles(G)
            cuelga = !(a in borrA) && (G.fun[:src][a] in borrV || G.fun[:tgt][a] in borrV)
            col = a in borrA || cuelga ? "var(--c1)" : TINTA
            print(io, "<path d=\"", trazo(gG[a]), "\" fill=\"none\" stroke=\"", col, "\" stroke-width=\"2\"", cuelga ? " stroke-dasharray=\"5 4\">" * anim_valores("opacity", (1, 0.25, 1), (0, 0.5, 1); dur = 2.4) : ">", "</path>")
            dirigida && print(io, "<path d=\"", punta(gG[a]), "\" fill=\"", col, "\"/>")
        end
        for v in 1:G.tam[:V]
            x, y = pG[v]
            borrado, juntos = v in borrV, choca(v)
            print(io, borrado ? nodo_svg(x, y; color = "var(--main-bg-color, white)", borde = "var(--c1)", extra = "stroke-dasharray=\"3 2.5\"") : nodo_svg(x, y; color = color_de(v)))
            nombre = length(G.nombres) >= v ? G.nombres[v] : ""
            print(io, borrado && isempty(nombre) ? texto_svg(x, y + 4.5, v; tam = 13, color = "var(--c1)") : etiqueta_vertice(G, v, x, y; lado = lado[v]))
            isempty(juntos) || print(io, nodo_svg(x, y; r = 26, color = "none", borde = "var(--c4)", grosor = 1.8),
                texto_svg(x, y + (lado[v] > 0 ? 44 : -34), "aquí caen $(join(juntos, " y ")) de L"; tam = 13, estilo = "italic", color = "var(--c4)"))
        end
        lienzo_svg(String(take!(io)); ancho = 520, alto = 205, anim = true, dice = "La regla no se puede aplicar: $(en_palabras(G)), con las flechas colgantes punteadas")
    end

    "Cómo se muestra una regla que no se puede aplicar: el dibujo y las razones."
    function html_falla(f)
        string("""<div class="falla"><b>La regla no se puede aplicar con esta coincidencia:</b> no existe el complemento del pushout.""",
            es_grafica(f.m.cod) ? dibujar_falla(f) : "", "<ul>",
            join(["<li>$(en_linea(p))</li>" for p in f.problemas]),
            "</ul><i>No es un caso especial programado a mano: por el Teorema 7.4, el complemento existe exactamente cuando se cumplen las dos condiciones de pegado.</i></div>")
    end

    "Cómo se muestra una comprobación: una fila por ley, con sus casos y sus fallas."
    function html_comprobacion(c)
        filas = join(["<tr><td class=\"$(f[3] == 0 ? "ok" : "mal")\">$(f[3] == 0 ? "✓" : "✗")</td><td>$(en_linea(f[1]))</td><td class=\"num\">$(cuantos(f[2], "caso", "casos"))$(f[3] > 0 ? " · $(cuantos(f[3], "falla", "fallas"))" : "")</td></tr>" for f in c.filas])
        """<div class="comprobacion"><div class="comp-titulo">Comprobación: $(en_linea(c.titulo))</div><table>$filas</table></div>"""
    end
end;

# ╔═╡ 0ddb5b22-b14f-5f2a-9da7-b1765640788d
begin
    "Una flecha generadora del esquema, `nombre : dom → cod` (una «flecha gorda»)."
    struct Flecha
        nombre::Symbol
        dom::Symbol
        cod::Symbol
    end

    "Una ecuación entre dos caminos que salen del mismo `objeto` (se leen en orden diagramático)."
    struct Ecuacion
        objeto::Symbol
        izq::Vector{Symbol}
        der::Vector{Symbol}
    end

    "Un esquema (Definición 3.1): objetos, flechas generadoras y ecuaciones."
    struct Esquema
        nombre::String
        objetos::Vector{Symbol}
        flechas::Vector{Flecha}
        ecuaciones::Vector{Ecuacion}
    end

    # Así se muestra un esquema en el cuaderno (el dibujo está en «Detrás del telón»)
    Base.show(io::IO, ::MIME"text/html", S::Esquema) = print(io, html_esquema(S))

    # El plano de TODAS las gráficas dirigidas: dos objetos y dos flechas, sin ecuaciones.
    GRAFICA = Esquema("gráficas dirigidas", [:A, :V],
        [Flecha(:src, :A, :V), Flecha(:tgt, :A, :V)], Ecuacion[])
end

# ╔═╡ 92c458c2-e82b-57e3-83f8-58abcd701b64
begin
    # refl ⨟ src = id_V  y  refl ⨟ tgt = id_V
    REFLEXIVA = Esquema("gráficas reflexivas", [:A, :V],
        [Flecha(:src, :A, :V), Flecha(:tgt, :A, :V), Flecha(:refl, :V, :A)],
        [Ecuacion(:V, [:refl, :src], Symbol[]), Ecuacion(:V, [:refl, :tgt], Symbol[])])

    # inv ⨟ tgt = src,  inv ⨟ src = tgt  e  inv ⨟ inv = id_A
    SIMETRICA = Esquema("gráficas simétricas", [:A, :V],
        [Flecha(:src, :A, :V), Flecha(:tgt, :A, :V), Flecha(:inv, :A, :A)],
        [Ecuacion(:A, [:inv, :tgt], [:src]), Ecuacion(:A, [:inv, :src], [:tgt]), Ecuacion(:A, [:inv, :inv], Symbol[])])
end;

# ╔═╡ 4d9739c7-234f-5f8f-ace1-5f40807ddeea
REFLEXIVA

# ╔═╡ c8a8f115-c283-5b78-ab7a-31c7fffd7261
SIMETRICA

# ╔═╡ 4378c5d6-3b5a-5dcf-b959-681eaf1712cf
CUBO = Esquema("cajas", [:Cara, :Arista, :Vertice],
    [Flecha(:arriba, :Cara, :Arista), Flecha(:derecha, :Cara, :Arista), Flecha(:abajo, :Cara, :Arista),
     Flecha(:izquierda, :Cara, :Arista), Flecha(:src, :Arista, :Vertice), Flecha(:tgt, :Arista, :Vertice)], Ecuacion[])

# ╔═╡ fd41011e-76d0-570d-ae45-c4c8c2e8ebb6
begin
    """
    Una instancia de un esquema (Definición 3.2): el conjunto {1,…,n} para cada objeto
    y una función (un vector de enteros) para cada flecha. `pos` y `nombres` solo dibujan.
    """
    struct Instancia
        esquema::Esquema
        tam::Dict{Symbol,Int}             # c ↦ |X(c)|
        fun::Dict{Symbol,Vector{Int}}     # f ↦ X(f) como vector
        pos::Vector{Tuple{Float64,Float64}}
        nombres::Vector{String}
    end

    function instancia(S::Esquema; pos = Tuple{Float64,Float64}[], nombres = String[], datos...)
        tam = Dict{Symbol,Int}(o => Int(datos[o]) for o in S.objetos)
        fun = Dict{Symbol,Vector{Int}}(f.nombre => collect(Int, datos[f.nombre]) for f in S.flechas)
        Instancia(S, tam, fun, [(Float64(p[1]), Float64(p[2])) for p in pos], collect(String, nombres))
    end

    "Sigue un camino de flechas (en orden diagramático) a partir del elemento `i`."
    aplicar(X::Instancia, camino::Vector{Symbol}, i::Int) = foldl((x, f) -> X.fun[f][x], camino; init = i)

    "Todo lo que impide que `X` sea una instancia de su esquema (vacío = es una instancia)."
    function errores(X::Instancia)
        S, malos = X.esquema, String[]
        # 1. cada X(f) es una FUNCIÓN X(dom) → X(cod)
        for f in S.flechas
            v = X.fun[f.nombre]
            length(v) == X.tam[f.dom] ||
                push!(malos, "`$(f.nombre)` debe tener $(X.tam[f.dom]) valores (uno por elemento de $(f.dom)) y tiene $(length(v)).")
            for (x, y) in enumerate(v)
                1 <= y <= X.tam[f.cod] ||
                    push!(malos, "`$(f.nombre)($x) = $y` no existe: $(f.cod) solo tiene $(X.tam[f.cod]) elementos (¡flecha colgante!).")
            end
        end
        isempty(malos) || return malos
        # 2. se cumplen las ecuaciones (cap. 4)
        for e in S.ecuaciones, i in 1:X.tam[e.objeto]
            a, b = aplicar(X, e.izq, i), aplicar(X, e.der, i)
            a == b || push!(malos, "La ecuación `$(texto_camino(e.izq, e.objeto)) = $(texto_camino(e.der, e.objeto))` falla en el elemento $i de $(e.objeto): un camino llega a $a y el otro a $b.")
        end
        malos
    end
    es_valida(X::Instancia) = isempty(errores(X))

    # Así se muestra una instancia: su dibujo y la tabla de sus datos (o la lista de sus errores)
    Base.show(io::IO, ::MIME"text/html", X::Instancia) = print(io, html_instancia(X, errores(X)))
end;

# ╔═╡ 9e580ac2-fc9d-554a-b288-7527de526ad0
instancia(REFLEXIVA; V = 2, A = 3, src = [1, 1, 2], tgt = [2, 1, 2], refl = [1, 3])

# ╔═╡ 2d210bda-1d29-5bd3-998f-6c2c5e0a9dab
begin
    # c₀, c₁, c₂ : T → A (caras de un triángulo) y src, tgt : A → V.
    # Identidades simpliciales: c₁⨟tgt = c₀⨟tgt,  c₂⨟tgt = c₀⨟src,  c₂⨟src = c₁⨟src
    SIMPLICIAL = Esquema("conjuntos semisimpliciales de dimensión 2", [:T, :A, :V],
        [Flecha(:c0, :T, :A), Flecha(:c1, :T, :A), Flecha(:c2, :T, :A), Flecha(:src, :A, :V), Flecha(:tgt, :A, :V)],
        [Ecuacion(:T, [:c1, :tgt], [:c0, :tgt]), Ecuacion(:T, [:c2, :tgt], [:c0, :src]), Ecuacion(:T, [:c2, :src], [:c1, :src])])
    # Un triángulo con vértices 1, 2, 3 y aristas 1→2, 2→3, 1→3
    triangulo_relleno = instancia(SIMPLICIAL; T = 1, A = 3, V = 3, c0 = [2], c1 = [3], c2 = [1],
        src = [1, 2, 1], tgt = [2, 3, 3], pos = [(150, 220), (260, 60), (370, 220)])
end;

# ╔═╡ 7bd29d50-3129-5726-880c-d90b359b592a
juntar(SIMPLICIAL, triangulo_relleno)

# ╔═╡ 18e42f55-7d12-532c-9746-ded6e0153d02
begin
    PETRI = Esquema("redes de Petri", [:S, :T, :I, :O],
        [Flecha(:is, :I, :S), Flecha(:it, :I, :T), Flecha(:os, :O, :S), Flecha(:ot, :O, :T)], Ecuacion[])
    # lugares: 1 = S, 2 = I, 3 = R;  transiciones: 1 = infección, 2 = recuperación
    sir = instancia(PETRI; S = 3, T = 2, I = 3, O = 3, is = [1, 2, 2], it = [1, 1, 2], os = [2, 2, 3], ot = [1, 1, 2],
        nombres = ["S", "I", "R", "infección", "recuperación"], pos = [(40, 90), (260, 90), (480, 90), (150, 90), (370, 90)])
end;

# ╔═╡ 03a32d68-781d-5027-8bd0-66db3067a4a5
juntar(PETRI, sir)

# ╔═╡ eb6e48b0-1f08-5e8b-b3c1-58674df893e0
begin
    "Un morfismo de instancias (Definición 5.3): una función `comp[c] : X(c) → Y(c)` por objeto."
    struct Morfismo
        dom::Instancia
        cod::Instancia
        comp::Dict{Symbol,Vector{Int}}
    end
    morfismo(X::Instancia, Y::Instancia; comps...) =
        Morfismo(X, Y, Dict{Symbol,Vector{Int}}(o => collect(Int, comps[o]) for o in X.esquema.objetos))
    Base.:(==)(α::Morfismo, β::Morfismo) = α.comp == β.comp
    # iguales ⇒ mismo `hash` (lo usan `unique` y `Set`)
    Base.hash(α::Morfismo, h::UInt) = hash(α.comp, h)

    "Los cuadrados de naturalidad que NO conmutan (vacío si `α` es un morfismo)."
    function fallas_naturalidad(α::Morfismo)
        X, Y, S = α.dom, α.cod, α.dom.esquema
        malos = String[]
        for o in S.objetos
            c = α.comp[o]
            (length(c) == X.tam[o] && all(1 .<= c .<= Y.tam[o])) ||
                return ["La componente de $o no es una función de $(X.tam[o]) elementos en $(Y.tam[o])."]
        end
        for f in S.flechas, x in 1:X.tam[f.dom]
            # primero f en X, luego α   (ruta de arriba)
            arriba = α.comp[f.cod][X.fun[f.nombre][x]]
            # primero α, luego f en Y   (ruta de abajo)
            abajo  = Y.fun[f.nombre][α.comp[f.dom][x]]
            arriba == abajo ||
                push!(malos, "El cuadrado de `$(f.nombre)` no conmuta en el elemento $x de $(f.dom): la ruta de arriba llega a $arriba y la de abajo a $abajo.")
        end
        malos
    end
    es_morfismo(α::Morfismo) = isempty(fallas_naturalidad(α))

    "Composición en orden diagramático: primero `α`, luego `β`; en cada objeto, `β_c ∘ α_c`."
    componer(α::Morfismo, β::Morfismo) =
        Morfismo(α.dom, β.cod, Dict{Symbol,Vector{Int}}(o => β.comp[o][α.comp[o]] for o in α.dom.esquema.objetos))
    "El morfismo «sé como eres»: la identidad."
    identidad(X::Instancia) = Morfismo(X, X, Dict{Symbol,Vector{Int}}(o => collect(1:X.tam[o]) for o in X.esquema.objetos))
    es_inyectivo(α::Morfismo) = all(allunique(α.comp[o]) for o in α.dom.esquema.objetos)
    es_isomorfismo(α::Morfismo) = all(allunique(α.comp[o]) && α.dom.tam[o] == α.cod.tam[o] for o in α.dom.esquema.objetos)

    # Así se muestra un morfismo (animado) y una lista de morfismos (una galería)
    Base.show(io::IO, ::MIME"text/html", α::Morfismo) = print(io, html_morfismo(α, fallas_naturalidad(α)))
    Base.show(io::IO, ::MIME"text/html", lista::AbstractVector{Morfismo}) = print(io, html_galeria(lista))
end;

# ╔═╡ 59a66855-7549-5f66-a792-c62318d47dd9
"""
    simular_en_grafica(G, x₀, regla, pasos)

Definición 2.1 hecha código. En cada paso, el vértice `v` calcula su nuevo estado con
`regla(v, x[v], entradas)`, donde `entradas` son los estados de los orígenes de las
flechas que llegan a `v` (las «tuberías» de información). Devuelve la historia completa.
"""
function simular_en_grafica(G, x₀::Vector, regla, pasos::Int)
    historia = [copy(x₀)]
    for _ in 1:pasos
        x = historia[end]
        entradas(v) = [x[G.fun[:src][a]] for a in 1:G.tam[:A] if G.fun[:tgt][a] == v]
        push!(historia, [regla(v, x[v], entradas(v)) for v in 1:G.tam[:V]])
    end
    historia
end;

# ╔═╡ 638a62d4-04be-5660-8015-acae7b8acd2e
"Definición 2.2 con el método de Euler: x(t + h) = x(t) + h·F(v, x, entradas)."
function simular_continuo(G, x₀::Vector{Float64}, F, h::Float64, pasos::Int)
    paso_euler(v, x, entradas) = x + h * F(v, x, entradas)
    simular_en_grafica(G, x₀, paso_euler, pasos)
end;

# ╔═╡ a3c4f5f4-0a4b-5738-8665-664209489d14
"""
    morfismos_ingenuos(X, Y)

Fuerza bruta pura: recorre TODAS las parejas (función de vértices, función de flechas)
y se queda con las que hacen conmutar los cuadrados. Es la definición, literalmente.
"""
function morfismos_ingenuos(X::Instancia, Y::Instancia)
    encontrados = Morfismo[]
    for αV in Iterators.product(fill(1:Y.tam[:V], X.tam[:V])...),
        αA in Iterators.product(fill(1:Y.tam[:A], X.tam[:A])...)
        α = morfismo(X, Y; V = collect(Int, αV), A = collect(Int, αA))
        es_morfismo(α) && push!(encontrados, α)
    end
    encontrados
end;

# ╔═╡ a08c4636-849b-579d-99b0-30165e4c0c5c
begin
    # Preguntas y visores que se resuelven EN EL NAVEGADOR: no usan `@bind` ni esperan a Julia,
    # así que funcionan igual en Pluto que en la versión en línea.

    veredicto(bien, mal) = """<div class="veredicto" aria-live="polite"><div class="r-bien" hidden>$(html_de(aviso("correct", "Correcto", bien)))</div><div class="r-mal" hidden>$(html_de(aviso("danger", "Todavía no", mal)))</div></div>"""

    """
        pregunta(opciones, correcta; bien, mal)

    Una pregunta de opción múltiple que se corrige sola. `bien` explica la respuesta; `mal` da una pista.
    """
    function pregunta(lista, correcta; bien, mal)
        correcta in lista || error("La respuesta correcta debe estar entre las opciones.")
        grupo = "p" * string(rand(UInt32); base = 16)
        items = join(["""<label class="opc"><input type="radio" name="$grupo" value="$(o == correcta ? 1 : 0)"><span>$(en_linea(o))</span></label>""" for o in lista])
        clase = all(length(string(o)) <= 26 for o in lista) ? "opciones fila" : "opciones"
        HTML("""<div class="pregunta"><div class="$clase" role="radiogroup">$items</div>$(veredicto(bien, mal))<script>
            const raiz = currentScript.parentElement;
            raiz.addEventListener('change', e => {
                const ok = e.target.value === '1';
                raiz.querySelector('.r-bien').hidden = !ok;
                raiz.querySelector('.r-mal').hidden = ok;
                raiz.dispatchEvent(new CustomEvent('corregida', { bubbles: true, detail: ok }));
            });
        </script></div>""")
    end

    """
        respuesta(soluciones...; campos, bien, mal, pares = false)

    Una o más casillas para escribir un número o una lista de números (`2, 1`), con corrección automática.
    Con `pares = true` se acepta el mismo conjunto de parejas en otro orden (las mismas flechas, renumeradas).
    """
    function respuesta(soluciones...; campos = ["Tu respuesta:" for _ in soluciones], pares = false, bien, mal)
        sol = "[" * join(["[" * join(vcat(s), ",") * "]" for s in soluciones], ",") * "]"
        casilla(c, s) = """<label class="casilla"><span>$(en_linea(c))</span> <input type="text" autocomplete="off" size="$(s isa Number ? 5 : 3length(s) + 2)" placeholder="$(s isa Number ? "?" : join(fill("?", length(s)), ", "))"></label>"""
        HTML("""<div class="pregunta" data-sol="$sol" data-pares="$(pares ? 1 : 0)"><div class="casillas">$(join(casilla.(campos, soluciones)))<button type="button">Comprobar</button></div>$(veredicto(bien, mal))<script>
            const raiz = currentScript.parentElement;
            const sol = JSON.parse(raiz.dataset.sol), campos = Array.from(raiz.querySelectorAll('input'));
            const leer = c => (c.value.match(/-?[0-9]+/g) || []).map(Number);
            const igual = (a, b) => JSON.stringify(a) === JSON.stringify(b);
            const flechas = r => r[0].map((_, k) => r.map(v => v[k]).join('>')).sort();
            function corregir() {
                const r = campos.map(leer);
                if (r.some(v => v.length === 0)) return;
                const ok = igual(r, sol) || (raiz.dataset.pares === '1' && r.every(v => v.length === r[0].length) && igual(flechas(r), flechas(sol)));
                raiz.querySelector('.r-bien').hidden = !ok;
                raiz.querySelector('.r-mal').hidden = ok;
            }
            raiz.querySelector('button').addEventListener('click', corregir);
            campos.forEach(c => c.addEventListener('keydown', e => { if (e.key === 'Enter') { e.preventDefault(); corregir(); } }));
        </script></div>""")
    end

    """
        cuadros(f, valores; etiqueta, inicio, nombre = string)

    Un deslizador que cambia de cuadro: `f(v)` se calcula una sola vez para cada valor y el navegador
    muestra uno a la vez. Se usa con `do`: `cuadros(1:3; etiqueta = "vértice") do v … end`.
    """
    function cuadros(f, valores; etiqueta = "", inicio = first(valores), nombre = string)
        vs = collect(valores)
        k0 = something(findfirst(==(inicio), vs), 1)
        hojas = join(["""<div class="cuadro"$(k == k0 ? "" : " hidden")>$(html_de(f(v)))</div>""" for (k, v) in enumerate(vs)])
        nombres = join(["<li>$(en_linea(nombre(v)))</li>" for v in vs])
        HTML("""<div class="cuadros"><div class="mando"><label><b>$(en_linea(etiqueta))</b> <input type="range" min="1" max="$(length(vs))" value="$k0"></label>
            <button type="button" data-paso="-1" aria-label="Anterior">‹</button><button type="button" data-paso="1" aria-label="Siguiente">›</button><output></output><ul hidden>$nombres</ul></div>$hojas<script>
            const raiz = currentScript.parentElement, barra = raiz.querySelector('input[type=range]'), salida = raiz.querySelector('output');
            const nombres = Array.from(raiz.querySelectorAll('.mando li')).map(x => x.innerHTML), hojas = Array.from(raiz.children).filter(h => h.classList.contains('cuadro'));
            const botones = raiz.querySelectorAll('button[data-paso]');
            function ir(k) {
                k = Math.max(1, Math.min(hojas.length, k));
                barra.value = k; salida.innerHTML = nombres[k - 1];
                hojas.forEach((h, i) => { h.hidden = i !== k - 1; });
                botones[0].disabled = k === 1; botones[1].disabled = k === hojas.length;
            }
            barra.addEventListener('input', () => ir(barra.valueAsNumber));
            botones.forEach(b => b.addEventListener('click', () => ir(barra.valueAsNumber + Number(b.dataset.paso))));
            ir(barra.valueAsNumber);
        </script></div>""")
    end

    """
        examen(enunciado => pregunta(…), …)

    Varias preguntas numeradas con un marcador que cuenta cuántas llevas bien.
    """
    function examen(pares...)
        items = join(["<li>$(html_de(Markdown.parse(enunciado)))$(html_de(p))</li>" for (enunciado, p) in pares])
        HTML("""<div class="examen"><ol>$items</ol><div class="marcador" aria-live="polite"></div><script>
            const raiz = currentScript.parentElement, marcador = raiz.querySelector('.marcador');
            const bien = new Map(), total = raiz.querySelectorAll('.pregunta').length;
            function pintar() {
                const n = Array.from(bien.values()).filter(x => x).length;
                marcador.textContent = n === total ? n + ' de ' + total + '. ¡Ya piensas en relaciones!' : 'Llevas ' + n + ' de ' + total;
            }
            raiz.addEventListener('corregida', e => { bien.set(e.target, e.detail); pintar(); });
            pintar();
        </script></div>""")
    end

    "Tapa un resultado para que primero pienses tú: aparece al hacer clic."
    revelar(x; titulo = "Piensa tu respuesta y haz clic para ver lo que calcula Julia") = plegable(titulo, x)
    revelar(x::NamedTuple; kw...) = revelar(HTML("<table class=\"datos\">" * join(["<tr><th>$(replace(string(k), "_" => " "))</th><td>$(v isa Integer ? miles(v) : v)</td></tr>" for (k, v) in pairs(x)]) * "</table>"); kw...)
end;

# ╔═╡ 9c92e501-b269-55af-84bb-1ac4057113ce
respuesta([2, 1], [1, 2]; campos = ["**(a)** `src` =", "`tgt` ="], pares = true,
    bien = "La flecha 1 sube, de 2 a 1; la flecha 2 baja, de 1 a 2.",
    mal = "La entrada ``k`` de `src` es el vértice de donde **sale** la flecha ``k``; la de `tgt`, a donde **llega**.")

# ╔═╡ ee6057ec-f3ad-5a56-bee1-41c5e568b752
respuesta([1, 4, 5], [2, 3, 6]; campos = ["**(b)** `src` =", "`tgt` ="], pares = true,
    bien = "Tres flechas, tres entradas en cada vector. Seis vértices no obligan a tener seis flechas.",
    mal = "Hay tres flechas, así que cada vector tiene tres entradas. Ojo con la flecha 2: ¿sale de 3 o de 4?")

# ╔═╡ e4330943-2686-5123-aca7-fb97a6e82fa0
pregunta(["Porque la computadora revisa los datos antes de guardarlos",
          "Porque una función le da a cada flecha exactamente un origen y un destino",
          "Porque las gráficas pequeñas nunca tienen problemas"],
    "Porque una función le da a cada flecha exactamente un origen y un destino";
    bien = "Es la Proposición 1.2: la garantía viene de la **definición** de función, no de una revisión adicional.",
    mal = "Piensa en qué le exige la definición de *función* a cada elemento de su dominio.")

# ╔═╡ b0ae4dd8-4998-5d4d-9790-764656a8080c
respuesta(3; bien = "En un ciclo de ``n`` focos la luz tarda ``n`` pasos en dar la vuelta, pero este estado inicial es **simétrico**: girarlo medio ciclo lo deja igual, así que ya se repite a los 3 pasos. El periodo siempre divide a ``n``.",
    mal = "En cada paso todas las luces avanzan un lugar. ¿Cuántos lugares hay que girar el dibujo para que el 1 caiga donde estaba el 4 y el 4 donde estaba el 1?")

# ╔═╡ 4ac29d91-34d9-5289-9e2b-2efc25b0cb33
respuesta(81; bien = "Hay que elegir **dos** funciones de ``\\{1,2\\}`` en ``\\{1,2,3\\}``, y cada una se puede elegir de ``3^2 = 9`` maneras: ``9 \\cdot 9 = 81``. En general son ``|V|^{2|A|}``.",
    mal = "Llenar el formulario es elegir dos funciones, `src` y `tgt`. ¿Cuántas funciones hay de un conjunto de 2 elementos en uno de 3?")

# ╔═╡ 7680cd5f-b9b4-55f2-8d78-9e539841c742
respuesta([3, 4, 5]; campos = ["`refl` ="],
    bien = "Cada vértice apunta a su propio lazo: las dos ecuaciones se cumplen.",
    mal = "`refl` tiene una entrada por **vértice** (son tres), y la entrada ``v`` es la flecha que va de ``v`` a ``v``.")

# ╔═╡ e08c6eee-614d-5c7f-9677-794437e9cbb7
respuesta(3, 12; campos = ["Rompecabezas 1:", "Rompecabezas 2:"],
    bien = "Para el primero el libro dice «en tres orientaciones». Para el segundo escribe «¿Doce?», así, con signo de interrogación. Sí son doce; más abajo está la razón.",
    mal = "Una vez que decides a dónde va el vértice 1, lo demás queda obligado. En la figura 5.3, ¿cuántos triángulos dirigidos hay? (Cuenta también el del centro.)")

# ╔═╡ 02abc644-f9b8-5054-889b-69557182778b
respuesta(3; bien = "Tres en total, como dice el libro: dos inyecciones y una manera de colapsar todo en el vértice que tiene lazo.",
    mal = "Hay dos inyecciones: decide a dónde va el vértice 1. Pero un morfismo también puede **juntar** los dos vértices, si encuentra un lazo.")

# ╔═╡ e2578f3c-2f15-529b-a811-ee719670dab8
pregunta(["0 y 3", "3 y 0", "6 y 6", "2 y 3"], "0 y 3";
    bien = "Un morfismo manda un ciclo de 3 pasos a un camino cerrado de 3 pasos, y el hexágono no tiene ninguno: el libro lo llama *pregunta tramposa*. Al revés, el hexágono se **enrolla dos veces** sobre el triángulo, en 3 posiciones.",
    mal = "Sigue las flechas: una vuelta al triángulo son 3 pasos. ¿Hay un camino cerrado de 3 pasos en el hexágono?")

# ╔═╡ ee20f562-661d-522a-8cb1-b72122fdb98a
respuesta(5; bien = "Cinco, como en el libro: tres inyecciones y dos que colapsan todo en un lazo.",
    mal = "El lazo de la hoja solo puede ir a un lazo, así que el vértice 1 va al centro o a la punta con lazo. En cada caso, ¿a cuántas flechas puede ir la otra flecha?")

# ╔═╡ 2f97998b-c0d7-5dd7-ba87-13124442c534
respuesta(7; bien = "Siete, como en el libro: tres inyecciones y cuatro que mandan la flecha a un lazo especial, uno por cada vértice de la estrella.",
    mal = "Ahora la flecha de la hoja puede ir a **cualquier** flecha de la estrella, incluidos los lazos especiales. ¿Cuántas flechas hay en total?")

# ╔═╡ d3608e32-7107-570a-9829-1a802803f6e9
pregunta(["1", "2", "3", "Infinitas"], "1";
    bien = "Solo `refl`. Caminos como `refl ⨟ src ⨟ refl` se simplifican a `refl` con las ecuaciones. En Pluto puedes comprobarlo con `hom_esquema(REFLEXIVA, :V, :A)`.",
    mal = "Escribe los caminos que van de ``V`` a ``A`` y simplifícalos con las ecuaciones ``\\operatorname{refl} \\mathbin{⨟} \\operatorname{src} = \\mathrm{id}_V`` y ``\\operatorname{refl} \\mathbin{⨟} \\operatorname{tgt} = \\mathrm{id}_V``. ¿Cuáles sobreviven?")

# ╔═╡ c080a283-0909-5858-aeb3-4a434f2c2329
respuesta(5; bien = "Sin traslape no se identifica nada: el pushout es la **unión disjunta**, ``3 + 2 = 5``. ¡Sumar números es pegar gráficas sin aristas!",
    mal = "Si el traslape está vacío, ¿hay algo que identificar entre las dos gráficas?")

# ╔═╡ 59569bcf-c486-5eee-ada1-9188add44ea2
respuesta(12; bien = "Doce, como dice el código del libro. Su explicación: el camino puede empezar en cualquiera de los 3 vértices, ir en dos direcciones, y cada arista se puede recorrer en dos sentidos, ``3 \\times 2 \\times 2``. Abajo hay una cuenta más sencilla.",
    mal = "Las coincidencias no tienen que ser inyectivas: el camino también puede **doblarse** sobre una sola arista. Decide primero a dónde va el vértice de en medio.")

# ╔═╡ 436e7dd0-2c61-58e6-8c6c-6d0d559115da
respuesta(1, 0; campos = ["Sin tapa, `χ` =", "sin tapa ni fondo, `χ` ="],
    bien = "Sin tapa queda un disco, ``\\chi = 1``, **igual** que con la tapa abierta: colgar de una bisagra no cambia la topología. Sin tapa ni fondo queda un cilindro, ``\\chi = 0``.",
    mal = "Al arrancar una cara no se borra ninguna arista ni ningún vértice: ¿qué le pasa a ``V - A + C``?")

# ╔═╡ 9f1614aa-08e2-5039-91bd-b5235ae65006
respuesta(40; campos = ["Porcentaje de susceptibles:"],
    bien = "``\\dot I = R_0 S I - I = (R_0 S - 1)\\, I`` vale cero justo cuando ``S = 1/R_0 = 0.4``. Antes de ese momento los infectados aumentan; después disminuyen, aunque todavía queden susceptibles.",
    mal = "En el punto más alto de la curva, ``\\dot I = 0``. Escribe ``\\dot I = R_0 S I - I`` y saca ``I`` como factor común.")

# ╔═╡ 090ca995-4593-5a7a-a6a4-518fe7bebf74
examen(
    "**Capítulo 1.** ¿Por qué una gráfica guardada como datos no puede tener flechas colgantes?" => pregunta(
        ["Porque `src` y `tgt` son funciones", "Porque Julia borra las flechas rotas", "Porque los vértices están numerados"],
        "Porque `src` y `tgt` son funciones";
        bien = "Una función le asigna a **cada** flecha un origen y un destino que existen. No hay nada que vigilar.",
        mal = "Piensa qué significa que `src` sea una función del conjunto de flechas al conjunto de vértices."),
    "**Capítulo 4.** En las gráficas reflexivas, ¿qué dice la ecuación `refl ⨟ src = id_V`?" => pregunta(
        ["El lazo especial de cada vértice sale de ese vértice", "Todas las flechas son lazos", "De cada vértice sale una sola flecha"],
        "El lazo especial de cada vértice sale de ese vértice";
        bien = "De un vértice vas a su lazo especial, y de ahí al origen del lazo: regresaste a donde empezaste.",
        mal = "Recorre el camino con un vértice en la mano: primero `refl`, después `src`. ¿A dónde debes llegar?"),
    "**Capítulo 5.** ¿Cuántos morfismos hay del punto • (un vértice, ninguna flecha) a una gráfica con 7 vértices y 10 flechas?" => pregunta(
        ["1", "7", "10", "17"], "7";
        bien = "Un morfismo que sale del punto solo tiene que escoger **un vértice**. Así empezó el lema de Yoneda en miniatura.",
        mal = "El punto no tiene flechas: el mapa de flechas es vacío. Entonces, ¿qué queda por escoger?"),
    "**Capítulo 6.** Pegas dos triángulos por **un** vértice. ¿Cuántos vértices tiene el pushout?" => pregunta(
        ["4", "5", "6"], "5";
        bien = "``3 + 3 - 1 = 5``: la unión disjunta tiene 6 y el traslape identifica una pareja.",
        mal = "Junta los vértices de los dos triángulos y luego haz que los del traslape sean uno solo."),
    "**Capítulo 7.** Una regla borra un vértice. En la anfitriona, a ese vértice le llega una arista que la coincidencia no menciona. ¿Qué pasa?" => pregunta(
        ["La arista queda colgando", "La arista también se borra", "La regla no se puede aplicar ahí"],
        "La regla no se puede aplicar ahí";
        bien = "Falla la condición de no colgantes, así que el complemento del pushout **no existe** (Teorema 7.4).",
        mal = "Acuérdate de la casa: ¿qué respondió Julia con la coincidencia mala?"),
    "**Capítulo 8.** ¿Qué hace una regla cuyo morfismo ``r \\colon K \\to R`` **no** es inyectivo?" => pregunta(
        ["Borra elementos", "Junta elementos", "Mueve elementos de lugar"], "Junta elementos";
        bien = "Así se hizo el sándwich, y así el mostrador se volvió plato: identificar no es mover.",
        mal = "Dos elementos de ``K`` caen en el mismo elemento de ``R``. ¿Qué les pasa en el resultado?"),
    "**Capítulo 9.** Dos sistemas comparten una variable. Al componerlos, ¿con qué velocidad cambia esa variable?" => pregunta(
        ["Con la mayor de las dos", "Con el promedio", "Con la suma de las dos"], "Con la suma de las dos";
        bien = "La composición empuja los campos **sumando**: nacen conejos y se comen conejos, y las dos cosas cuentan.",
        mal = "Piensa en los conejos: una pieza dice cuántos nacen y otra cuántos se comen."))

# ╔═╡ 0541ab2b-82fd-5ded-9c54-94bf4ead7414
begin
    "Gráfica dirigida con `nv` vértices y flechas `src[k] → tgt[k]`."
    grafica(nv, src, tgt; kw...) = instancia(GRAFICA; V = nv, A = length(src), src = src, tgt = tgt, kw...)

    "Gráfica reflexiva: a las flechas dadas se agrega, al final, un lazo `refl(v)` por vértice."
    function reflexiva(nv, src, tgt; kw...)
        n = length(src)
        instancia(REFLEXIVA; V = nv, A = n + nv, src = vcat(collect(Int, src), 1:nv),
            tgt = vcat(collect(Int, tgt), 1:nv), refl = collect(n+1:n+nv), kw...)
    end

    "Gráfica simétrica: la arista k = (a, b) se guarda como las flechas 2k−1: a → b y 2k: b → a."
    function simetrica(nv, aristas; kw...)
        src = Int[]; tgt = Int[]; inv = Int[]
        for (k, (a, b)) in enumerate(aristas)
            append!(src, (a, b)); append!(tgt, (b, a)); append!(inv, (2k, 2k - 1))
        end
        instancia(SIMETRICA; V = nv, A = length(src), src = src, tgt = tgt, inv = inv, kw...)
    end

    "Lee el texto del editor de gráficas: `\"n|x,y;…|src|tgt\"`."
    function leer_grafica(s; nombres = String[])
        p = split(string(s), '|')
        length(p) < 4 && return grafica(0, Int[], Int[])
        n = something(tryparse(Int, p[1]), 0)
        pos = [Tuple(parse.(Float64, split(q, ','))) for q in split(p[2], ';'; keepempty = false)]
        src = [parse(Int, x) for x in split(p[3], ','; keepempty = false)]
        tgt = [parse(Int, x) for x in split(p[4], ','; keepempty = false)]
        grafica(n, src, tgt; pos = length(pos) == n ? pos : Tuple{Float64,Float64}[], nombres = nombres)
    end
end;

# ╔═╡ 39bc1e58-2ae2-59de-99f1-d6dca7f62ddb
reglas = grafica(7, [1, 1, 1, 2, 3, 3, 3, 5], [2, 2, 3, 3, 3, 3, 1, 6];
    pos = [(70, 140), (200, 60), (200, 210), (340, 140), (360, 60), (470, 60), (460, 210)])

# ╔═╡ f6677ad1-c7b9-50c6-b51a-8002feba59ca
romance = grafica(3, [1, 2, 2, 3], [2, 1, 3, 3];
    nombres = ["Afrodita", "Adonis", "Narciso"], pos = [(110, 150), (260, 150), (410, 150)])

# ╔═╡ bf791513-e005-59ca-bce7-002176af2d9e
romance.fun

# ╔═╡ 2bc6794d-1ae1-5991-a871-f7beeda01a7d
esqui = grafica(3, [1, 2, 2, 3], [2, 1, 3, 3];
    nombres = ["Cabaña", "Cima", "Pueblo"], pos = [(110, 210), (260, 80), (410, 210)])

# ╔═╡ 8a9729aa-56cc-5e77-9625-fb66242a9c97
platos = grafica(3, [1, 2, 2, 3], [2, 1, 3, 3];
    nombres = ["Paul", "Toni", "Tuco"], pos = [(110, 150), (260, 220), (410, 150)])

# ╔═╡ 2a0e3159-f4e6-5a4e-b065-64664f907eac
mi_grafica = leer_grafica(dibujo)

# ╔═╡ 3117de57-c042-59ef-8b1f-a2ad147cfa70
plegable("Ver la gráfica 1(a)", juntar(dibujar(grafica(3, [2, 1, 3], [1, 3, 2])),
    md"Es un **ciclo**: 2 → 1 → 3 → 2. Cada vértice es origen de exactamente una flecha y destino de exactamente una."))

# ╔═╡ 9b1fae95-4977-5fbc-957b-449e99d207f7
plegable("Ver la gráfica 1(b)", juntar(dibujar(grafica(7, [1, 1, 1, 1, 1, 1], [2, 3, 4, 5, 6, 7])),
    md"Es una **estrella**: todas las flechas salen del vértice 1. En el mapa de origen las seis líneas llegan al mismo vértice, y eso está perfectamente permitido: una función puede mandar muchos elementos al mismo lugar."))

# ╔═╡ e1c09f89-8011-543c-a0f8-161ef8457fc1
lado_a_lado(
    figura(dibujar(grafica(2, [2, 1], [1, 2]; pos = [(260, 60), (260, 230)]); ancho = 260, rotulos = true, alto = 260), "1.4", "(a) Dos vértices y dos flechas: la flecha 1 sube y la flecha 2 baja."),
    figura(dibujar(grafica(6, [1, 4, 5], [2, 3, 6]; pos = [(60, 60), (200, 60), (200, 150), (60, 150), (60, 240), (200, 240)]); ancho = 260, rotulos = true, alto = 280), "1.5", "(b) Seis vértices y tres flechas: 1 → 2, 4 → 3 y 5 → 6."))

# ╔═╡ 92b258d9-f786-5073-bdf6-9287ecd03d5e
grafica(2, [1, 2], [2, 5])     # ¡el vértice 5 no existe!

# ╔═╡ 471bae22-36fd-5522-a275-a87c53419926
begin
    kb = grafica(2, [1, 2], [2, 1]; nombres = ["Kiki", "Bouba"])
    "Parámetros del libro: (susceptibilidad, calma, tolerancia gruñona, tolerancia eufórica)."
    parametros_kb(sK) = (s = [sK, 0.1], c = [0.05, 0.03], g = [-4.0, -4.8], e = [4.5, 4.0])
    function ánimo_kb(p)
        (v, x, entradas) -> (x <= p.g[v] || x >= p.e[v]) ? -p.c[v] * x : p.s[v] * entradas[1] - p.c[v] * x
    end

    "Proposición 2.4: el ánimo inicial de Kiki que separa los dos finales cuando Bouba empieza en -2.8."
    function frontera_kb(sK)
        (; s, c) = parametros_kb(sK)
        λ = (-(c[1] + c[2]) + sqrt((c[1] - c[2])^2 + 4s[1] * s[2])) / 2
        2.8 * (λ + c[1]) / s[2]
    end
end;

# ╔═╡ 36633a37-7852-53ab-b6d3-37c4798f40ea
let
    filas = map([(4.5, 0.2), (3.5, 0.2), (3.5, 0.02)]) do caso
        k0, sK = caso
        H = simular_continuo(kb, [k0, -2.8], ánimo_kb(parametros_kb(sK)), 0.1, 1000)
        k, b = H[end]
        "| ``$k0`` | ``$sK`` | ``$(round(k; digits = 2))`` | ``$(round(b; digits = 2))`` | $(k > 0 && b > 0 ? "felices" : "de mal humor") |"
    end
    Markdown.parse("| ánimo inicial de Kiki | susceptibilidad de Kiki | Kiki al final | Bouba al final | terminan |\n|:--:|:--:|:--:|:--:|:--|\n" * join(filas, "\n"))
end

# ╔═╡ 4e6ec6c1-cae5-5b92-a588-838936829998
lado_a_lado(
    figura(dibujar(grafica(3, [1, 2, 1], [2, 3, 3]; nombres = ["Ana", "Beto", "Caro"], pos = [(80, 170), (210, 60), (340, 170)]); ancho = 380, alto = 240), "3.1", "TikTok: seguir es direccional."),
    figura(dibujar(simetrica(3, [(1, 2), (2, 3)]; nombres = ["Ana", "Beto", "Caro"], pos = [(80, 170), (210, 60), (340, 170)]); ancho = 380, alto = 240), "3.2", "LinkedIn: una conexión es mutua."))

# ╔═╡ 673b2471-5ea4-59bd-b732-82c5b0d9cc03
lado_a_lado(dibujar(romance; ancho = 250, alto = 200), dibujar(grafica(7, [1, 1, 1, 1, 1, 1], [2, 3, 4, 5, 6, 7]); ancho = 250, alto = 200),
    dibujar(grafica(4, [1, 2, 3, 4], [2, 3, 4, 1]); ancho = 250, alto = 200))

# ╔═╡ 1ff5c942-f94a-5bb3-b43a-680be3e72c58
"Las flechas generadoras de un esquema, vistas como una gráfica dirigida (los objetos son los vértices)."
function como_grafica(S::Esquema)
    i = Dict(o => k for (k, o) in enumerate(S.objetos))
    grafica(length(S.objetos), [i[f.dom] for f in S.flechas], [i[f.cod] for f in S.flechas];
        nombres = string.(S.objetos), pos = [(150.0 + 220(k - 1), 120.0) for k in eachindex(S.objetos)])
end;

# ╔═╡ cbfa349d-31e8-5d6a-8fa6-ea4469f0750d
como_grafica(GRAFICA)

# ╔═╡ 78c0814f-9a25-5a91-9a4b-feab632795ea
reflexiva(2, [1], [2])        # una flecha 1 → 2 y un lazo especial en cada vértice

# ╔═╡ f4fb16d3-8cfe-56b6-988e-64ff8326743d
amistades = simetrica(4, [(1, 2), (2, 3), (3, 1), (3, 4)];
    nombres = ["Ana", "Beto", "Caro", "Dani"], pos = [(120, 80), (120, 210), (260, 145), (410, 145)])

# ╔═╡ 2a01b175-f3fa-5098-b95a-6dfc47ed959d
verano = grafica(2, [1, 2], [2, 1]; nombres = ["Cabaña", "Cima"], pos = [(110, 210), (260, 80)])

# ╔═╡ 6c03fbe5-eed5-57f8-9a70-b626f271a25f
morfismo(verano, esqui; V = [1, 2], A = [1, 2])

# ╔═╡ 5ea913ea-bc88-5a02-8e08-3bb5355acae9
manos = grafica(2, [1, 1, 2], [1, 2, 2]; nombres = ["Diestros", "Zurdos"], pos = [(150, 160), (380, 160)])

# ╔═╡ 18850d38-1dca-5b9f-9ff8-01b32d29ac58
morfismo(platos, manos; V = [1, 1, 2], A = [1, 1, 2, 3])

# ╔═╡ f146ffc5-08d7-5d53-9de3-9b7fe037571d
begin
    """
        morfismos(X, Y; inyectivo = false, limite)

    TODOS los morfismos de `X` en `Y` (para cualquier esquema) por búsqueda con retroceso:
    se asigna un elemento a la vez y se poda la rama en cuanto un cuadrado no puede conmutar.
    Con `limite` se detiene al encontrar esa cantidad.
    """
    function morfismos(X::Instancia, Y::Instancia; inyectivo = false, limite = typemax(Int))
        S = X.esquema
        variables = [(o, i) for o in S.objetos for i in 1:X.tam[o]]
        asig = Dict{Tuple{Symbol,Int},Int}()
        pre = Dict{Tuple{Symbol,Int},Vector{Int}}()
        for f in S.flechas, (x, j) in enumerate(X.fun[f.nombre])
            push!(get!(pre, (f.nombre, j), Int[]), x)
        end
        encontrados = Morfismo[]
        function compatible(o, i, val)
            if inyectivo
                for k in 1:X.tam[o]
                    k != i && get(asig, (o, k), 0) == val && return false
                end
            end
            for f in S.flechas
                if f.dom == o
                    j = X.fun[f.nombre][i]
                    w = (f.cod == o && j == i) ? val : get(asig, (f.cod, j), 0)
                    w != 0 && w != Y.fun[f.nombre][val] && return false
                end
                if f.cod == o
                    for x in get(pre, (f.nombre, i), Int[])
                        w = (f.dom == o && x == i) ? val : get(asig, (f.dom, x), 0)
                        w != 0 && Y.fun[f.nombre][w] != val && return false
                    end
                end
            end
            true
        end
        function buscar(k)
            length(encontrados) >= limite && return
            if k > length(variables)
                push!(encontrados, Morfismo(X, Y, Dict{Symbol,Vector{Int}}(o => [asig[(o, i)] for i in 1:X.tam[o]] for o in S.objetos)))
                return
            end
            o, i = variables[k]
            for val in 1:Y.tam[o]
                if compatible(o, i, val)
                    asig[(o, i)] = val
                    buscar(k + 1)
                    delete!(asig, (o, i))
                end
            end
        end
        buscar(1)
        encontrados
    end

    son_isomorfas(X::Instancia, Y::Instancia) =
        all(X.tam[o] == Y.tam[o] for o in X.esquema.objetos) && !isempty(morfismos(X, Y; inyectivo = true, limite = 1))
end;

# ╔═╡ a156f93c-ba59-5884-a471-3295f1663397
figura(first(morfismos(romance, esqui; inyectivo = true)), "0.1",
    "El romance y el folleto de esquí tienen la misma forma: cada vértice y cada flecha de la izquierda viajan a su lugar en la derecha.")

# ╔═╡ 5f4f9ee3-23c9-5577-b413-24c5e37f574b
let
    # las 9 funciones {1,2} → {1,2,3}
    funciones = [[i, j] for i in 1:3 for j in 1:3]
    # las 81 instancias
    todas = [grafica(3, s, t) for s in funciones for t in funciones]
    formas = Instancia[]
    # guarda G solo si su forma es nueva
    for G in todas
        any(H -> son_isomorfas(G, H), formas) || push!(formas, G)
    end
    revelar(juntar(HTML("<div class=\"mini-titulo\">$(length(todas)) instancias, pero solo $(length(formas)) formas:</div>"),
        lado_a_lado([dibujar(G; ancho = 200, alto = 150, r = 10.0, lazo = 40.0) for G in formas]...)); titulo = "Ver todas las formas")
end

# ╔═╡ 5f618c41-3c1a-5814-b6b5-8d0a12c29e60
begin
    triangulo_dirigido = grafica(3, [1, 2, 3], [2, 3, 1]; pos = [(260, 60), (160, 230), (360, 230)])
    # 1 arriba, 2 y 3 en medio, 4, 5 y 6 abajo (como en la figura del libro)
    trifuerza = grafica(6, [1, 2, 3, 2, 5, 3, 4, 5, 6], [2, 3, 1, 4, 2, 5, 5, 6, 3];
        pos = [(260, 40), (190, 150), (330, 150), (120, 260), (260, 260), (400, 260)])
    revelar((; rompecabezas_1 = length(morfismos(triangulo_dirigido, triangulo_dirigido; inyectivo = true)),
               rompecabezas_2 = length(morfismos(triangulo_dirigido, trifuerza; inyectivo = true))))
end

# ╔═╡ f768aa01-416d-5255-9a5e-9d9da2b24b15
lado_a_lado(
    figura(dibujar(triangulo_dirigido; ancho = 230, alto = 210), "5.2", "El triángulo dirigido."),
    figura(dibujar(trifuerza; ancho = 300, alto = 260), "5.3", "La figura receptora del rompecabezas 2: seis vértices y nueve flechas."))

# ╔═╡ 3f4617f9-d05f-529e-92bf-51dd146b3f5d
let
    X, Y = verano, esqui
    candidatos = Y.tam[:V]^X.tam[:V] * Y.tam[:A]^X.tam[:A]
    (; candidatos_revisados = candidatos,
       morfismos_por_fuerza_bruta = length(morfismos_ingenuos(X, Y)),
       morfismos_con_retroceso = length(morfismos(X, Y)))
end

# ╔═╡ 4a00b2f6-0c26-5857-8fc0-5a6d05de827c
length(morfismos(romance, platos; inyectivo = true))

# ╔═╡ 382bcb15-1017-57e0-8d0c-099038bcc102
begin
    hexagono = grafica(6, [1, 2, 3, 4, 5, 6], [2, 3, 4, 5, 6, 1])
    revelar((; del_triángulo_al_hexágono = length(morfismos(triangulo_dirigido, hexagono)),
               del_hexágono_al_triángulo = length(morfismos(hexagono, triangulo_dirigido))))
end

# ╔═╡ 1af6347a-6e94-5de6-821d-3614fa068f3d
revelar(morfismos(hexagono, triangulo_dirigido); titulo = "Ver al hexágono enrollarse en el triángulo")

# ╔═╡ 59fe5b37-3342-58d8-8f49-414f4780c30c
begin
    hoja = grafica(2, [1, 1], [1, 2])
    estrella = grafica(4, [1, 1, 1, 1, 4], [1, 2, 3, 4, 4]; pos = [(260, 110), (110, 110), (410, 110), (260, 220)])
    revelar((; morfismos = length(morfismos(hoja, estrella)), inyecciones = length(morfismos(hoja, estrella; inyectivo = true))))
end

# ╔═╡ d7199139-a604-5bdb-a9c6-7b16cade4745
let
    hoja_fig = reflexiva(2, [1], [2])                       # como en la figura
    estrella_fig = reflexiva(4, [1, 1, 1], [2, 3, 4])
    # como en el código: lazo extra
    hoja_cod = reflexiva(2, [1, 1], [1, 2])
    estrella_cod = reflexiva(4, [1, 1, 1, 1, 4], [1, 2, 3, 4, 4])
    revelar((; según_la_figura = length(morfismos(hoja_fig, estrella_fig)),
               inyecciones_según_la_figura = length(morfismos(hoja_fig, estrella_fig; inyectivo = true)),
               según_el_código = length(morfismos(hoja_cod, estrella_cod))))
end

# ╔═╡ 7a54c56a-3565-5904-a830-910d8e606f3e
[m.comp[:V] for m in morfismos(simetrica(2, Tuple{Int,Int}[]), simetrica(2, Tuple{Int,Int}[]))]

# ╔═╡ 680789e9-59c8-5a3a-b25a-caffb117aed4
let
    camino = simetrica(3, [(1, 2), (1, 3)])            # el vértice 1 en medio
    triangulo = simetrica(3, [(1, 2), (2, 3), (3, 1)])
    ms = morfismos(camino, triangulo)
    revelar((; coincidencias = length(ms), inyectivas = count(es_inyectivo, ms)))
end

# ╔═╡ 6b551182-7c2e-5909-9a31-b561a6f0589a
"Coloca los vértices de un pegado cerca de sus representantes, sin que se encimen (solo para dibujar)."
function colocar_pegado(P, X, Y, iX, iY)
    es_grafica(X) || return P
    px, py = encajar(posiciones_de(X), 80, 20, 200, 260), encajar(posiciones_de(Y), 280, 20, 200, 260)
    pos = Tuple{Float64,Float64}[]
    for c in 1:P.tam[:V]
        miembros = vcat(px[findall(==(c), iX[:V])], py[findall(==(c), iY[:V])])
        push!(pos, (sum(first.(miembros)) / length(miembros), sum(last.(miembros)) / length(miembros)))
    end
    pos = encajar(relajar(pos, unique(minmax.(P.fun[:src], P.fun[:tgt]))), 20, 14, 520, 272)
    nombres = String[]
    if !isempty(X.nombres) || !isempty(Y.nombres)
        nombres = fill("", P.tam[:V])
        for (Z, i) in ((X, iX), (Y, iY)), v in 1:Z.tam[:V]
            nom = length(Z.nombres) >= v ? Z.nombres[v] : ""
            isempty(nombres[i[:V][v]]) && (nombres[i[:V][v]] = nom)
        end
    end
    Instancia(P.esquema, P.tam, P.fun, pos, nombres)
end;

# ╔═╡ 33ce5819-d3e1-5264-9763-00b10161c7c5
"Coloca los vértices del resultado: lo que viene de D se queda; lo nuevo, junto a sus vecinos."
function colocar_resultado(po, D)
    H = po.objeto
    (es_grafica(H) && !isempty(D.pos)) || return H
    posD = D.pos
    pos = fill((NaN, NaN), H.tam[:V])
    for (d, h) in enumerate(po.iX.comp[:V])
        pos[h] = posD[d]
    end
    cx = sum(first.(posD)) / max(length(posD), 1); cy = sum(last.(posD)) / max(length(posD), 1)
    for _ in 1:3, v in 1:H.tam[:V]
        isnan(pos[v][1]) || continue
        otros = [H.fun[:src][a] == v ? H.fun[:tgt][a] : H.fun[:src][a] for a in 1:H.tam[:A] if H.fun[:src][a] == v || H.fun[:tgt][a] == v]
        conocidos = [pos[w] for w in otros if !isnan(pos[w][1])]
        isempty(conocidos) && continue
        mx = sum(first.(conocidos)) / length(conocidos); my = sum(last.(conocidos)) / length(conocidos)
        dx, dy = mx - cx, my - cy
        Lr = max(hypot(dx, dy), 1.0)
        pos[v] = (mx + 55dx / Lr, my + 55dy / Lr)
    end
    for v in 1:H.tam[:V]
        isnan(pos[v][1]) && (pos[v] = (cx + 60cos(1.7v), cy + 60sin(1.7v)))
    end
    pos = relajar(pos, unique(minmax.(H.fun[:src], H.fun[:tgt])); fijos = unique(po.iX.comp[:V]))   # solo se acomoda lo nuevo
    nombres = String[]
    if length(D.nombres) == D.tam[:V] && !isempty(D.nombres)
        nombres = fill("", H.tam[:V])
        for (d, h) in enumerate(po.iX.comp[:V])
            nombres[h] = D.nombres[d]
        end
    end
    Instancia(H.esquema, H.tam, H.fun, pos, nombres)
end;

# ╔═╡ c2dd8b23-0a9e-52a9-8689-cb6163bf4eb5
begin
    ida_y_vuelta = grafica(2, [1, 2], [2, 1])
    receptora = grafica(3, [1, 2, 2, 3], [2, 3, 1, 3]; pos = [(150, 210), (260, 90), (370, 210)])
    lado_a_lado(dibujar(ida_y_vuelta; ancho = 300, alto = 200), dibujar(receptora; ancho = 340, alto = 200))
end

# ╔═╡ 8fd7aa01-c158-5ff4-abd2-33daca6f2299
revelar(morfismos(ida_y_vuelta, receptora))

# ╔═╡ 8e5bed49-91e1-59e2-a368-75d4fec2d20d
begin
    "La matriz de adyacencia: `M[i, j]` es el número de flechas de `i` a `j`."
    function matriz(G)
        M = zeros(Int, G.tam[:V], G.tam[:V])
        for (i, j) in zip(G.fun[:src], G.fun[:tgt])
            M[i, j] += 1
        end
        M
    end
    traza(M) = sum(M[i, i] for i in axes(M, 1))
    # el ciclo dirigido de k flechas
    ciclo_de(k) = grafica(k, 1:k, [2:k; 1])

    lado_a_lado([dibujar_matriz(matriz(trifuerza)^k, k == 1 ? "M" : "M^$k") for k in 1:3]...)
end

# ╔═╡ bec8d48b-8ac2-5f06-9853-eebf71a92f34
lado_a_lado(dibujar(hoja; ancho = 260, alto = 200), dibujar(estrella; ancho = 340, alto = 250))

# ╔═╡ b81df694-f657-5bb0-802b-62dc2538d4d1
begin
    "El pushout de `X ←f─ K ─g→ Y`: el objeto pegado `P` y las flechas `iX : X → P`, `iY : Y → P`."
    struct Pushout
        f::Morfismo
        g::Morfismo
        objeto::Instancia
        iX::Morfismo
        iY::Morfismo
    end
    # así se muestra
    Base.show(io::IO, ::MIME"text/html", po::Pushout) = print(io, html_pushout(po))

    """
        pegar(f, g)

    El pushout, objeto por objeto (Proposición 6.4): en cada objeto `c` se toma la unión
    disjunta `X(c) ⊔ Y(c)` y se divide entre la menor relación de equivalencia que identifica
    `f(k)` con `g(k)` para cada `k ∈ K(c)`. Después cada función pasa al cociente.
    """
    function pegar(f::Morfismo, g::Morfismo)
        K, X, Y = f.dom, f.cod, g.cod
        S = X.esquema
        tam = Dict{Symbol,Int}(); iX = Dict{Symbol,Vector{Int}}(); iY = Dict{Symbol,Vector{Int}}()
        for c in S.objetos
            nx, ny = X.tam[c], Y.tam[c]
            # unión-búsqueda sobre X(c) ⊔ Y(c)
            padre = collect(1:nx+ny)
            raiz(a) = (while padre[a] != a; a = padre[a]; end; a)
            for k in 1:K.tam[c]                           # identificar f(k) ~ g(k)
                a, b = raiz(f.comp[c][k]), raiz(nx + g.comp[c][k])
                a != b && (padre[max(a, b)] = min(a, b))
            end
            # numerar las clases: P(c) = {1,…,n}
            clase = Dict{Int,Int}()
            num = [get!(clase, raiz(a), length(clase) + 1) for a in 1:nx+ny]
            tam[c] = length(clase); iX[c] = num[1:nx]; iY[c] = num[nx+1:end]
        end
        # P(h)([z]) = [X(h)(z)]  o  [Y(h)(z)]
        fun = Dict{Symbol,Vector{Int}}()
        for h in S.flechas
            v = zeros(Int, tam[h.dom])
            for (Z, i) in ((X, iX), (Y, iY)), z in 1:Z.tam[h.dom]
                v[i[h.dom][z]] = i[h.cod][Z.fun[h.nombre][z]]
            end
            fun[h.nombre] = v
        end
        P = colocar_pegado(Instancia(S, tam, fun, Tuple{Float64,Float64}[], String[]), X, Y, iX, iY)
        Pushout(f, g, P, Morfismo(X, P, iX), Morfismo(Y, P, iY))
    end

    "La ÚNICA `u : P → Z` con `iX ⨟ u = cX` e `iY ⨟ u = cY` (propiedad universal)."
    function mediador(po::Pushout, cX::Morfismo, cY::Morfismo)
        P = po.objeto
        comp = Dict{Symbol,Vector{Int}}()
        for c in P.esquema.objetos
            u = zeros(Int, P.tam[c])
            for (i, z) in ((po.iX, cX), (po.iY, cY)), e in eachindex(i.comp[c])
                u[i.comp[c][e]] = z.comp[c][e]            # u([e]) = cX(e)  o  cY(e)
            end
            comp[c] = u
        end
        Morfismo(P, cX.cod, comp)
    end

    "Cuenta por fuerza bruta las `u : P → Z` que hacen conmutar los dos triángulos."
    cuantos_mediadores(po::Pushout, cX::Morfismo, cY::Morfismo) =
        count(u -> componer(po.iX, u) == cX && componer(po.iY, u) == cY, morfismos(po.objeto, cX.cod))
end;

# ╔═╡ d3dde211-12b6-55d6-9c90-1128695ce1cb
begin
    amigos_X = simetrica(2, [(1, 2)]; nombres = ["Paul", "Tuco"], pos = [(150, 150), (300, 150)])
    amigos_Y = simetrica(4, [(1, 2), (1, 3), (1, 4)]; nombres = ["Paul", "Brendan", "Angeline", "Priyaa"],
        pos = [(150, 150), (300, 60), (330, 150), (300, 240)])
    solo_paul = simetrica(1, Tuple{Int,Int}[]; nombres = ["Paul"])
    pegar(morfismo(solo_paul, amigos_X; V = [1], A = Int[]), morfismo(solo_paul, amigos_Y; V = [1], A = Int[]))
end

# ╔═╡ 0bf590db-27cb-57bb-a284-8a4c49b8aef4
begin
    arista = simetrica(2, [(1, 2)]; pos = [(260, 60), (260, 220)])
    # la arista común (1 — 2) es vertical; el tercer vértice queda a la izquierda en X y a la derecha en Y
    tri_A = simetrica(3, [(1, 2), (2, 3), (3, 1)]; pos = [(260, 60), (260, 220), (130, 140)])
    tri_B = simetrica(3, [(1, 2), (2, 3), (3, 1)]; pos = [(260, 60), (260, 220), (390, 140)])
    f_arista = morfismo(arista, tri_A; V = [1, 2], A = [1, 2])
    g_arista = morfismo(arista, tri_B; V = [1, 2], A = [1, 2])
    pegado = pegar(f_arista, g_arista)
    # Cuatro candidatos del libro, cada uno con sus morfismos cX : X → Z y cY : Y → Z
    ida(n) = collect(1:n)
    candidatos = [
        "1. dos triángulos pegados por la arista" => (simetrica(4, [(1, 2), (2, 3), (3, 1), (2, 4), (4, 1)]; pos = [(260, 60), (260, 220), (150, 140), (370, 140)]), (ida(3), ida(6)), ([1, 2, 4], [1, 2, 7, 8, 9, 10])),
        "2. un solo triángulo (junta de más)"     => (simetrica(3, [(1, 2), (2, 3), (3, 1)]; pos = [(260, 60), (260, 220), (150, 140)]), (ida(3), ida(6)), (ida(3), ida(6))),
        "3. agrega un vértice y una arista"       => (simetrica(5, [(1, 2), (2, 3), (3, 1), (2, 4), (4, 1), (3, 5)]; pos = [(260, 60), (260, 220), (150, 140), (370, 140), (40, 140)]), (ida(3), ida(6)), ([1, 2, 4], [1, 2, 7, 8, 9, 10])),
        "4. un vértice con lazo (colapso total)"  => (simetrica(1, [(1, 1)]), ([1, 1, 1], [1, 2, 1, 2, 1, 2]), ([1, 1, 1], [1, 2, 1, 2, 1, 2])),
    ]
end;

# ╔═╡ f642bd1c-e1c6-5fbb-8148-a6ab71f38cf5
figura(lado_a_lado([juntar(dibujar(par.second[1]; ancho = 300, alto = 190), HTML("<div class=\"mini-titulo\">$(par.first)</div>")) for par in candidatos]...), "6.1",
    "Los cuatro candidatos del libro. Los vértices 1 y 2 son los del traslape. Todos hacen conmutar el cuadrado.")

# ╔═╡ 6866386a-e39f-57ee-8694-686c3bdd516e
let
    filas = map(candidatos) do par
        nombre = par.first
        Z, (vX, aX), (vY, aY) = par.second
        cX = morfismo(tri_A, Z; V = vX, A = aX)
        cY = morfismo(tri_B, Z; V = vY, A = aY)
        conmuta = es_morfismo(cX) && es_morfismo(cY) && componer(f_arista, cX) == componer(g_arista, cY)
        de_P = cuantos_mediadores(pegado, cX, cY)
        hacia_P = count(u -> componer(cX, u) == pegado.iX && componer(cY, u) == pegado.iY, morfismos(Z, pegado.objeto))
        "| $nombre | $(conmuta ? "✓" : "✗") | **$de_P** | $hacia_P |"
    end
    Markdown.parse("| candidato ``Z`` | ¿conmuta? | flechas ``P \\to Z`` | flechas ``Z \\to P`` |\n|:--|:--:|:--:|:--:|\n" * join(filas, "\n"))
end

# ╔═╡ ac0e5a97-0d80-52cd-8bc3-def1a1265d41
let
    K, X, Y = simetrica(1, Tuple{Int,Int}[]), simetrica(3, [(1, 2), (2, 3), (3, 1)]), simetrica(2, [(1, 2), (2, 2)])
    revelar(pegar(morfismo(K, X; V = [1], A = Int[]), morfismo(K, Y; V = [1], A = Int[])); titulo = "Ver el pushout")
end

# ╔═╡ 842f2c84-406e-5ff0-83a4-e771e8669a18
let
    K, X, Y = simetrica(2, [(1, 2)]), simetrica(3, [(1, 2), (2, 3), (3, 1)]), simetrica(2, [(1, 2), (2, 2)])
    revelar(pegar(morfismo(K, X; V = [1, 2], A = [1, 2]), morfismo(K, Y; V = [2, 2], A = [3, 4])); titulo = "Ver el pushout")
end

# ╔═╡ 585fa77f-c932-598c-a44b-ed4dc70e7c25
let
    vacia, tres, dos = simetrica(0, Tuple{Int,Int}[]), simetrica(3, Tuple{Int,Int}[]), simetrica(2, Tuple{Int,Int}[])
    P = pegar(morfismo(vacia, tres; V = Int[], A = Int[]), morfismo(vacia, dos; V = Int[], A = Int[])).objeto
    "3 + 2 = $(P.tam[:V])"
end

# ╔═╡ ebe25ee2-2d34-52cf-87ac-8dbb60b2d4da
let
    trio = simetrica(2, [(1, 2)]; nombres = ["Paul", "Toni"], pos = [(260, 150), (260, 260)])
    h1 = morfismo(solo_paul, amigos_X; V = [1], A = Int[])
    h2 = morfismo(solo_paul, amigos_Y; V = [1], A = Int[])
    h3 = morfismo(solo_paul, trio; V = [1], A = Int[])
    dos_primeras = pegar(h1, h2)
    # el traslape ya vive en el primer pegado
    pegar(componer(h1, dos_primeras.iX), h3)
end

# ╔═╡ 44be6c8e-ae1b-57a6-bd06-d873ce5b5986
begin
    olvido = instancia(PETRI; S = 2, T = 1, I = 1, O = 1,
        is = [2], it = [1], os = [1], ot = [1], nombres = ["S", "R", "olvido"])

    sirs = let
        comparten = instancia(PETRI; S = 2, T = 0, I = 0, O = 0,          # solo S y R
            is = Int[], it = Int[], os = Int[], ot = Int[])
        nada = (T = Int[], I = Int[], O = Int[])
        P = pegar(morfismo(comparten, sir; S = [1, 3], nada...),
                  morfismo(comparten, olvido; S = [1, 2], nada...)).objeto
        # la misma, con nombres y lugar
        Instancia(PETRI, P.tam, P.fun,
            [(40, 50), (260, 50), (480, 50), (150, 50), (370, 50), (260, 200)],
            ["S", "I", "R", "infección", "recuperación", "olvido"])
    end
end

# ╔═╡ 7a7b8429-16fa-5fbd-9712-4e956de11394
begin
    buscar_lazo = simetrica(1, [(1, 1)]; pos = [(260, 170)])
    camino_con_lazo = simetrica(3, [(1, 2), (2, 3), (2, 2)]; pos = [(150, 190), (260, 190), (370, 190)])
    anfitriona = simetrica(4, [(1, 2), (1, 3), (3, 4), (3, 3)]; pos = [(170, 60), (360, 60), (170, 220), (360, 220)])
    lado_a_lado(dibujar(buscar_lazo; ancho = 160, alto = 160), dibujar(camino_con_lazo; ancho = 260, alto = 160), dibujar(anfitriona; ancho = 260, alto = 220))
end

# ╔═╡ 91bb3bd7-f38a-5218-bd4b-3c1db3798d41
begin
    "Una regla de reescritura `L ←l─ K ─r→ R` (buscar, conservar, reemplazar), con `l` inyectivo."
    struct Regla
        l::Morfismo   # K → L  (regla de borrado)
        r::Morfismo   # K → R  (regla de adición)
    end

    "Resultado de aplicar una regla: la anfitriona `G`, el complemento `D` y el resultado `H`."
    struct Reescritura
        regla::Regla
        m::Morfismo                            # L → G  (la coincidencia)
        D::Instancia
        H::Instancia
        borrados::Dict{Symbol,Vector{Int}}     # elementos de G que se borran
        de_D::Dict{Symbol,Vector{Int}}         # D → H
        de_R::Dict{Symbol,Vector{Int}}         # R → H
        # qué elemento de G es cada elemento de D
        conservados::Dict{Symbol,Vector{Int}}
    end

    "La regla no se puede aplicar: qué condiciones de pegado fallan (y dónde, para dibujarlo)."
    struct FallaDPO
        regla::Regla
        m::Morfismo
        borrados::Dict{Symbol,Vector{Int}}
        problemas::Vector{String}
    end

    # Así se muestran: la reescritura, animada; la falla, con sus razones
    Base.show(io::IO, ::MIME"text/html", rw::Reescritura) = print(io, html_reescritura(rw))
    Base.show(io::IO, ::MIME"text/html", f::FallaDPO) = print(io, html_falla(f))

    "Los elementos de G que se borran: las imágenes de lo que está en L pero no viene de K."
    a_borrar(regla::Regla, m::Morfismo) = Dict{Symbol,Vector{Int}}(
        o => sort(unique([m.comp[o][x] for x in 1:m.dom.tam[o] if !(x in regla.l.comp[o])])) for o in m.dom.esquema.objetos)

    "Las dos condiciones de pegado del Teorema 7.4 (identificación y no colgantes)."
    function condiciones_de_pegado(regla::Regla, m::Morfismo)
        L, G, S = m.dom, m.cod, m.dom.esquema
        problemas = String[]
        borrar = a_borrar(regla, m)
        for o in S.objetos, x in 1:L.tam[o], x2 in x+1:L.tam[o]     # identificación
            if m.comp[o][x] == m.comp[o][x2] && !(x in regla.l.comp[o] && x2 in regla.l.comp[o])
                push!(problemas, "Identificación: los elementos $x y $x2 de $o en L caen en el mismo elemento de G, y no ambos se conservan.")
            end
        end
        for f in S.flechas, y in 1:G.tam[f.dom]                    # no colgantes
            if !(y in borrar[f.dom]) && G.fun[f.nombre][y] in borrar[f.cod]
                push!(problemas, "Colgante: `$(f.nombre)` lleva el elemento $y de $(f.dom), que se conserva, al elemento $(G.fun[f.nombre][y]) de $(f.cod), que se borra.")
            end
        end
        problemas
    end

    """
        reescribir(regla, m)

    Doble pushout. (1) Si se cumplen las condiciones de pegado, el complemento del pushout
    `D` es «G menos lo que se borra»; (2) el resultado es el pushout `H` de `D ← K → R`.
    Si las condiciones fallan devuelve `FallaDPO`: el complemento NO existe.
    """
    function reescribir(regla::Regla, m::Morfismo)
        # Hipótesis del Teorema 7.4: l es un monomorfismo y m es de verdad un morfismo.
        es_inyectivo(regla.l) || error("La regla de borrado l : K → L debe ser inyectiva (Definición 7.1).")
        es_morfismo(m) || error("La coincidencia no es un morfismo: " * join(fallas_naturalidad(m), " "))
        problemas = condiciones_de_pegado(regla, m)
        borrar = a_borrar(regla, m)
        isempty(problemas) || return FallaDPO(regla, m, borrar, problemas)
        G, S, K = m.cod, m.cod.esquema, regla.l.dom
        quedan = Dict{Symbol,Vector{Int}}(o => [y for y in 1:G.tam[o] if !(y in borrar[o])] for o in S.objetos)
        nuevo = Dict{Symbol,Dict{Int,Int}}(o => Dict(y => i for (i, y) in enumerate(quedan[o])) for o in S.objetos)
        D = Instancia(S, Dict(o => length(quedan[o]) for o in S.objetos),
            Dict(f.nombre => [nuevo[f.cod][G.fun[f.nombre][y]] for y in quedan[f.dom]] for f in S.flechas),
            es_grafica(G) ? posiciones_de(G)[quedan[:V]] : Tuple{Float64,Float64}[],
            (es_grafica(G) && length(G.nombres) == G.tam[:V]) ? G.nombres[quedan[:V]] : String[])
        k = Morfismo(K, D, Dict(o => [nuevo[o][m.comp[o][regla.l.comp[o][i]]] for i in 1:K.tam[o]] for o in S.objetos))
        # el segundo pushout
        po = pegar(k, regla.r)
        H = colocar_resultado(po, D)
        Reescritura(regla, m, D, H, borrar, po.iX.comp, po.iY.comp, quedan)
    end

    "Una coincidencia (match) explícita de L en G, dada por sus componentes."
    coincidencia(L::Instancia, G::Instancia; comps...) = morfismo(L, G; comps...)
end;

# ╔═╡ 09d91651-5e2b-550c-8d84-542b9bd09dca
begin
    # Reemplazo 1: K = vértice CON lazo; cae en el vértice de en medio del reemplazo (y el lazo se conserva)
    K1 = simetrica(1, [(1, 1)])
    regla_1 = Regla(morfismo(K1, buscar_lazo; V = [1], A = [1, 2]), morfismo(K1, camino_con_lazo; V = [2], A = [5, 6]))
    # Reemplazo 2: K = vértice SIN lazo; cae en el vértice de la izquierda (el lazo viejo se borra)
    K2 = simetrica(1, Tuple{Int,Int}[])
    regla_2 = Regla(morfismo(K2, buscar_lazo; V = [1], A = Int[]), morfismo(K2, camino_con_lazo; V = [1], A = Int[]))
    en_el_3 = coincidencia(buscar_lazo, anfitriona; V = [3], A = [7, 8])
end;

# ╔═╡ aa71057c-e605-5407-8688-d418be27ded3
cuadros([1, 2]; etiqueta = "reemplazo:") do k
    reescribir(k == 1 ? regla_1 : regla_2, en_el_3)
end

# ╔═╡ 3959eca8-79d7-54a0-bb96-05f823fb3250
let
    L, K, R = simetrica(2, Tuple{Int,Int}[]), simetrica(2, Tuple{Int,Int}[]), simetrica(2, [(1, 2)])
    agrega_arista = Regla(morfismo(K, L; V = [1, 2], A = Int[]), morfismo(K, R; V = [1, 2], A = Int[]))
    G = simetrica(2, [(1, 2), (1, 2)]; pos = [(170, 150), (350, 150)])
    reescribir(agrega_arista, coincidencia(L, G; V = [1, 2], A = Int[]))
end

# ╔═╡ 6ce0cd29-bd32-5830-bb04-3eb5177f37ba
let
    L, K, R = simetrica(3, Tuple{Int,Int}[]), simetrica(2, Tuple{Int,Int}[]), simetrica(2, [(1, 2)])
    regla = Regla(morfismo(K, L; V = [1, 2], A = Int[]), morfismo(K, R; V = [1, 2], A = Int[]))
    G = simetrica(4, [(1, 2), (2, 4)]; pos = [(150, 70), (150, 220), (370, 70), (370, 220)])
    reescribir(regla, coincidencia(L, G; V = [1, 2, 3], A = Int[]))
end

# ╔═╡ a3ef55ad-d9ac-5640-9248-0569b2a7394a
begin
    L_b, K_b = simetrica(3, [(2, 3)]), simetrica(2, Tuple{Int,Int}[])
    borra_punta = Regla(morfismo(K_b, L_b; V = [1, 3], A = Int[]), morfismo(K_b, K_b; V = [1, 2], A = Int[]))
    casa = simetrica(5, [(1, 2), (2, 3), (3, 4), (4, 1), (3, 5)]; pos = [(150, 70), (330, 70), (330, 220), (150, 220), (470, 220)])
    # el 2 cae en el vértice 3 de la casa
    mala = coincidencia(L_b, casa; V = [1, 3, 5], A = [9, 10])
    # el 2 cae en la punta 5
    buena = coincidencia(L_b, casa; V = [1, 5, 3], A = [10, 9])
    cuadros(["la mala", "la buena"]; etiqueta = "coincidencia:") do cual
        reescribir(borra_punta, cual == "la mala" ? mala : buena)
    end
end

# ╔═╡ 46bc43a6-5bad-5cf6-b145-4e8031514f11
reescribir(borra_punta, coincidencia(L_b, simetrica(2, [(1, 2)]); V = [1, 1, 2], A = [1, 2]))

# ╔═╡ 59e68a57-29de-5564-a248-665ce604ad5c
begin
    L4 = simetrica(4, Tuple{Int,Int}[]; pos = [(120, 80), (260, 80), (120, 200), (260, 200)])
    K12 = simetrica(2, Tuple{Int,Int}[]; pos = [(120, 80), (260, 80)])
    l12 = morfismo(K12, L4; V = [1, 2], A = Int[])
    seis = simetrica(6, Tuple{Int,Int}[]; pos = [(120, 80), (260, 80), (120, 200), (260, 200), (400, 80), (400, 200)])
    solo_borra = Regla(l12, identidad(K12))
    ej1 = reescribir(solo_borra, coincidencia(L4, seis; V = [1, 2, 3, 4], A = Int[]))
    ej1.D.tam
end

# ╔═╡ 774d04b4-b1da-554d-bbba-ad75bad5d99e
let
    D_del_libro = simetrica(5, Tuple{Int,Int}[])
    # 1 y 2 del traslape caen en el mismo vértice
    k = morfismo(K12, D_del_libro; V = [1, 1], A = Int[])
    P = pegar(l12, k).objeto
    (; vértices_del_pegado = P.tam[:V], vértices_de_la_anfitriona = seis.tam[:V])
end

# ╔═╡ 2068a6fd-d411-5bd7-9a79-8a5ee8d57bd0
reescribir(solo_borra, coincidencia(L4, seis; V = [1, 1, 2, 2], A = Int[]))

# ╔═╡ d5a6e1db-b9b8-5375-9c27-8440661f9a68
rp5_bien = reescribir(solo_borra, coincidencia(L4, seis; V = [1, 1, 2, 3], A = Int[]))

# ╔═╡ 74ead1af-c7f3-5370-8391-5cbe1a55f751
begin
    camino6 = simetrica(6, [(1, 2), (2, 3), (3, 4), (4, 5), (5, 6)]; pos = [(50 + 84(k - 1), 150) for k in 1:6])
    m6 = coincidencia(L_b, camino6; V = [5, 1, 2], A = [1, 2])
    rp6 = reescribir(borra_punta, m6)
end

# ╔═╡ ad8a595f-0cf7-52f6-bfc2-77a3c9f2b5d8
begin
    L_e, K_e = simetrica(2, [(1, 2)]), simetrica(1, Tuple{Int,Int}[])
    borra_vecino = Regla(morfismo(K_e, L_e; V = [1], A = Int[]), identidad(K_e))
    camino3 = simetrica(3, [(1, 2), (2, 3)]; pos = [(130, 150), (260, 150), (390, 150)])
    cuadros([2, 3]; etiqueta = "ejemplo:") do n
        n == 2 ? reescribir(borra_vecino, coincidencia(L_e, camino3; V = [1, 2], A = [1, 2])) :
                 reescribir(borra_vecino, coincidencia(L_e, simetrica(1, [(1, 1)]); V = [1, 1], A = [1, 2]))
    end
end

# ╔═╡ 149d06a5-e225-546d-b7c4-ca693411cc85
let
    camino4 = simetrica(4, [(1, 2), (2, 3), (3, 4)]; pos = [(80, 150), (200, 150), (320, 150), (440, 150)])
    todas = morfismos(L_e, camino4)
    cuadros(eachindex(todas); etiqueta = "coincidencia:", nombre = k -> "$k de $(length(todas))") do k
        m = todas[k]
        juntar(HTML("<div class=\"mini-titulo\">El vértice 1 de la regla cae en $(m.comp[:V][1]) y el 2, que se borra, en $(m.comp[:V][2]).</div>"),
            reescribir(borra_vecino, m))
    end
end

# ╔═╡ 0abc5661-b86c-5b1f-abfb-16a4f9f51644
let
    agrega(K) = morfismo(K, simetrica(2, [(1, 2)]); V = [1, 2], A = Int[])
    rp7 = reescribir(Regla(l12, agrega(K12)), coincidencia(L4, seis; V = [1, 1, 2, 3], A = Int[]))
    rp8 = reescribir(Regla(borra_punta.l, agrega(K_b)), m6)
    cuadros(n -> n == 7 ? rp7 : rp8, [7, 8]; etiqueta = "rompecabezas:")
end

# ╔═╡ 88210300-8e1b-564b-8cbd-909b975164a6
begin
    hexa(k) = (260 + 85cos(π * (150 - 60(k - 1)) / 180), 165 - 85sin(π * (150 - 60(k - 1)) / 180))
    # carbonos 1–4: el dieno; 5–6: el dienófilo; 7: el metilo del isopreno (unido al 2)
    reactivos = simetrica(7, [(1, 2), (1, 2), (2, 3), (3, 4), (3, 4), (5, 6), (5, 6), (2, 7)];
        pos = vcat([hexa(k) for k in 1:6], [(260.0, -5.0)]))
    L_da = simetrica(6, [(1, 2), (1, 2), (2, 3), (3, 4), (3, 4), (5, 6), (5, 6)])
    K_da = simetrica(6, [(1, 2), (2, 3), (3, 4), (5, 6)])
    R_da = simetrica(6, [(1, 2), (2, 3), (3, 4), (5, 6), (2, 3), (4, 5), (6, 1)])
    # arista j ↦ sus dos flechas
    flechas_de(aristas) = vcat([[2j - 1, 2j] for j in aristas]...)
    diels_alder = Regla(morfismo(K_da, L_da; V = 1:6, A = flechas_de([1, 3, 4, 6])),
                        morfismo(K_da, R_da; V = 1:6, A = flechas_de([1, 2, 3, 4])))
    producto = reescribir(diels_alder, coincidencia(L_da, reactivos; V = 1:6, A = 1:14))
end

# ╔═╡ 0903082f-957a-5603-8f00-a2bca4989bb3
begin
    L_p, K_p = grafica(2, [1], [2]), grafica(2, Int[], Int[])
    R_p = grafica(3, [1, 3], [3, 2])
    poner_pasillo = Regla(morfismo(K_p, L_p; V = [1, 2], A = Int[]), morfismo(K_p, R_p; V = [1, 2], A = Int[]))
    calabozo = grafica(3, [1, 2, 3], [2, 3, 1]; nombres = ["Cuarto 1", "Cuarto 2", "Tesoro"], pos = [(130, 220), (390, 220), (260, 60)])
    reescribir(poner_pasillo, coincidencia(L_p, calabozo; V = [1, 2], A = [1]))
end

# ╔═╡ 0bfdb110-00fb-5e44-9d0e-47a1c877e629
cuadros(0:3; etiqueta = "rondas:", inicio = 2) do rondas
    G = grafica(3, [1, 2, 3], [2, 3, 1])
    for _ in 1:rondas, _ in 1:G.tam[:A]
        # la flecha 1 siempre es una de las originales: las nuevas quedan al final
        m = coincidencia(L_p, G; V = [G.fun[:src][1], G.fun[:tgt][1]], A = [1])
        G = reescribir(poner_pasillo, m).H
    end
    n = G.tam[:V]                                              # sigue las flechas desde el cuarto 1 y ponlos en rueda
    vuelta = accumulate((v, _) -> G.fun[:tgt][findfirst(==(v), G.fun[:src])], 1:n; init = G.fun[:src][findfirst(==(1), G.fun[:tgt])])
    rueda = [(260 + 125cos(2π * (findfirst(==(v), vuelta) - 1) / n - π / 2), 150 + 125sin(2π * (findfirst(==(v), vuelta) - 1) / n - π / 2)) for v in 1:n]
    juntar(HTML(lienzo_svg(svg_grafica(G; pos = rueda, r = n > 12 ? 11.0 : 13.0); ancho = 520, alto = 300, dice = en_palabras(G))), HTML("<div class=\"mini-titulo\"><b>$(G.tam[:V]) cuartos</b> y <b>$(G.tam[:A]) flechas</b>. ¿Es una gráfica válida? $(es_valida(G) ? "Sí: nada cuelga." : "No.")</div>"))
end

# ╔═╡ 0f002c83-8edc-5d43-a14e-ae75a6764114
begin
    "Resultado de una comprobación: cada ley con el número de casos revisados y de fallas."
    struct Comprobacion
        titulo::String
        filas::Vector{Tuple{String,Int,Int}}
    end
    todo_bien(c::Comprobacion) = all(f[3] == 0 for f in c.filas)
    Base.show(io::IO, ::MIME"text/html", c::Comprobacion) = print(io, html_comprobacion(c))
end;

# ╔═╡ 7eee9602-4f4d-592b-9fe5-f8cc65171684
let
    graficas = [romance, esqui, verano, triangulo_dirigido, trifuerza, hexagono, reglas]
    casos = [(G, k) for G in graficas for k in 1:6]
    fallas = count(((G, k),) -> length(morfismos(ciclo_de(k), G)) != traza(matriz(G)^k), casos)
    Comprobacion("contar con matrices = contar buscando",
        [("el número de morfismos *Cₖ* → *G* es la traza de *Mᵏ*, con *k* de 1 a 6 y $(length(graficas)) gráficas *G*", length(casos), fallas)])
end

# ╔═╡ ff1fe8ad-82dc-5eb9-97e3-9523f61ec58b
begin
    """
    Una categoría finita dada por extensión (Definición 5.7): objetos, TODAS sus flechas
    (cada una con `dom`, `cod` y un `dato`), la composición `componer(f, g) = f ⨟ g` y las identidades.
    """
    struct CategoriaFinita
        nombre::String
        objetos::Vector{Any}
        flechas::Vector{Any}
        componer::Function
        id::Function
    end

    "Revisa, caso por caso, los axiomas de categoría."
    function verificar_categoria(C::CategoriaFinita)
        cerrada = izq = der = asoc = 0
        fc = fi = fd = fa = 0
        for f in C.flechas
            izq += 1; C.componer(C.id(f.dom), f) == f || (fi += 1)       # id ⨟ f = f
            der += 1; C.componer(f, C.id(f.cod)) == f || (fd += 1)       # f ⨟ id = f
        end
        for f in C.flechas, g in C.flechas
            # solo pares componibles
            f.cod == g.dom || continue
            cerrada += 1
            fg = C.componer(f, g)
            (fg.dom == f.dom && fg.cod == g.cod && fg in C.flechas) || (fc += 1)
            for h in C.flechas
                g.cod == h.dom || continue
                asoc += 1
                # asociatividad
                C.componer(fg, h) == C.componer(f, C.componer(g, h)) || (fa += 1)
            end
        end
        Comprobacion("axiomas de categoría en *$(C.nombre)*", [
            ("la composición de flechas componibles es una flecha de la categoría", cerrada, fc),
            ("identidad por la izquierda: id ⨟ f = f", izq, fi),
            ("identidad por la derecha: f ⨟ id = f", der, fd),
            ("asociatividad: (f ⨟ g) ⨟ h = f ⨟ (g ⨟ h)", asoc, fa)])
    end
end;

# ╔═╡ af7c2c41-396d-5539-85e9-e8e2432f9404
begin
    un_punto, una_flecha = grafica(1, Int[], Int[]), grafica(2, [1], [2])
    # el punto cae al inicio (s) o al final (t)
    s_yo, t_yo = morfismos(un_punto, una_flecha)

    "Reconstruye `G` usando SOLO los morfismos que llegan a ella: nunca lee sus vectores `src` y `tgt`."
    function reconstruir(G)
        vertices = morfismos(un_punto, G)                       # V ≅ Hom(•, G)
        flechas = morfismos(una_flecha, G)                      # A ≅ Hom(•→•, G)
        cual(x) = findfirst(==(x), vertices)
        # src(a) = s ⨟ a
        grafica(length(vertices), [cual(componer(s_yo, a)) for a in flechas],
                                  # tgt(a) = t ⨟ a
                                  [cual(componer(t_yo, a)) for a in flechas])
    end

    let prueba = [romance, esqui, platos, reglas, trifuerza, hexagono, manos]
        Comprobacion("cada gráfica se reconstruye a partir de sus relaciones",
            [("`reconstruir(G)` es isomorfa a `G`", length(prueba), count(G -> !son_isomorfas(G, reconstruir(G)), prueba))])
    end
end

# ╔═╡ 0f07d7fd-b88b-5921-9cd9-fab29777aa2b
begin
    caja_cerrada = instancia(CUBO; Cara = 6, Arista = 12, Vertice = 8,
        arriba = [1, 2, 3, 4, 1, 12], derecha = [2, 5, 7, 9, 11, 6], abajo = [3, 6, 8, 10, 12, 8], izquierda = [4, 7, 9, 11, 5, 10],
        src = [1, 2, 3, 4, 2, 5, 3, 6, 4, 7, 1, 8], tgt = [2, 3, 4, 1, 5, 6, 6, 7, 7, 8, 8, 5])
    # Las 28 ecuaciones del libro: (camino, cara) = (camino, cara)
    ecuaciones_libro = [
        ([:arriba], 1) => ([:arriba], 5), ([:derecha], 1) => ([:arriba], 2), ([:abajo], 1) => ([:arriba], 3), ([:izquierda], 1) => ([:arriba], 4),
        ([:izquierda], 2) => ([:derecha], 3), ([:izquierda], 3) => ([:derecha], 4), ([:izquierda], 4) => ([:derecha], 5), ([:izquierda], 5) => ([:derecha], 2),
        ([:arriba], 6) => ([:abajo], 5), ([:derecha], 6) => ([:abajo], 2), ([:abajo], 6) => ([:abajo], 3), ([:izquierda], 6) => ([:abajo], 4),
        ([:arriba, :tgt], 1) => ([:derecha, :src], 1), ([:arriba, :tgt], 1) => ([:derecha, :src], 2),
        ([:derecha, :tgt], 1) => ([:abajo, :src], 1), ([:derecha, :tgt], 1) => ([:derecha, :src], 3),
        ([:abajo, :tgt], 1) => ([:izquierda, :src], 1), ([:abajo, :tgt], 1) => ([:derecha, :src], 4),
        ([:izquierda, :tgt], 1) => ([:arriba, :src], 1), ([:izquierda, :tgt], 1) => ([:derecha, :src], 5),
        ([:arriba, :tgt], 6) => ([:derecha, :src], 6), ([:arriba, :tgt], 6) => ([:derecha, :tgt], 2),
        ([:derecha, :tgt], 6) => ([:abajo, :src], 6), ([:derecha, :tgt], 6) => ([:derecha, :tgt], 3),
        ([:abajo, :tgt], 6) => ([:izquierda, :src], 6), ([:abajo, :tgt], 6) => ([:derecha, :tgt], 4),
        ([:izquierda, :tgt], 6) => ([:arriba, :src], 6), ([:izquierda, :tgt], 6) => ([:derecha, :tgt], 5)]
    fallas = count(e -> aplicar(caja_cerrada, e.first[1], e.first[2]) != aplicar(caja_cerrada, e.second[1], e.second[2]), ecuaciones_libro)
    Comprobacion("la caja cerrada es una instancia de `CUBO` y cumple las ecuaciones del libro",
        [("cada mapa es una función (no hay aristas ni vértices colgantes)", 6, length(errores(caja_cerrada))),
         ("las ecuaciones del libro se cumplen", length(ecuaciones_libro), fallas)])
end

# ╔═╡ 2270f5dc-5c33-5f20-a1bf-d56348893830
χ(caja_cerrada)

# ╔═╡ 6ed7fee1-db51-5eb8-83d8-67bfd6f0e12e
begin
    sin_fondo(X, caras) = instancia(CUBO; Cara = length(caras), Arista = 12, Vertice = 8,
        arriba = X.fun[:arriba][caras], derecha = X.fun[:derecha][caras], abajo = X.fun[:abajo][caras],
        izquierda = X.fun[:izquierda][caras], src = X.fun[:src], tgt = X.fun[:tgt])
    # tapa + cuatro paredes (todo menos el fondo)
    L_tapa = sin_fondo(caja_cerrada, 1:5)
    K_tapa = sin_fondo(caja_cerrada, 2:5)          # las cuatro paredes
    # R: las paredes, más una tapa nueva cuya arista de arriba es la bisagra 4 (= izquierda de la tapa vieja),
    # tres aristas nuevas (13, 14, 15) y dos vértices nuevos (9, 10)
    R_tapa = instancia(CUBO; Cara = 5, Arista = 15, Vertice = 10,
        arriba = [2, 3, 4, 1, 4], derecha = [5, 7, 9, 11, 13], abajo = [6, 8, 10, 12, 14], izquierda = [7, 9, 11, 5, 15],
        src = vcat(caja_cerrada.fun[:src], [1, 9, 10]), tgt = vcat(caja_cerrada.fun[:tgt], [9, 10, 4]))
    abrir_caja = Regla(morfismo(K_tapa, L_tapa; Cara = 2:5, Arista = 1:12, Vertice = 1:8),
                       morfismo(K_tapa, R_tapa; Cara = 1:4, Arista = 1:12, Vertice = 1:8))
    coincidencias_tapa = morfismos(L_tapa, caja_cerrada)
    caja_abierta = reescribir(abrir_caja, only(coincidencias_tapa))
end

# ╔═╡ 3777ceec-c5e7-59d7-96cd-8dd2afeb581a
let
    # R = K: no se agrega nada
    arrancar_tapa = Regla(abrir_caja.l, identidad(K_tapa))
    sin_tapa = reescribir(arrancar_tapa, only(coincidencias_tapa)).H
    revelar((; sin_tapa = χ(sin_tapa), sin_tapa_ni_fondo = χ(K_tapa)))
end

# ╔═╡ 82f57dab-1bcd-5a5b-a141-cce3f229293b
(; antes = χ(caja_cerrada), después = χ(caja_abierta.H), coincidencias = length(coincidencias_tapa))

# ╔═╡ b8be8b46-4d8e-5aed-8c3e-eabb183d898d
let
    n(X, Y; kw...) = length(morfismos(X, Y; kw...))
    fila(texto, pares...) = (texto, length(pares), count(((sale, dice),) -> sale != dice, pares))
    triangulo, camino, arista = simetrica(3, [(1, 2), (2, 3), (3, 1)]), simetrica(3, [(1, 2), (1, 3)]), simetrica(2, [(1, 2)])
    lado = morfismo(arista, triangulo; V = [1, 2], A = [1, 2])
    rombo = pegar(lado, lado).objeto
    Comprobacion("los números que afirma el texto son los que calcula Julia", [
        fila("capítulo 5: los rompecabezas 1 a 5 dan 3, 12, 3, 0 y 3",
            n(triangulo_dirigido, triangulo_dirigido; inyectivo = true) => 3, n(triangulo_dirigido, trifuerza; inyectivo = true) => 12,
            n(ida_y_vuelta, receptora) => 3, n(triangulo_dirigido, hexagono) => 0, n(hexagono, triangulo_dirigido) => 3),
        fila("capítulo 5: el rompecabezas 6 da 5, y el 7 da 7 con la figura y 16 con el código",
            n(hoja, estrella) => 5, n(reflexiva(2, [1], [2]), reflexiva(4, [1, 1, 1], [2, 3, 4])) => 7,
            n(reflexiva(2, [1, 1], [1, 2]), reflexiva(4, [1, 1, 1, 1, 4], [1, 2, 3, 4, 4])) => 16),
        fila("capítulo 6: dos triángulos pegados por una arista tienen 4 vértices y 5 aristas", rombo.tam[:V] => 4, rombo.tam[:A] ÷ 2 => 5),
        fila("capítulo 7: el camino cabe de 12 maneras en el triángulo, 6 de ellas inyectivas", n(camino, triangulo) => 12, n(camino, triangulo; inyectivo = true) => 6),
        fila("capítulo 8: `χ` vale 2 con la caja cerrada, 1 abierta y 0 sin tapa ni fondo", χ(caja_cerrada) => 2, χ(caja_abierta.H) => 1, χ(K_tapa) => 0)])
end

# ╔═╡ 2136c842-5c9c-548c-8372-ee80ddb6ffff
begin
    "La categoría de los conjuntos {1,…,n} (n en `tamaños`) y TODAS las funciones entre ellos."
    function conjuntos_finitos(tamaños)
        flechas = Any[]
        for n in tamaños, m in tamaños, v in Iterators.product(ntuple(_ -> 1:m, n)...)
            push!(flechas, (dom = n, cod = m, dato = collect(Int, v)))
        end
        CategoriaFinita("conjuntos {1,…,n} con n ∈ $(collect(tamaños))", collect(Any, tamaños), flechas,
            (f, g) -> (dom = f.dom, cod = g.cod, dato = g.dato[f.dato]),
            n -> (dom = n, cod = n, dato = collect(1:n)))
    end

    "Un conjunto parcialmente ordenado visto como categoría: una flecha a → b exactamente cuando a ≼ b."
    function orden_como_categoria(nombre, elementos, menor_o_igual)
        flechas = Any[(dom = a, cod = b, dato = nothing) for a in elementos for b in elementos if menor_o_igual(a, b)]
        CategoriaFinita(nombre, collect(Any, elementos), flechas,
            (f, g) -> (dom = f.dom, cod = g.cod, dato = nothing),
            a -> (dom = a, cod = a, dato = nothing))
    end

    "Unas cuantas instancias y TODOS los morfismos entre ellas: un trocito de 𝒞-Set."
    function categoria_de_instancias(nombre, instancias)
        flechas = Any[]
        for (i, X) in enumerate(instancias), (j, Y) in enumerate(instancias), α in morfismos(X, Y)
            push!(flechas, (dom = i, cod = j, dato = α))
        end
        CategoriaFinita(nombre, collect(Any, 1:length(instancias)), flechas,
            (f, g) -> (dom = f.dom, cod = g.cod, dato = componer(f.dato, g.dato)),
            i -> (dom = i, cod = i, dato = identidad(instancias[i])))
    end

    """
    Forma normal de un camino: usa cada ecuación como regla `izq → der` mientras se pueda.
    En los esquemas reflexivo y simétrico cada regla acorta el camino; en el semisimplicial no
    cambia el largo, pero baja el índice de la cara. En los tres el proceso termina y las reglas
    son confluentes, así que cada camino tiene UNA forma normal. (Un esquema cualquiera podría no
    portarse tan bien: decidir si dos caminos son iguales es, en general, un problema indecidible.)
    """
    function forma_normal(S::Esquema, camino::Vector{Symbol})
        c = copy(camino)
        cambio = true
        while cambio
            cambio = false
            for e in S.ecuaciones
                n = length(e.izq)
                for k in 1:(length(c) - n + 1)
                    if c[k:k+n-1] == e.izq
                        c = vcat(c[1:k-1], e.der, c[k+n:end])
                        cambio = true
                        break
                    end
                end
                cambio && break
            end
        end
        c
    end

    "Todos los caminos componibles de longitud ≤ L que salen de `desde`, con su objeto de llegada."
    function caminos(S::Esquema, desde::Symbol, L::Int)
        todos = [(Symbol[], desde)]
        frontera = [(Symbol[], desde)]
        for _ in 1:L
            nueva = Tuple{Vector{Symbol},Symbol}[]
            for (c, o) in frontera, f in S.flechas
                f.dom == o && push!(nueva, (vcat(c, f.nombre), f.cod))
            end
            append!(todos, nueva)
            frontera = nueva
        end
        todos
    end

    "Hom(a, b) en la categoría presentada por el esquema: caminos de a a b, salvo ecuaciones."
    hom_esquema(S::Esquema, a::Symbol, b::Symbol; L = 5) =
        unique([forma_normal(S, c) for (c, o) in caminos(S, a, L) if o == b])

    function categoria_del_esquema(S::Esquema)
        flechas = Any[(dom = a, cod = b, dato = c) for a in S.objetos for b in S.objetos for c in hom_esquema(S, a, b)]
        CategoriaFinita("la categoría presentada por el esquema de $(S.nombre)", collect(Any, S.objetos), flechas,
            (f, g) -> (dom = f.dom, cod = g.cod, dato = forma_normal(S, vcat(f.dato, g.dato))),
            o -> (dom = o, cod = o, dato = Symbol[]))
    end

    "Comprueba que una instancia es un funtor: manda caminos a funciones respetando composición e identidades."
    function verificar_funtor(X::Instancia; L = 4)
        S = X.esquema
        comp = ident = bien_def = 0
        fc = fi = fb = 0
        for a in S.objetos
            ident += 1
            all(aplicar(X, Symbol[], i) == i for i in 1:X.tam[a]) || (fi += 1)
            for (c, b) in caminos(S, a, L)
                bien_def += 1
                n = forma_normal(S, c)
                all(aplicar(X, c, i) == aplicar(X, n, i) for i in 1:X.tam[a]) || (fb += 1)
                for (c2, _) in caminos(S, b, 2)
                    comp += 1
                    all(aplicar(X, vcat(c, c2), i) == aplicar(X, c2, aplicar(X, c, i)) for i in 1:X.tam[a]) || (fc += 1)
                end
            end
        end
        Comprobacion("la instancia es un funtor de la categoría presentada por el esquema en **Set**", [
            ("respeta identidades: X(id) = id", ident, fi),
            ("respeta la composición: X(p ⨟ q) = X(p) ⨟ X(q)", comp, fc),
            ("está bien definida: caminos iguales en el esquema dan funciones iguales", bien_def, fb)])
    end
end;

# ╔═╡ 8701a574-e2a9-5c22-8be7-8d18144b4dc8
verificar_categoria(conjuntos_finitos([1, 2, 3]))

# ╔═╡ c725a938-3a66-57ae-8f3e-15a6b9861c59
verificar_categoria(orden_como_categoria("divisibilidad en {1,…,12}", 1:12, (a, b) -> b % a == 0))

# ╔═╡ 7150e339-678c-58ea-8a13-372d9e75b39d
verificar_categoria(categoria_de_instancias("cinco gráficas y todos sus morfismos",
    [verano, esqui, triangulo_dirigido, grafica(1, [1], [1]), grafica(2, [1], [2])]))

# ╔═╡ 3ed712f2-267e-5c08-bb6a-dfac92b50634
[texto_camino(c, :A) for c in hom_esquema(REFLEXIVA, :A, :A)]

# ╔═╡ 388e2772-0e13-52dd-bdc8-fd4ae19d3764
verificar_categoria(categoria_del_esquema(REFLEXIVA))

# ╔═╡ 892f98af-7e65-5ee4-b0e6-801afac9ef8a
verificar_funtor(reflexiva(2, [1], [2]))

# ╔═╡ 1479c3a0-b56e-54fe-8bf5-749682357566
begin
    # ═════════════ DIBUJOS DE SISTEMAS DINÁMICOS ═════════════
    "Anima una gráfica viva: el color de cada vértice cambia según `historia`."
    function animar_focos(G, historia, color_estado; paso = 0.9, ancho = 520, alto = 260)
        pos = encajar(posiciones_de(G), 0, 0, ancho, alto)
        r = RV + 4
        n = length(historia)
        dur = paso * n
        tiempos = join([string(round((k - 1) / n; digits = 4)) for k in 1:n], ";")
        lado = lado_del_nombre(G, geo_de_flechas(G, pos; r = r))
        io = IOBuffer()
        print(io, svg_grafica(G; pos = pos, r = r, color_a = a -> "var(--tinta-suave)", etiquetas = false))
        for v in 1:G.tam[:V]
            x, y = pos[v]
            colores = join([color_estado(v, h[v]) for h in historia], ";")
            print(io, nodo_svg(x, y; r = r, color = color_estado(v, historia[1][v]), borde = TINTA, grosor = 1.2,
                dentro = """<animate attributeName="fill" values="$colores" keyTimes="$tiempos" dur="$(dur)s" calcMode="discrete" repeatCount="indefinite"/>"""))
            print(io, etiqueta_vertice(G, v, x, y; lado = lado[v], r = r))
        end
        for k in 1:n                                            # el paso en que vamos
            visible = join([j == k ? 1 : 0 for j in 1:n], ";")
            print(io, """<text x="$(ancho - 12)" y="20" text-anchor="end" font-size="13" font-style="italic" fill="var(--tinta-suave)" font-family="$FUENTE_SVG" opacity="$(k == 1 ? 1 : 0)">paso $(k - 1)<animate attributeName="opacity" values="$visible" keyTimes="$tiempos" dur="$(dur)s" calcMode="discrete" repeatCount="indefinite"/></text>""")
        end
        HTML(lienzo_svg(String(take!(io)); ancho = ancho, alto = alto, anim = true, dice = "Animación de $n pasos. $(en_palabras(G))"))
    end

    "Un número para un eje: sin decimales si es entero."
    numero_eje(v) = isapprox(v, round(v); atol = 1e-9) ? string(round(Int, v)) : string(round(v; digits = 2))

    "Marcas con números redondos entre `a` y `b`: de 1 en 1, de 2 en 2, de 5 en 5, de 10 en 10…"
    function marcas(a, b)
        crudo = (b - a) / 3
        base = 10.0^floor(log10(crudo))
        paso = base * (crudo < 1.5base ? 1 : crudo < 3.5base ? 2 : crudo < 7.5base ? 5 : 10)
        [k * paso for k in ceil(Int, a / paso - 1e-9):floor(Int, b / paso + 1e-9)]
    end

    "Gráfica de líneas que se dibuja sola."
    function grafica_animada(t, series, nombres, colores; dur = 7.0, ylims = nothing, titulo = "", ejex = "tiempo", ejey = "", ancho = 600, alto = 300)
        W, H, m = ancho, alto, 46
        lo, hi = ylims === nothing ? (min(0.0, minimum(minimum.(series))), maximum(maximum.(series))) : ylims
        lo, hi = Float64(lo), Float64(hi)
        hi == lo && (hi = lo + 1)
        base = H - m + 6
        X(x) = m + (W - 2m + 10) * (x - first(t)) / (last(t) - first(t))
        Y(y) = base - (base - 26) * (y - lo) / (hi - lo)
        io = IOBuffer()
        print(io, """<line x1="$m" y1="$base" x2="$(W - m + 14)" y2="$base" stroke="$TINTA" stroke-width=".8"/><line x1="$m" y1="20" x2="$m" y2="$base" stroke="$TINTA" stroke-width=".8"/>""")
        lo < 0 < hi && print(io, """<line x1="$m" y1="$(f2(Y(0)))" x2="$(W - m + 14)" y2="$(f2(Y(0)))" stroke="$TENUE" stroke-dasharray="3 3"/>""")
        for v in marcas(lo, hi)
            print(io, """<line x1="$(m - 3)" y1="$(f2(Y(v)))" x2="$m" y2="$(f2(Y(v)))" stroke="$TINTA" stroke-width=".8"/>""", texto_svg(m - 7, Y(v) + 4, numero_eje(v); tam = 12, ancla = "end"))
        end
        for x in marcas(first(t), last(t))
            print(io, """<line x1="$(f2(X(x)))" y1="$base" x2="$(f2(X(x)))" y2="$(base + 3)" stroke="$TINTA" stroke-width=".8"/>""", texto_svg(X(x), base + 16, numero_eje(x); tam = 12))
        end
        print(io, texto_svg(W - m + 14, base + 30, ejex; tam = 13, ancla = "end", estilo = "italic"))
        isempty(ejey) || print(io, texto_svg(m + 5, 16, ejey; tam = 13, ancla = "start", estilo = "italic"))
        salto = max(1, length(t) ÷ 300)                         # 300 puntos bastan: la página pesa menos
        for (k, s) in enumerate(series)
            d = "M " * join(["$(f2(X(t[i]))) $(f2(Y(s[i])))" for i in unique(vcat(1:salto:length(s), length(s)))], " L ")
            print(io, """<path d="$d" fill="none" stroke="$(colores[k])" stroke-width="2" stroke-linejoin="round" pathLength="1" stroke-dasharray="1" stroke-dashoffset="0"><animate attributeName="stroke-dashoffset" values="1;0;0" keyTimes="0;0.8;1" dur="$(dur)s" repeatCount="indefinite"/></path>""")
            xl = W - m - 12 - 7.2maximum(length.(nombres))
            print(io, """<line x1="$(f2(xl - 26))" y1="$(10 + 17k)" x2="$(f2(xl - 6))" y2="$(10 + 17k)" stroke="$(colores[k])" stroke-width="2.2"/>""",
                texto_svg(xl, 14 + 17k, escapar_html(nombres[k]); tam = 13, ancla = "start"))
        end
        isempty(titulo) || print(io, texto_svg(W / 2 - 10, H - 4, escapar_html(titulo); tam = 13, estilo = "italic"))
        finales = join(["$(nombres[k]) termina en $(round(s[end]; digits = 1))" for (k, s) in enumerate(series)], "; ")
        HTML(lienzo_svg(String(take!(io)); ancho = W, alto = H, anim = true, quieto = 0.85dur, dice = "Gráfica en el tiempo. $titulo. $finales"))
    end

    """
    Retrato de fase: la trayectoria (x(t), y(t)) se dibuja sola y un punto la recorre. Con `campo` se ven
    las flechitas del campo vectorial y con `equilibrio` el punto donde todo se detiene.
    """
    function retrato_fase(xs, ys; dur = 7.0, nombres = ("x", "y"), color = "var(--c4)", campo = nothing, equilibrio = nothing, limites = nothing, ancho = 380, alto = 300)
        W, H, m = ancho, alto, 40
        x0, y0 = 0.0, 0.0
        x1, y1 = limites === nothing ? (maximum(xs) * 1.08, maximum(ys) * 1.08) : Float64.(limites)
        X(x) = m + (W - m - 14) * (x - x0) / (x1 - x0)
        Y(y) = H - m - (H - m - 14) * (y - y0) / (y1 - y0)
        id = "fase" * string(rand(UInt32); base = 16)
        salto = max(1, length(xs) ÷ 400)
        d = "M " * join(["$(f2(X(xs[i]))) $(f2(Y(ys[i])))" for i in unique(vcat(1:salto:length(xs), length(xs)))], " L ")
        io = IOBuffer()
        if campo !== nothing
            for i in 1:9, j in 1:7
                x, y = x0 + (x1 - x0) * (i - 0.5) / 9, y0 + (y1 - y0) * (j - 0.5) / 7
                equilibrio !== nothing && abs(X(x) - X(equilibrio[1])) < 44 && -12 < Y(y) - Y(equilibrio[2]) < 42 && continue   # ahí va el rótulo
                dx, dy = campo(x, y)
                ux, uy = unitario((X(dx) - X(0.0)), (Y(dy) - Y(0.0)))
                g = geo_flecha((X(x) - 8ux, Y(y) - 8uy), (X(x) + 8ux, Y(y) + 8uy), 0.0; r = 0.0)
                print(io, "<path d=\"", trazo(g), "\" stroke=\"$TENUE\" stroke-width=\"1.1\" fill=\"none\"/><path d=\"", punta(g; largo = 5, ancho = 2.3), "\" fill=\"$TENUE\"/>")
            end
        end
        print(io, """<line x1="$m" y1="$(H - m)" x2="$(W - 10)" y2="$(H - m)" stroke="$TINTA" stroke-width=".8"/><line x1="$m" y1="12" x2="$m" y2="$(H - m)" stroke="$TINTA" stroke-width=".8"/>""")
        for v in marcas(x0, x1)
            print(io, """<line x1="$(f2(X(v)))" y1="$(H - m)" x2="$(f2(X(v)))" y2="$(H - m + 3)" stroke="$TINTA" stroke-width=".8"/>""", texto_svg(X(v), H - m + 15, numero_eje(v); tam = 12))
        end
        for v in marcas(y0, y1)[2:end]                          # el 0 ya está en el otro eje
            print(io, """<line x1="$(m - 3)" y1="$(f2(Y(v)))" x2="$m" y2="$(f2(Y(v)))" stroke="$TINTA" stroke-width=".8"/>""", texto_svg(m - 6, Y(v) + 4, numero_eje(v); tam = 12, ancla = "end"))
        end
        print(io, texto_svg(W - 12, H - m + 31, nombres[1]; tam = 13, ancla = "end", estilo = "italic"), texto_svg(m + 6, 20, nombres[2]; tam = 13, ancla = "start", estilo = "italic"),
            """<path id="$id" d="$d" fill="none" stroke="$color" stroke-width="1.9" pathLength="1" stroke-dasharray="1" stroke-dashoffset="0"><animate attributeName="stroke-dashoffset" values="1;0;0" keyTimes="0;0.8;1" dur="$(dur)s" repeatCount="indefinite"/></path>
            <circle r="6" fill="$color" stroke="var(--borde-nodo)" stroke-width="1.6"><animateMotion dur="$(dur)s" repeatCount="indefinite" keyPoints="0;1;1" keyTimes="0;0.8;1" calcMode="linear"><mpath href="#$id"/></animateMotion></circle>""")
        if equilibrio !== nothing
            ex, ey = X(equilibrio[1]), Y(equilibrio[2])
            print(io, nodo_svg(ex, ey; r = 4.5, color = "var(--c1)"), texto_svg(ex, ey + 18, "equilibrio"; tam = 12.5, estilo = "italic", color = "var(--c1)", clase = "con-halo"),
                texto_svg(ex, ey + 32, "($(numero_eje(equilibrio[1])), $(numero_eje(equilibrio[2])))"; tam = 12.5, color = "var(--c1)", clase = "con-halo"))
        end
        HTML(lienzo_svg(String(take!(io)); ancho = W, alto = H, anim = true, quieto = 0.6dur, dice = "Retrato de fase de $(nombres[1]) y $(nombres[2])"))
    end

    """
        mapa_de_destinos(es_feliz, xs, ys; ejex, ejey, marca, linea, frontera)

    Un cuadrito por cada pareja (x, y), pintado según cómo termina la simulación que empieza ahí.
    `marca` rodea una pareja, `linea` señala una columna y `frontera(y)` dibuja una curva encima.
    """
    function mapa_de_destinos(es_feliz, xs, ys; ejex = "x", ejey = "y", rayas_x = xs[1:end÷4:end], rayas_y = ys[1:end÷4:end], marca = nothing, linea = nothing, frontera = nothing)
        W, H, m = 560, 320, 52
        nx, ny = length(xs), length(ys)
        cw, ch = (W - m - 16) / nx, (H - m - 20) / ny
        X(i) = m + cw * (i - 1)
        Y(j) = H - m - ch * j
        io = IOBuffer()
        for (j, y) in enumerate(ys)                             # en cada renglón, un solo rectángulo por tramo del mismo color
            fila, i = [es_feliz(x, y) for x in xs], 1
            while i <= nx
                k = i
                while k < nx && fila[k + 1] == fila[i]; k += 1; end
                print(io, """<rect x="$(f2(X(i)))" y="$(f2(Y(j)))" width="$(f2(cw * (k - i + 1)))" height="$(f2(ch))" shape-rendering="crispEdges" fill="$(fila[i] ? "var(--c5)" : "var(--c2)")" fill-opacity="$(fila[i] ? 0.75 : 0.6)"/>""")
                i = k + 1
            end
        end
        print(io, "<path d=\"", join(["M $(f2(X(i))) $(f2(Y(ny))) V $(H - m)" for i in 2:nx], " "), " ", join(["M $m $(f2(Y(j))) H $(f2(X(nx + 1)))" for j in 1:ny-1], " "),
            "\" stroke=\"var(--main-bg-color, #fff)\" stroke-width=\".6\" stroke-opacity=\".45\"/>")    # la cuadrícula: un cuadrito por simulación
        en_x(x) = m + cw * ((x - first(xs)) / step(xs) + 0.5)
        en_y(y) = H - m - ch * ((y - first(ys)) / step(ys) + 0.5)
        for x in rayas_x
            print(io, texto_svg(en_x(x), H - m + 16, numero_eje(x); tam = 12))
        end
        for y in rayas_y
            print(io, texto_svg(m - 7, en_y(y) + 4, numero_eje(y); tam = 12, ancla = "end"))
        end
        print(io, texto_svg(W - 16, H - m + 34, ejex; tam = 13, ancla = "end", estilo = "italic"), texto_svg(m, 14, ejey; tam = 13, ancla = "start", estilo = "italic"),
            """<rect x="$(W - 262)" y="4" width="12" height="12" fill="var(--c5)" fill-opacity=".75"/>""", texto_svg(W - 246, 14, "terminan felices"; tam = 13, ancla = "start"),
            """<rect x="$(W - 134)" y="4" width="12" height="12" fill="var(--c2)" fill-opacity=".6"/>""", texto_svg(W - 118, 14, "de mal humor"; tam = 13, ancla = "start"))
        if linea !== nothing
            i = argmin(abs.(xs .- linea))
            print(io, """<rect x="$(f2(X(i)))" y="$(f2(Y(ny)))" width="$(f2(cw))" height="$(f2(ch * ny))" fill="none" stroke="$TINTA" stroke-width="1.4" stroke-dasharray="4 3"/>""")
        end
        if frontera !== nothing
            puntos = [(en_x(frontera(y)), en_y(y)) for y in range(first(ys), last(ys); length = 80) if first(xs) <= frontera(y) <= last(xs)]
            print(io, "<path d=\"M ", join(["$(f2(x)) $(f2(y))" for (x, y) in puntos], " L "), "\" fill=\"none\" stroke=\"$TINTA\" stroke-width=\"2.2\"/>")
        end
        if marca !== nothing
            i, j = argmin(abs.(xs .- marca[1])), argmin(abs.(ys .- marca[2]))
            print(io, nodo_svg(X(i) + cw / 2, Y(j) + ch / 2; r = 6, color = "none", borde = TINTA, grosor = 2.4))
        end
        HTML(lienzo_svg(String(take!(io)); ancho = W, alto = H, dice = "Mapa: para cada $ejex y cada $ejey, cómo terminan"))
    end

    "Dibuja un diagrama de cableado no dirigido: cajas abajo, uniones arriba, cables entre ellos."
    function dibujar_diagrama(d, nombres_cajas; titulo = "")
        W, H = 600, 290
        uniones = unique(vcat(d.exterior, d.cajas...))
        nu, nb = length(uniones), length(d.cajas)
        ux = Dict(u => 70 + (W - 140) * (k - 0.5) / nu for (k, u) in enumerate(uniones))
        col = Dict(u => color_de(k) for (k, u) in enumerate(uniones))
        uy = 105.0
        io = IOBuffer()
        print(io, """<rect x="18" y="34" width="$(W - 36)" height="$(H - 52)" rx="6" fill="none" stroke="$TINTA" stroke-width="1.1" stroke-dasharray="6 4"/>""")
        isempty(titulo) || print(io, texto_svg(22, 22, escapar_html(titulo); tam = 15, ancla = "start", estilo = "italic"))
        bw = min(140.0, (W - 60) / nb - 10)
        for (b, cables) in enumerate(d.cajas)
            cx = 30 + (W - 60) * (b - 0.5) / nb
            bx, by = cx - bw / 2, 190.0
            for (k, u) in enumerate(cables)
                px = bx + bw * k / (length(cables) + 1)
                print(io, """<path d="M $(f2(px)) $(f2(by)) C $(f2(px)) $(f2(by - 45)), $(f2(ux[u])) $(f2(uy + 45)), $(f2(ux[u])) $(f2(uy))" fill="none" stroke="$(col[u])" stroke-width="1.8"/>""",
                    nodo_svg(px, by; r = 3.5, color = col[u], borde = "none"))
            end
            print(io, """<rect x="$(f2(bx))" y="$(f2(by))" width="$(f2(bw))" height="52" rx="3" fill="var(--pieza-2)" stroke="$TINTA" stroke-width="1.2"/>""")
            renglones = split(nombres_cajas[b], "\n")
            for (j, s) in enumerate(renglones)
                print(io, texto_svg(cx, by + 31 + 16 * (j - (length(renglones) + 1) / 2), escapar_html(s); tam = 14, estilo = "italic"))
            end
        end
        for u in d.exterior
            print(io, """<line x1="$(f2(ux[u]))" y1="$(f2(uy))" x2="$(f2(ux[u]))" y2="34" stroke="$(col[u])" stroke-width="1.8"/>""", nodo_svg(ux[u], 34; r = 4, color = col[u], borde = "none"))
        end
        for u in uniones
            print(io, nodo_svg(ux[u], uy; r = 8, color = col[u]), texto_svg(ux[u] + 12, uy - 10, u; tam = 14, ancla = "start", estilo = "italic", color = col[u]))
        end
        HTML(lienzo_svg(String(take!(io)); ancho = W, alto = H, dice = "Diagrama de cableado: " * join(["la caja «$(replace(nombres_cajas[b], "\n" => " "))» usa $(join(cables, " y "))" for (b, cables) in enumerate(d.cajas)], "; ")))
    end

    "Cómo se muestra un sistema abierto."
    html_sistema(s) = string("""<div class="instancia"><div class="instancia-titulo">Sistema abierto <span class="ok">$(cuantos(length(s.estados), "estado", "estados")) · $(cuantos(length(s.puertos), "puerto", "puertos"))</span></div><div class="tx">Estados: """,
        join(["<i>$e</i>" for e in s.estados], ", "), ". Puertos expuestos: ",
        join(["<i>$(s.estados[p])</i>" for p in s.puertos], ", "), ".</div></div>")
end;

# ╔═╡ 5b06b190-134f-5afe-8f68-166567def24a
let
    foco = grafica(1, Int[], Int[]; nombres = ["foco"])
    parpadeo(v, x, entradas) = !x                     # ρ(x) = ¬x
    historia = simular_en_grafica(foco, [true], parpadeo, 7)
    animar_focos(foco, historia, (v, x) -> x ? "#f2c14e" : "#3a3a44"; alto = 200)
end

# ╔═╡ 285abcd7-a273-5ca8-8892-4d1c554e4b5e
cuadros(["prendido y apagado", "los dos prendidos"]; etiqueta = "estado inicial:") do inicio
    cadena = grafica(2, [1, 2], [2, 1]; nombres = ["foco 1", "foco 2"])
    copiar(v, x, entradas) = entradas[1]               # ρ(x, (y)) = y
    x₀ = inicio == "los dos prendidos" ? [true, true] : [true, false]
    animar_focos(cadena, simular_en_grafica(cadena, x₀, copiar, 7), (v, x) -> x ? "#f2c14e" : "#3a3a44"; alto = 170)
end

# ╔═╡ 7ae4fcf3-f18f-5b46-a859-5c6fdfa473c8
let
    ciclo = grafica(3, [1, 2, 3], [2, 3, 1]; nombres = ["verde", "amarillo", "rojo"], pos = [(130, 190), (260, 70), (390, 190)])
    copiar(v, x, entradas) = entradas[1]
    colores = ["#2b9348", "#f2c14e", "#d62828"]
    animar_focos(ciclo, simular_en_grafica(ciclo, [true, false, false], copiar, 8), (v, x) -> x ? colores[v] : "#3a3a44")
end

# ╔═╡ ed00967c-0cab-56e8-9171-b782d54d2350
let
    seis_focos = grafica(6, 1:6, [2:6; 1]; pos = [(260 + 170cos(π * (k - 1) / 3 - 2π / 3), 130 + 85sin(π * (k - 1) / 3 - 2π / 3)) for k in 1:6])
    copiar(v, x, entradas) = entradas[1]
    revelar(animar_focos(seis_focos, simular_en_grafica(seis_focos, [true, false, false, true, false, false], copiar, 5), (v, x) -> x ? "#f2c14e" : "#3a3a44");
        titulo = "Ver los seis focos")
end

# ╔═╡ 5c632507-59c0-55b3-a38e-bc0674b46355
let
    G = grafica(4, [1, 1, 1], [2, 3, 4]; nombres = ["controlador", "rojo", "amarillo", "verde"],
                pos = [(260, 60), (140, 210), (260, 210), (380, 210)])
    ROJO, AMARILLO, VERDE = (true, false, false), (false, true, false), (false, false, true)
    function regla(v, x, entradas)
        v == 1 || return entradas[1][v - 1]            # cada foco copia su componente
        x == ROJO ? VERDE : x == VERDE ? AMARILLO : ROJO   # «cualquier otra» ↦ rojo
    end
    x₀ = Any[ROJO, false, true, false]
    colores = ["#d62828", "#f2c14e", "#2b9348"]
    pinta(v, x) = v == 1 ? colores[findfirst(collect(x))] : (x ? colores[v - 1] : "#3a3a44")
    animar_focos(G, simular_en_grafica(G, x₀, regla, 9), pinta)
end

# ╔═╡ 4c84594e-c3e9-5a47-b6f7-3fd83babcf89
let
    solos = grafica(2, Int[], Int[]; nombres = ["Kiki", "Bouba"])
    calma = [0.05, 0.03]
    F(v, x, entradas) = -calma[v] * x                 # ẋ = −c x
    h = 0.1
    H = simular_continuo(solos, [4.5, -4.5], F, h, 1000)
    grafica_animada(0:h:100, [getindex.(H, 1), getindex.(H, 2)], ["Kiki", "Bouba"], color_de.([7, 2]);
        ylims = (-5, 5), ejey = "ánimo", titulo = "Kiki y Bouba, cada quien por su lado (100 minutos)")
end

# ╔═╡ 1bde0fc1-1451-51b5-9713-92c95c25e26b
let
    h = 0.1
    H = simular_continuo(kb, [Float64(animo_kiki), -2.8], ánimo_kb(parametros_kb(susc_kiki)), h, 1000)
    grafica_animada(0:h:100, [getindex.(H, 1), getindex.(H, 2)], ["Kiki", "Bouba"], color_de.([7, 2]);
        ylims = (-5, 5), ejey = "ánimo", titulo = "Kiki y Bouba platicando (100 minutos)")
end

# ╔═╡ 863ee743-c923-5f8a-a50b-82db7a83b39e
cuadros([(4.5, 0.2), (3.5, 0.2), (3.5, 0.02)]; etiqueta = "caso:", nombre = p -> "Kiki empieza en $(p[1]) con susceptibilidad $(p[2])") do (k0, sK)
    H = simular_continuo(kb, [k0, -2.8], ánimo_kb(parametros_kb(sK)), 0.1, 1000)
    grafica_animada(0:0.1:100, [getindex.(H, 1), getindex.(H, 2)], ["Kiki", "Bouba"], color_de.([7, 2]); ylims = (-5, 5), ejey = "ánimo", ejex = "minutos")
end

# ╔═╡ f10cd6d7-07bf-52fc-807b-4c9fb335c648
figura(mapa_de_destinos(-5:0.25:5, 0.01:0.01:0.4, ejex = "ánimo inicial de Kiki", ejey = "susceptibilidad de Kiki", rayas_x = -4:2:4, rayas_y = 0.1:0.1:0.4, linea = 3.5, marca = (animo_kiki, susc_kiki),
    frontera = sK -> frontera_kb(sK)) do k0, sK
        k, b = simular_continuo(kb, [k0, -2.8], ánimo_kb(parametros_kb(sK)), 0.1, 1000)[end]
        k > 0 && b > 0
    end, "2.1", "¿Cómo termina la plática? Cada cuadrito es una simulación de 100 minutos. El círculo marca los valores de los deslizadores; la curva es la frontera exacta de la Proposición 2.4.")

# ╔═╡ a273256e-27fa-5283-96bc-bf7d5da43daf
let
    G = grafica(3, [1, 2, 2, 3], [2, 1, 3, 3]; nombres = ["Kiki", "Bouba", "equipo"], pos = [(110, 150), (260, 150), (410, 150)])
    p = parametros_kb(0.2)
    ánimo = ánimo_kb(p)
    # El equipo sigue la regla de Bouba (así está en el código del libro), con lo que le llega de Bouba
    F(v, x, entradas) = v == 3 ? ánimo(2, x, entradas[1:1]) : ánimo(v, x, entradas)
    h = 0.1
    H = simular_continuo(G, [4.5, -2.8, 0.5], F, h, 1000)
    juntar(dibujar(G; alto = 120),
        grafica_animada(0:h:100, [getindex.(H, 1), getindex.(H, 2), 0.6 .* getindex.(H, 3)], ["Kiki", "Bouba", "equipo (lo que muestra)"],
            color_de.([7, 2, 3]); ylims = (-3, 5), ejey = "ánimo", titulo = "La vida de Bouba"))
end

# ╔═╡ 656be427-9d54-5c11-95d4-6007e3438726
begin
    "Un sistema abierto que comparte recursos (Definición 9.1): estados `S`, campo `v : ℝˢ → ℝˢ` y puertos `p : M → S`."
    struct Sistema
        estados::Vector{Symbol}
        campo::Function
        puertos::Vector{Int}
    end
    # así se muestra
    Base.show(io::IO, ::MIME"text/html", s::Sistema) = print(io, html_sistema(s))

    "Un diagrama de cableado no dirigido: a qué unión va cada puerto de cada caja, y qué uniones se exponen."
    struct Diagrama
        cajas::Vector{Vector{Symbol}}
        exterior::Vector{Symbol}
    end

    """
        componer_sistemas(d, sistemas)

    El álgebra `Dynam` de la tesis (Definición 9.3): los estados del total son el PUSHOUT de
    `S ← M → J`; el campo total es la suma de los campos empujados, `v = Σᵢ (qᵢ)₊ ∘ vᵢ ∘ (qᵢ)*`.
    """
    function componer_sistemas(d::Diagrama, sistemas::Vector{Sistema})
        length(d.cajas) == length(sistemas) || error("Hay $(length(d.cajas)) cajas y $(length(sistemas)) sistemas.")
        uniones = unique(vcat(d.exterior, d.cajas...))
        desplaz = cumsum(vcat(0, [length(s.estados) for s in sistemas]))
        n = desplaz[end] + length(uniones)
        # unión-búsqueda: el pushout
        padre = collect(1:n)
        raiz(a) = (while padre[a] != a; a = padre[a]; end; a)
        unir(a, b) = (ra = raiz(a); rb = raiz(b); ra != rb && (padre[max(ra, rb)] = min(ra, rb)))
        indice_union = Dict(u => desplaz[end] + k for (k, u) in enumerate(uniones))
        for (b, (cables, s)) in enumerate(zip(d.cajas, sistemas))
            length(cables) == length(s.puertos) || error("La caja $b tiene $(length(s.puertos)) puertos pero el diagrama le conecta $(length(cables)).")
            for (k, u) in enumerate(cables)
                unir(desplaz[b] + s.puertos[k], indice_union[u])
            end
        end
        clase = Dict{Int,Int}()
        num = [get!(clase, raiz(a), length(clase) + 1) for a in 1:n]
        nombres = Vector{Symbol}(undef, length(clase))
        for (b, s) in enumerate(sistemas), (k, e) in enumerate(s.estados)
            nombres[num[desplaz[b] + k]] = e
        end
        for (u, i) in indice_union
            nombres[num[i]] = u
        end
        q = [num[desplaz[b]+1:desplaz[b]+length(s.estados)] for (b, s) in enumerate(sistemas)]
        function campo_total(x)
            y = zeros(eltype(x), length(x))
            for (b, s) in enumerate(sistemas)
                vb = s.campo(x[q[b]])                          # jalar (q*) y evaluar
                for (k, c) in enumerate(q[b])
                    y[c] += vb[k]                              # empujar (q₊) y SUMAR
                end
            end
            y
        end
        Sistema(nombres, campo_total, [num[indice_union[u]] for u in d.exterior])
    end
end;

# ╔═╡ cd405b83-d024-58a1-bf1c-def67ea5af96
begin
    crecen_conejos = Sistema([:conejos], x -> [lv_alfa * x[1]], [1])
    cazan = Sistema([:conejos, :zorros], x -> [-lv_beta * x[1] * x[2], lv_gamma * x[1] * x[2]], [1, 2])
    mueren_zorros = Sistema([:zorros], x -> [-lv_delta * x[1]], [1])
    diagrama_lv = Diagrama([[:conejos], [:conejos, :zorros], [:zorros]], [:conejos, :zorros])
    lotka_volterra = componer_sistemas(diagrama_lv, [crecen_conejos, cazan, mueren_zorros])
end

# ╔═╡ a3248da9-8081-5e75-b174-ac37b29195f7
begin
    "Runge–Kutta de orden 4 con paso `h`."
    function rk4(s::Sistema, x0::Vector{Float64}, h::Float64, pasos::Int)
        X = zeros(pasos + 1, length(x0)); X[1, :] = x0
        x = copy(x0)
        for t in 1:pasos
            k1 = s.campo(x); k2 = s.campo(x .+ h / 2 .* k1)
            k3 = s.campo(x .+ h / 2 .* k2); k4 = s.campo(x .+ h .* k3)
            x = x .+ h / 6 .* (k1 .+ 2k2 .+ 2k3 .+ k4)
            X[t+1, :] = x
        end
        X
    end
    indice_estado(s::Sistema, nombre::Symbol) = findfirst(==(nombre), s.estados)

    "Resuelve `s` con Runge–Kutta. `inicio` lleva parejas `:estado => valor`; regresa una serie por estado, en ese orden."
    function resolver(s::Sistema, inicio; h = 0.05, hasta = 20)
        columnas = [indice_estado(s, estado) for (estado, _) in inicio]
        x0 = zeros(length(columnas)); x0[columnas] = last.(inicio)
        X = rk4(s, x0, h, round(Int, hasta / h))
        [X[:, k] for k in columnas]
    end
    "El campo de un sistema de dos estados como función del punto `(p, q)` del plano `(a, b)`."
    function en_el_plano(s::Sistema, a::Symbol, b::Symbol)
        i, j = indice_estado(s, a), indice_estado(s, b)
        (p, q) -> (x = zeros(2); x[i] = p; x[j] = q; s.campo(x)[[i, j]])
    end

    "Método de Euler: el sistema continuo `v` se vuelve el discreto `x ↦ x + h·v(x)`."
    euler(s::Sistema, h) = Sistema(s.estados, x -> x .+ h .* s.campo(x), s.puertos)
    "Composición de sistemas DISCRETOS (tesis, Teorema 3.2.4): `u = 1 + Σ q₊ ∘ (uᵢ − 1) ∘ q*`."
    function componer_discretos(d::Diagrama, sistemas::Vector{Sistema})
        incrementos = [Sistema(s.estados, x -> s.campo(x) .- x, s.puertos) for s in sistemas]
        total = componer_sistemas(d, incrementos)
        Sistema(total.estados, x -> x .+ total.campo(x), total.puertos)
    end
end;

# ╔═╡ 39e8f582-373e-5ca1-ba01-a5590c5bec7f
let
    r, z = indice_estado(lotka_volterra, :conejos), indice_estado(lotka_volterra, :zorros)
    fallas, casos = 0, 500
    for _ in 1:casos
        x = 30 .* rand(2)
        esperado = [lv_alfa * x[r] - lv_beta * x[r] * x[z], lv_gamma * x[r] * x[z] - lv_delta * x[z]]
        y = lotka_volterra.campo(x)
        maximum(abs.([y[r], y[z]] .- esperado)) < 1e-9 || (fallas += 1)
    end
    Comprobacion("La composición da las ecuaciones de Lotka–Volterra",
        [("ṙ = αr − βrz  y  ż = γrz − δz  en puntos al azar", casos, fallas)])
end

# ╔═╡ 9768319a-a82c-5cb9-ade3-537f5099bd38
dibujar_diagrama(diagrama_lv, ["crecen conejos", "zorros cazan", "mueren zorros"]; titulo = "Lotka–Volterra")

# ╔═╡ f91e3feb-a4d8-5b34-802b-01bd72e8136f
let
    conejos, zorros = resolver(lotka_volterra, [:conejos => 20.0, :zorros => 8.0]; hasta = 30)
    juntar(
        grafica_animada(0:0.05:30, [conejos, zorros], ["conejos", "zorros"],
            color_de.([5, 1]); titulo = "Poblaciones", alto = 260),
        retrato_fase(conejos, zorros; nombres = ("conejos", "zorros"),
            campo = en_el_plano(lotka_volterra, :conejos, :zorros),
            equilibrio = (lv_delta / lv_gamma, lv_alfa / lv_beta), ancho = 460, alto = 320))
end

# ╔═╡ 3fe0f221-e05a-57c9-85b9-ed512ba965d5
cuadros(0.3:0.15:1.05; etiqueta = "δ (mueren los zorros):", inicio = 0.6) do δ
    otra_pieza = Sistema([:zorros], x -> [-δ * x[1]], [1])  # lo único que cambia
    lv = componer_sistemas(diagrama_lv, [crecen_conejos, cazan, otra_pieza])
    centro = (δ / lv_gamma, lv_alfa / lv_beta)
    conejos, zorros = resolver(lv, [:conejos => centro[1] + 8, :zorros => centro[2]])
    retrato_fase(conejos, zorros; nombres = ("conejos", "zorros"),
        campo = en_el_plano(lv, :conejos, :zorros), equilibrio = centro,
        limites = (1.05 / lv_gamma + 20, 2.2centro[2]), ancho = 460, alto = 320)
end

# ╔═╡ df4bdd27-92a4-579f-8024-acf14b2e7f2b
begin
    piezas_tierra = [
        # crecen conejos
        Sistema([:conejos], x -> [0.8x[1]], [1]),
        # zorros cazan conejos
        Sistema([:conejos, :zorros], x -> [-0.04x[1] * x[2], 0.02x[1] * x[2]], [1, 2]),
        # halcones cazan conejos
        Sistema([:conejos, :halcones], x -> [-0.03x[1] * x[2], 0.01x[1] * x[2]], [1, 2]),
        # mueren zorros
        Sistema([:zorros], x -> [-0.4x[1]], [1]),
        # mueren halcones
        Sistema([:halcones], x -> [-0.3x[1]], [1]),
    ]
    piezas_rio = [
        # crecen peces
        Sistema([:peces], x -> [0.6x[1]], [1]),
        # halcones pescan
        Sistema([:peces, :halcones], x -> [-0.03x[1] * x[2], 0.01x[1] * x[2]], [1, 2]),
    ]
    diagrama_tierra = Diagrama([[:conejos], [:conejos, :zorros], [:conejos, :halcones], [:zorros], [:halcones]], [:conejos, :zorros, :halcones])
    diagrama_rio = Diagrama([[:peces], [:peces, :halcones]], [:peces, :halcones])
    diagrama_total = Diagrama([[:conejos, :zorros, :halcones], [:peces, :halcones]], [:conejos, :zorros, :halcones, :peces])
    diagrama_plano = Diagrama(vcat(diagrama_tierra.cajas, diagrama_rio.cajas), [:conejos, :zorros, :halcones, :peces])

    # Estrategia 1: primero los subsistemas, luego el total
    eco_jerarquico = componer_sistemas(diagrama_total,
        [componer_sistemas(diagrama_tierra, piezas_tierra), componer_sistemas(diagrama_rio, piezas_rio)])
    # Estrategia 2: todo de un golpe
    eco_plano = componer_sistemas(diagrama_plano, vcat(piezas_tierra, piezas_rio))
    juntar(dibujar_diagrama(diagrama_tierra, ["conejos\ncrecen", "zorros\ncazan", "halcones\ncazan", "zorros\nmueren", "halcones\nmueren"]; titulo = "Tierra"),
           dibujar_diagrama(diagrama_rio, ["peces crecen", "halcones pescan"]; titulo = "Río"))
end

# ╔═╡ 6a0032dc-57cd-53f6-a823-20df1aba0d31
let
    especies = [:conejos, :zorros, :halcones, :peces]
    ij = [indice_estado(eco_jerarquico, e) for e in especies]
    ip = [indice_estado(eco_plano, e) for e in especies]
    fallas, casos, peor = 0, 500, 0.0
    for _ in 1:casos
        x = 50 .* rand(4)                       # un estado al azar, por especie
        xj, xp = zeros(4), zeros(4)
        xj[ij] = x; xp[ip] = x
        d = maximum(abs.(eco_jerarquico.campo(xj)[ij] .- eco_plano.campo(xp)[ip]))
        peor = max(peor, d)
        d < 1e-9 || (fallas += 1)
    end
    Comprobacion("Componer por partes = componer de un golpe (diferencia máxima: $(round(peor; sigdigits = 2)))",
        [("Mismo campo vectorial en estados al azar", casos, fallas)])
end

# ╔═╡ 7c10b3f4-ca42-5309-bc09-89b9232fbaf6
let
    h = 0.05
    todas = vcat(piezas_tierra, piezas_rio)
    discretizar_despues = euler(componer_sistemas(diagrama_plano, todas), h)
    discretizar_antes = componer_discretos(diagrama_plano, [euler(s, h) for s in todas])
    fallas, casos, peor = 0, 500, 0.0
    for _ in 1:casos
        x = 50 .* rand(4)
        d = maximum(abs.(discretizar_despues.campo(x) .- discretizar_antes.campo(x)))
        peor = max(peor, d)
        d < 1e-9 || (fallas += 1)
    end
    Comprobacion("Euler(componer) = componer(Euler) (diferencia máxima: $(round(peor; sigdigits = 2)), puro redondeo)",
        [("Mismo paso discreto en estados al azar", casos, fallas)])
end

# ╔═╡ 1d126724-7b96-5597-a9ae-5600d210f724
dibujar_diagrama(diagrama_total, ["tierra", "río"]; titulo = "Ecosistema = tierra + río, pegados por los halcones")

# ╔═╡ 7802185c-2ae6-53d3-8128-a176b5a66f6b
let
    especies = [:conejos, :zorros, :halcones, :peces]
    x0 = zeros(4)
    x0[[indice_estado(eco_jerarquico, e) for e in especies]] = [30.0, 10.0, 5.0, 30.0]
    X = rk4(eco_jerarquico, x0, 0.05, 1200)
    grafica_animada(0:0.05:60, [X[:, indice_estado(eco_jerarquico, e)] for e in especies], string.(especies),
        color_de.([5, 1, 2, 6]); titulo = "El ecosistema completo", dur = 10)
end

# ╔═╡ 78ac9885-3b5c-549d-8edb-ba7f009d443a
begin
    "El sistema de la transición `t` de la red `P`, con tasa `k` (Definición 9.5)."
    function pieza(P, t, k)
        consume = P.fun[:is][P.fun[:it] .== t]
        produce = P.fun[:os][P.fun[:ot] .== t]
        toca = sort(unique([consume; produce]))
        cambio = [count(==(s), produce) - count(==(s), consume) for s in toca]
        factores = Int[findfirst(==(s), toca) for s in consume]
        Sistema(Symbol.(P.nombres[toca]), x -> cambio .* (k * prod(x[factores])),
            eachindex(toca))
    end

    "Una caja por transición y una unión por lugar: el diagrama sale de la red."
    function cobrar_vida(P, tasas)
        piezas = [pieza(P, t, k) for (t, k) in enumerate(tasas)]
        lugares = Symbol.(P.nombres[1:P.tam[:S]])
        diagrama = Diagrama([p.estados for p in piezas], lugares)
        (; diagrama, sistema = componer_sistemas(diagrama, piezas))
    end

    dibujar_diagrama(cobrar_vida(sir, [2.5, 1.0]).diagrama, ["infección", "recuperación"];
        titulo = "El modelo SIR, leído de su red de Petri")
end

# ╔═╡ d1885993-74b6-5f64-9fec-10a34247096a
let
    β, γ = 2.5, 1.0
    epidemia = cobrar_vida(sir, [β, γ]).sistema
    orden = [indice_estado(epidemia, lugar) for lugar in (:S, :I, :R)]
    casos, fallas, fugas = 500, 0, 0
    for _ in 1:casos
        S, I, R = rand(3)
        x = zeros(3); x[orden] = [S, I, R]
        cambio = epidemia.campo(x)
        # Kermack y McKendrick, 1927
        libro = [-β * S * I, β * S * I - γ * I, γ * I]
        maximum(abs.(cambio[orden] .- libro)) < 1e-12 || (fallas += 1)
        abs(sum(cambio)) < 1e-12 || (fugas += 1)
    end
    Comprobacion("la red compuesta da el modelo SIR de los libros", [
        ("`S′ = −βSI`, `I′ = βSI − γI` y `R′ = γI` en puntos al azar", casos, fallas),
        ("la población total `S + I + R` no cambia", casos, fugas)])
end

# ╔═╡ 4ba7e1cd-2fed-5591-b3ff-bfee18e487e5
let
    epidemia = cobrar_vida(sir, [2.5, 1.0]).sistema
    S, I, _ = resolver(epidemia, [:S => 0.99, :I => 0.01, :R => 0.0]; h = 0.001)
    revelar((; susceptibles_en_el_pico = "$(round(100S[argmax(I)]; digits = 1)) %"))
end

# ╔═╡ b2297747-0d46-5d2c-b6a8-b9a145210680
let
    β, γ, ξ = 2.5, 1.0, 0.25
    lugares = [:S, :I, :R]
    pegada = cobrar_vida(sirs, [β, γ, ξ]).sistema
    compuesta = componer_sistemas(Diagrama([lugares, [:S, :R]], lugares),
        [cobrar_vida(sir, [β, γ]).sistema, cobrar_vida(olvido, [ξ]).sistema])
    en(s) = [indice_estado(s, lugar) for lugar in lugares]
    velocidad(s, x) = (y = zeros(3); y[en(s)] = x; s.campo(y)[en(s)])
    fallas = count(1:500) do _
        x = rand(3)
        maximum(abs.(velocidad(pegada, x) .- velocidad(compuesta, x))) > 1e-12
    end
    Comprobacion("pegar las redes y darles vida = darles vida y componerlas",
        [("mismo campo vectorial en estados al azar", 500, fallas)])
end

# ╔═╡ e9eb397b-9a32-55f8-8e33-412b0a1bb69e
begin
    "Infecta al 1 % de la población, resuelve y dibuja las tres curvas."
    function soltar(epidemia; hasta = 20)
        inicio = [:S => 0.99, :I => 0.01, :R => 0.0]
        S, I, R = resolver(epidemia, inicio; hasta = hasta)
        dibujo = grafica_animada(0:0.05:hasta, [S, I, R],
            ["susceptibles", "infectados", "recuperados"], color_de.(1:3);
            ylims = (0, 1.4), ejey = "fracción de la población", alto = 280)
        (; S, I, R, dibujo)
    end

    cuadros([0.8, 1.5, 2.5, 4.0]; etiqueta = "R₀:", inicio = 2.5) do R₀
        e = soltar(cobrar_vida(sir, [R₀, 1.0]).sistema)
        total = round(Int, 100 - 100e.S[end])
        juntar(e.dibujo,
            HTML("<div class=\"contador\">Al final se contagió el <b>$total %</b>.</div>"))
    end
end

# ╔═╡ e325813f-c2a5-5e40-ad73-62ef26df5b15
let
    e = soltar(cobrar_vida(sirs, [2.5, 1.0, 0.25]).sistema; hasta = 30)
    final = round(Int, 100e.I[end])
    figura(e.dibujo, "9.1", "Con olvido, la enfermedad ya no se va: los infectados se estabilizan en el **$final %** de la población.")
end

# ╔═╡ 31c0e510-db94-5198-89ab-2e4ec22acb50
begin
    "Dibuja `X` como si se hubiera borrado el vértice `k` sin tocar las flechas: las que lo usaban quedan colgando."
    function dibujar_rota(X, k)
        pos = encajar(posiciones_de(X), 0, 0, 520, 200)
        geos = geo_de_flechas(X, pos)
        lado = lado_del_nombre(X, geos)
        rota(a) = X.fun[:src][a] == k || X.fun[:tgt][a] == k
        io = IOBuffer()
        for a in 1:X.tam[:A]
            g = geos[a]
            col = rota(a) ? "var(--c1)" : color_de(a)
            print(io, "<path d=\"", trazo(g), "\" fill=\"none\" stroke=\"", col, "\" stroke-width=\"1.9\"", rota(a) ? " stroke-dasharray=\"5 3\"" : "", ">")
            rota(a) && print(io, anim_valores("opacity", (1, 0.25, 1), (0, 0.5, 1); dur = 2.4))
            print(io, "</path><path d=\"", punta(g), "\" fill=\"", col, "\"/>")
        end
        for v in 1:X.tam[:V]
            x, y = pos[v]
            if v == k
                print(io, nodo_svg(x, y; color = "none", borde = "var(--c1)", grosor = 1.4, extra = "stroke-dasharray=\"3 2.5\""), texto_svg(x, y + 6, "?"; tam = 18, color = "var(--c1)"))
            else
                print(io, nodo_svg(x, y; color = color_de(v)), etiqueta_vertice(X, v, x, y; lado = lado[v]))
            end
        end
        rotas = count(rota, 1:X.tam[:A])
        juntar(HTML(lienzo_svg(String(take!(io)); alto = 200, anim = true, dice = "La gráfica sin el vértice $(X.nombres[k]): $rotas flechas quedan colgando")),
            HTML("<div class=\"mini-titulo\">Se borró <i>$(X.nombres[k])</i>: $(cuantos(rotas, "flecha quedó", "flechas quedaron")) sin origen o sin destino.</div>"))
    end

    ESCALERA_HTML = HTML(lienzo_svg(join(["""
        <rect x="$(18 + 135(k-1))" y="$(168 - 42(k-1))" width="120" height="$(56 + 42(k-1))" fill="var(--pieza)" stroke="$TINTA" stroke-width="1.1"/>""" *
        texto_svg(78 + 135(k - 1), 194 - 42(k - 1), k; tam = 22, peso = "bold") * texto_svg(78 + 135(k - 1), 214 - 42(k - 1), t; tam = 15, estilo = "italic")
        for (k, t) in enumerate(["dibujos", "datos", "planos", "universos"])]) * """
        <circle r="8" fill="var(--c1)" stroke="var(--borde-nodo)" stroke-width="1.5">
          <animateMotion dur="8s" repeatCount="indefinite" calcMode="linear" keyTimes="0;0.2;0.25;0.45;0.5;0.7;0.75;0.95;1"
            values="78,158; 78,158; 213,116; 213,116; 348,74; 348,74; 483,32; 483,32; 78,158"/>
        </circle>"""; ancho = 560, alto = 232, anim = true, dice = "Escalera de la abstracción: 1 dibujos, 2 datos, 3 planos, 4 universos"))
end;

# ╔═╡ 8d065de9-852b-5f74-bb6a-87733cae7d06
cuadros(1:3; etiqueta = "vértice que se borra:", inicio = 2, nombre = v -> romance.nombres[v]) do v
    dibujar_rota(romance, v)
end

# ╔═╡ a92108ce-ce1c-5eb6-a4df-79b13cada8fe
figura(ESCALERA_HTML, "0.2", "La escalera de la abstracción del libro: dibujos, datos, planos (esquemas) y universos (categorías). Cada peldaño olvida los detalles del anterior.")

# ╔═╡ ae375977-c55b-5c20-a069-2d661cd446fa
begin
    "La cajita que representa a una flecha: su número y una flechita de su color."
    cajita_flecha(x, y, a) = """<rect x="$x" y="$(f2(y - 12))" width="56" height="24" rx="3" fill="var(--pieza-2)" stroke="$TINTA" stroke-width=".9"/>""" *
        """<path d="M $(x + 26) $(f2(y + 6)) L $(x + 46) $(f2(y - 5))" stroke="$(color_de(a))" stroke-width="2"/><path d="M $(x + 50) $(f2(y - 7)) L $(x + 41) $(f2(y - 6.5)) L $(x + 45.5) $(f2(y + 0.5)) Z" fill="$(color_de(a))"/>""" *
        texto_svg(x + 14, y + 5, a; tam = 14)

    "Los dos mapas de una gráfica, como en el libro: flechas a la izquierda, vértices a la derecha."
    function mapas_origen_destino(X; dur = 5.0)
        m, n = X.tam[:A], X.tam[:V]
        alto = 48 + 34max(m, n)
        io = IOBuffer()
        for (k, (nombre, f)) in enumerate((("origen", :src), ("destino", :tgt)))
            x0 = 20 + 270(k - 1)
            print(io, texto_svg(x0 + 115, 18, "mapa de $nombre"; tam = 15, estilo = "italic"))
            ya(a) = 48 + 34(a - 1) + 17(max(m, n) - m)
            yv(v) = 48 + 34(v - 1) + 17(max(m, n) - n)
            for a in 1:m
                y1, y2 = ya(a), yv(X.fun[f][a])
                print(io, """<path d="M $(x0 + 62) $(f2(y1)) C $(x0 + 120) $(f2(y1)), $(x0 + 130) $(f2(y2)), $(x0 + 186) $(f2(y2))" fill="none" stroke="$(color_de(a))" stroke-width="1.6" stroke-dasharray="1 0" pathLength="1">""",
                    """<animate attributeName="stroke-dasharray" values="0 1;1 0;1 0" keyTimes="0;0.5;1" dur="$(dur)s" repeatCount="indefinite"/></path>""")
            end
            for a in 1:m
                print(io, cajita_flecha(x0 + 6, ya(a), a))
            end
            for v in 1:n
                print(io, nodo_svg(x0 + 200, yv(v); r = 12, color = color_de(v), grosor = 1.4), texto_svg(x0 + 200, yv(v) + 4.5, v; tam = 13, color = "var(--sobre)"))
            end
        end
        HTML(lienzo_svg(String(take!(io)); ancho = 560, alto = alto, anim = true, quieto = 0.7dur,
            dice = "Mapa de origen: " * join(["$a va a $(X.fun[:src][a])" for a in 1:m], ", ") * ". Mapa de destino: " * join(["$a va a $(X.fun[:tgt][a])" for a in 1:m], ", ")))
    end

    "Datos «vértices primero»: vértices a la izquierda, flechas a la derecha; en rojo las flechas con 0 o con 2+ orígenes."
    function mapa_vertices_primero(origen_de, n_flechas)
        n = length(origen_de)
        alto = 50 + 34max(n, n_flechas)
        cuenta = [count(l -> a in l, origen_de) for a in 1:n_flechas]
        dice(c) = c == 0 ? "0 orígenes: colgante" : c == 1 ? "1 origen ✓" : "$c orígenes: ¡mutante!"
        io = IOBuffer()
        print(io, texto_svg(150, 18, "«¿de qué flechas eres origen?»"; tam = 15, estilo = "italic"))
        yv(v) = 46 + 34(v - 1) + 17(max(n, n_flechas) - n)
        ya(a) = 46 + 34(a - 1) + 17(max(n, n_flechas) - n_flechas)
        for (v, lista) in enumerate(origen_de), a in lista
            print(io, """<path d="M 92 $(f2(yv(v))) C 150 $(f2(yv(v))), 170 $(f2(ya(a))), 228 $(f2(ya(a)))" fill="none" stroke="$(color_de(v))" stroke-width="1.6" stroke-dasharray="4 3"/>""")
        end
        for v in 1:n
            print(io, nodo_svg(80, yv(v); r = 12, color = color_de(v), grosor = 1.4), texto_svg(80, yv(v) + 4.5, v; tam = 13, color = "var(--sobre)"))
        end
        for a in 1:n_flechas
            mal = cuenta[a] != 1
            col = mal ? "var(--c1)" : TINTA
            print(io, """<rect x="230" y="$(f2(ya(a) - 12))" width="56" height="24" rx="3" fill="$(mal ? "var(--rojo-claro)" : "var(--pieza-2)")" stroke="$col" stroke-width="$(mal ? 1.6 : 0.9)"/>""",
                texto_svg(258, ya(a) + 5, a; tam = 14, color = col),
                texto_svg(300, ya(a) + 5, dice(cuenta[a]); tam = 13, ancla = "start", estilo = "italic", color = col))
        end
        HTML(lienzo_svg(String(take!(io)); ancho = 520, alto = alto, dice = join(["flecha $a: $(dice(cuenta[a]))" for a in 1:n_flechas], "; ")))
    end
end;

# ╔═╡ ccb1b875-f1bf-571d-bf62-dab8bd3be6c8
figura(mapas_origen_destino(romance), "1.1",
    "Los mapas de origen y de destino del romance (Afrodita = 1, Adonis = 2, Narciso = 3). De **cada** flecha sale **exactamente una** línea en cada mapa.")

# ╔═╡ e656c50c-0568-5cd5-9d63-d0cee2b24047
figura(mapas_origen_destino(grafica(3, [2, 1, 3], [1, 3, 2])), "1.2", "Rompecabezas 1(a): tres flechas y tres vértices.")

# ╔═╡ b726adcd-01d5-556e-bef9-241b55a98550
figura(mapas_origen_destino(grafica(7, [1, 1, 1, 1, 1, 1], [2, 3, 4, 5, 6, 7])), "1.3", "Rompecabezas 1(b): seis flechas y siete vértices.")

# ╔═╡ 0a8321a5-3e6a-5d69-a87f-a9d9e5993cca
figura(mapa_vertices_primero(origen_de, n_flechas), "1.6",
    "Datos «vértices primero» elegidos al azar. Cada flecha debería tener exactamente un origen; en rojo, las que tienen 0 (colgantes) o 2 o más (¡mutantes!). Vuelve a ejecutar la celda de arriba.")

# ╔═╡ bc5864cd-afe9-5511-a5f1-5041ce92322b
begin
    "Animación de una «flecha gorda»: las conexiones del mapa `f` se juntan en un solo tubo."
    function flecha_gorda_animada(X, f::Symbol; dur = 7.0)
        dom, cod = flecha_de(X.esquema, f).dom, flecha_de(X.esquema, f).cod
        m, n = X.tam[dom], X.tam[cod]
        H = 40 + 34max(m, n)
        yd(a) = 30 + 34(a - 1) + 17(max(m, n) - m)
        yc(v) = 30 + 34(v - 1) + 17(max(m, n) - n)
        ym = (30 + 30 + 34(max(m, n) - 1)) / 2
        T = "0;0.25;0.55;0.92;1"
        io = IOBuffer()
        for a in 1:m
            y1, y2 = yd(a), yc(X.fun[f][a])
            d0 = "M 110 $(f2(y1)) C 220 $(f2(y1)), 300 $(f2(y2)), 410 $(f2(y2))"
            d1 = "M 110 $(f2(ym)) C 220 $(f2(ym)), 300 $(f2(ym)), 410 $(f2(ym))"
            print(io, """<path d="$d0" fill="none" stroke="$(color_de(a))" stroke-width="1.6"><animate attributeName="d" values="$d0;$d0;$d1;$d1;$d0" keyTimes="$T" dur="$(dur)s" repeatCount="indefinite"/></path>""")
        end
        caja = anim_valores("opacity", (1, 1, 0, 0, 1), split(T, ";"); dur = dur)
        for a in 1:m
            print(io, """<g>$caja<rect x="62" y="$(f2(yd(a) - 12))" width="48" height="24" rx="3" fill="var(--pieza-2)" stroke="$TINTA" stroke-width=".9"/>""", texto_svg(86, yd(a) + 5, a; tam = 14), "</g>")
        end
        for v in 1:n
            print(io, "<g>", caja, nodo_svg(422, yc(v); r = 12, color = color_de(v), grosor = 1.4), texto_svg(422, yc(v) + 4.5, v; tam = 13, color = "var(--sobre)"), "</g>")
        end
        gorda = anim_valores("opacity", (0, 0, 1, 1, 0), split(T, ";"); dur = dur)
        print(io, """<g opacity="0">$gorda
            <path d="M 120 $(f2(ym)) L 382 $(f2(ym))" stroke="var(--c2)" stroke-opacity=".2" stroke-width="16" stroke-linecap="round"/>
            <path d="M 120 $(f2(ym)) L 382 $(f2(ym))" stroke="var(--c2)" stroke-width="2"/><path d="M 398 $(f2(ym)) L 380 $(f2(ym - 8)) L 385 $(f2(ym)) L 380 $(f2(ym + 8)) Z" fill="var(--c2)"/>""",
            nodo_svg(80, ym; r = 30, color = "var(--pieza)", borde = TINTA, grosor = 1.3), texto_svg(80, ym + 6, dom; tam = 18, estilo = "italic"),
            nodo_svg(430, ym; r = 30, color = "var(--pieza)", borde = TINTA, grosor = 1.3), texto_svg(430, ym + 6, cod; tam = 18, estilo = "italic"),
            texto_svg(255, ym - 16, f; tam = 17, estilo = "italic", color = "var(--c2)"), "</g>")
        HTML(lienzo_svg(String(take!(io)); ancho = 520, alto = H, anim = true, dice = "Animación: las conexiones del mapa $f se envuelven en una sola flecha de $dom a $cod"))
    end

    "Tres columnas V → A → V: cada vértice sigue `refl` hasta su lazo y `src` de regreso."
    function lazo_cerrado_animado(X; dur = 9.0)
        n, m = X.tam[:V], X.tam[:A]
        k3(x) = string(round(x; digits = 3))
        H = 50 + 36max(n, m)
        yv(v) = 40 + 36(v - 1) + 18(max(n, m) - n)
        ya(a) = 40 + 36(a - 1) + 18(max(n, m) - m)
        io = IOBuffer()
        for (x, s, tam, col) in ((70, "V", 17, TINTA), (260, "A", 17, TINTA), (450, "V", 17, TINTA), (165, "refl", 15, "var(--c4)"), (355, "src", 15, "var(--c2)"))
            print(io, texto_svg(x, 18, s; tam = tam, estilo = "italic", color = col))
        end
        for v in 1:n
            print(io, """<path d="M 82 $(yv(v)) C 150 $(yv(v)), 180 $(ya(X.fun[:refl][v])), 236 $(ya(X.fun[:refl][v]))" fill="none" stroke="var(--c4)" stroke-width="1.3" stroke-dasharray="4 3"/>""")
        end
        for a in 1:m
            print(io, """<path d="M 284 $(ya(a)) C 350 $(ya(a)), 380 $(yv(X.fun[:src][a])), 438 $(yv(X.fun[:src][a]))" fill="none" stroke="var(--c2)" stroke-width="1.3" stroke-dasharray="4 3"/>""")
        end
        for x in (70, 450), v in 1:n
            print(io, nodo_svg(x, yv(v); r = 12, color = color_de(v), grosor = 1.4), texto_svg(x, yv(v) + 4.5, v; tam = 13, color = "var(--sobre)"))
        end
        for a in 1:m
            print(io, """<rect x="236" y="$(ya(a) - 12)" width="48" height="24" rx="3" fill="$(a in X.fun[:refl] ? "var(--morado-claro)" : "var(--pieza-2)")" stroke="$TINTA" stroke-width=".9"/>""", texto_svg(260, ya(a) + 5, a; tam = 14))
        end
        for v in 1:n
            a = X.fun[:refl][v]
            id = "lc$(v)_" * string(rand(UInt32); base = 16)
            ini, fin = (v - 1) / n, v / n
            print(io, """<path id="$id" d="M 82 $(yv(v)) C 150 $(yv(v)), 180 $(ya(a)), 236 $(ya(a)) L 284 $(ya(a)) C 350 $(ya(a)), 380 $(yv(X.fun[:src][a])), 438 $(yv(X.fun[:src][a]))" fill="none" stroke="none"/>""",
                """<circle r="6.5" fill="var(--oro)" stroke="var(--borde-nodo)" stroke-width="1.2" opacity="0"><animate attributeName="opacity" values="0;0;1;1;0;0" keyTimes="0;$(k3(ini));$(k3(ini + 0.01));$(k3(fin - 0.02));$(k3(fin - 0.01));1" dur="$(dur)s" repeatCount="indefinite"/>""",
                """<animateMotion dur="$(dur)s" repeatCount="indefinite" keyPoints="0;0;1;1" keyTimes="0;$(k3(ini));$(k3(fin - 0.03));1" calcMode="linear"><mpath href="#$id"/></animateMotion></circle>""")
        end
        HTML(lienzo_svg(String(take!(io)); ancho = 520, alto = H, anim = true, dice = "Animación: desde cada vértice, refl lleva a su lazo y src regresa al mismo vértice"))
    end
end;

# ╔═╡ 9774c711-019d-5ae5-aa7c-d7f19f380fe0
figura(flecha_gorda_animada(romance, :src), "3.3", "El mapa de origen del romance se envuelve en una sola **flecha gorda** `src : A → V`.")

# ╔═╡ 0ed3307a-9d3b-5e74-9587-b53788998b0b
figura(lazo_cerrado_animado(reflexiva(3, [1, 2], [2, 3])), "4.1",
    "Una gráfica reflexiva de 3 vértices: dos flechas ordinarias (1 y 2) y los lazos especiales 3, 4 y 5. Empieza en un vértice, sigue `refl` hasta su lazo y luego `src` hasta su origen: **siempre regresas a donde empezaste**.")

# ╔═╡ 978326e7-304d-5fe1-b648-d29ede2a93ab
begin
    "Una gráfica dibujada en miniatura dentro de una «burbuja de pensamiento»."
    function burbuja(X, cx, cy; r = 52, escala = 0.32, color = "var(--pieza)")
        pos = [(cx + escala * (x - 260), cy + escala * (y - 150)) for (x, y) in encajar(posiciones_de(X), 0, 0, 520, 300; margen = 60)]
        geos = geometrias([(X.fun[:src][a], X.fun[:tgt][a]) for a in 1:X.tam[:A]], pos; r = 5.0, sep = 10.0, lazo = 25.0)
        io = IOBuffer()
        print(io, """<ellipse cx="$cx" cy="$cy" rx="$(r + 8)" ry="$r" fill="$color" stroke="$TINTA" stroke-width="1"/>""")
        for (a, g) in enumerate(geos)
            print(io, "<path d=\"", trazo(g), "\" fill=\"none\" stroke=\"", color_de(a), "\" stroke-width=\"1.3\"/>",
                "<path d=\"", punta(g; largo = 5, ancho = 2.4), "\" fill=\"", color_de(a), "\"/>")
        end
        for (v, (x, y)) in enumerate(pos)
            print(io, nodo_svg(x, y; r = 4.5, color = color_de(v), borde = "none"))
        end
        String(take!(io))
    end

    """
    El universo de las gráficas. Las relaciones que aparecen son de verdad: antes de dibujar `i → j`
    se comprueba que existe al menos un morfismo de la gráfica `i` a la `j`.
    """
    function universo_animado(; dur = 12.0)
        graficas = [grafica(3, [1, 2, 2, 3], [2, 1, 3, 3]), grafica(3, [1, 2, 3], [2, 3, 1]), grafica(2, [1, 2], [2, 1]),
                    grafica(4, [1, 1, 1], [2, 3, 4]), grafica(1, [1], [1]), grafica(2, [1], [2])]
        centros = [(90, 80), (270, 60), (450, 85), (120, 215), (300, 200), (470, 220)]
        flechas = filter(((i, j),) -> !isempty(morfismos(graficas[i], graficas[j]; limite = 1)),
                         [(2, 1), (3, 5), (4, 1), (6, 3), (2, 5), (5, 1), (6, 5), (4, 5), (6, 2)])
        io = IOBuffer()
        for (k, (i, j)) in enumerate(flechas)
            (x1, y1), (x2, y2) = centros[i], centros[j]
            ux, uy = unitario(x2 - x1, y2 - y1)
            g = geo_flecha((x1 + 62ux, y1 + 54uy), (x2 - 62ux, y2 - 54uy), 9.0; r = 0.0)
            t0 = 0.35 + 0.05k
            print(io, """<g opacity="0"><animate attributeName="opacity" values="0;0;1;1;0" keyTimes="0;$(round(t0; digits = 3));$(round(t0 + 0.05; digits = 3));0.95;1" dur="$(dur)s" repeatCount="indefinite"/>""",
                "<path d=\"", trazo(g), "\" fill=\"none\" stroke=\"var(--tinta-suave)\" stroke-width=\"1.4\"/><path d=\"", punta(g; largo = 9, ancho = 3.8), "\" fill=\"var(--tinta-suave)\"/></g>")
        end
        for (k, (X, (cx, cy))) in enumerate(zip(graficas, centros))
            dx, dy = 5cos(1.3k), 5sin(1.7k)
            print(io, """<g><animateTransform attributeName="transform" type="translate" values="0 0; $(f2(dx)) $(f2(dy)); 0 0" dur="$(7 + k)s" repeatCount="indefinite"/>""", burbuja(X, cx, cy), "</g>")
        end
        HTML(lienzo_svg(String(take!(io)); ancho = 560, alto = 285, anim = true, quieto = 0.93dur, dice = "Seis gráficas flotando en burbujas y $(length(flechas)) morfismos entre ellas"))
    end

    "El cuadrado de naturalidad de `f` en el elemento `x`, con las dos rutas animadas."
    function cuadrado_animado(α, f::Symbol, x::Int; dur = 6.0)
        X, Y = α.dom, α.cod
        F = flecha_de(X.esquema, f)
        arriba = α.comp[F.cod][X.fun[f][x]]
        abajo = Y.fun[f][α.comp[F.dom][x]]
        ok = arriba == abajo
        rojo, azul, verde = "var(--c1)", "var(--c2)", "var(--c3)"
        io = IOBuffer()
        p = Dict(:TL => (90, 60), :TR => (380, 60), :BL => (90, 230), :BR => (380, 230))
        rot(s, q; c = TINTA, t = 16) = texto_svg(q[1], q[2] + 6, s; tam = t, estilo = "italic", color = c)
        sub(a, b) = "$a<tspan font-size=\"12\" dy=\"4\">$b</tspan>"
        print(io, rot(sub(F.dom, "X"), (40, 44); t = 14), rot(sub(F.cod, "X"), (440, 44); t = 14), rot(sub(F.dom, "Y"), (40, 214); t = 14), rot(sub(F.cod, "Y"), (440, 214); t = 14))
        flecha(a, b) = (g = geo_flecha(a, b, 0.0; r = 24.0); "<path d=\"" * trazo(g) * "\" stroke=\"$TINTA\" stroke-width=\"1.2\" fill=\"none\"/><path d=\"" * punta(g; largo = 9, ancho = 3.8) * "\" fill=\"$TINTA\"/>")
        print(io, flecha(p[:TL], p[:TR]), flecha(p[:TL], p[:BL]), flecha(p[:TR], p[:BR]), flecha(p[:BL], p[:BR]))
        print(io, rot(f, (235, 42); t = 15), rot(f, (235, 252); t = 15), rot(sub("α", F.dom), (62, 145); t = 15), rot(sub("α", F.cod), (410, 145); t = 15))
        id1, id2 = "r1" * string(rand(UInt32); base = 16), "r2" * string(rand(UInt32); base = 16)
        print(io, """<path id="$id1" d="M 110 60 L 380 60 L 380 $(ok ? 208 : 196)" fill="none"/><path id="$id2" d="M 90 80 L 90 230 L $(ok ? 358 : 346) 230" fill="none"/>""")
        for (id, c) in ((id1, rojo), (id2, azul))
            print(io, """<circle r="6" fill="$c"><animateMotion dur="$(dur)s" repeatCount="indefinite" keyPoints="0;1;1" keyTimes="0;0.7;1" calcMode="linear"><mpath href="#$id"/></animateMotion></circle>""")
        end
        # los elementos van al final para que los puntos que viajan pasen por debajo
        print(io, rot("$x", p[:TL]; t = 20), rot("$(X.fun[f][x])", p[:TR]; t = 20), rot("$(α.comp[F.dom][x])", p[:BL]; t = 20))
        print(io, ok ? rot("$arriba", p[:BR]; t = 20, c = verde) : rot("$arriba", (p[:BR][1] + 12, p[:BR][2] - 14); t = 18, c = rojo) * rot("$abajo", (p[:BR][1] - 14, p[:BR][2] + 14); t = 18, c = azul))
        mensaje = ok ? "las dos rutas llegan a $arriba: el cuadrado conmuta" : "ruta de arriba → $arriba, ruta de abajo → $abajo: ¡se despegó!"
        print(io, texto_svg(235, 300, mensaje; tam = 15, estilo = "italic", color = ok ? verde : rojo))
        HTML(lienzo_svg(String(take!(io)); ancho = 480, alto = 312, anim = true, quieto = 0.45dur, dice = "Cuadrado de $f en el elemento $x: $mensaje"))
    end

    "Dos gráficas en burbujas y `k` flechas (morfismos) entre ellas."
    function flechas_entre(X, Y, k)
        io = IOBuffer()
        print(io, burbuja(X, 110, 130; r = 70, escala = 0.42), burbuja(Y, 430, 130; r = 70, escala = 0.42))
        for j in 1:k
            y = 130 + 34 * (j - (k + 1) / 2)
            g = geo_flecha((192, y), (348, y), (j - (k + 1) / 2) * 26.0; r = 0.0)
            x, yr = lugar_rotulo(g; d = 11.0)
            print(io, "<path d=\"", trazo(g), "\" fill=\"none\" stroke=\"$(color_de(j))\" stroke-width=\"1.8\"/><path d=\"", punta(g), "\" fill=\"$(color_de(j))\"/>",
                texto_svg(x, yr, "α<tspan font-size=\"11\" dy=\"4\">$j</tspan>"; tam = 15, estilo = "italic", color = color_de(j)))
        end
        HTML(lienzo_svg(String(take!(io)); ancho = 540, alto = 260, dice = "Dos gráficas y $k morfismos entre ellas"))
    end
end;

# ╔═╡ 4b67f0dd-0eb8-536e-912c-914d3acdf283
figura(universo_animado(), "5.1", "El universo de las gráficas dirigidas. Al principio cada una flota sola; después aparecen las **relaciones** entre ellas. Cada flecha gruesa es un morfismo que sí existe.")

# ╔═╡ 58f3efe4-5e31-5b74-ac65-b8f240ce2c77
figura(cuadrado_animado(morfismo(verano, esqui; V = [1, 2], A = [1, 2]), :src, 1), "5.4",
    "Las dos rutas desde la flecha 1 del verano llegan al mismo vértice del invierno: el cuadrado **conmuta**.")

# ╔═╡ 6abfbeb4-d71e-54f4-873a-cb5bd5ed4843
figura(cuadrado_animado(morfismo(verano, esqui; V = [1, 3], A = [1, 2]), :src, 2), "5.5",
    "Si mandamos la Cima al Pueblo pero dejamos sus flechas en su lugar, las rutas desde la flecha 2 no se encuentran: la flecha se despegó.")

# ╔═╡ 0b058142-ce2d-5481-8234-22fc3b64ea24
figura(flechas_entre(ida_y_vuelta, receptora, 3), "5.6",
    "En el universo, los tres morfismos del rompecabezas 3 son tres flechas entre dos gráficas.")

# ╔═╡ 300b861d-c0da-53cc-84b5-a84296e959bf
"""
    visor_pegado(f, g, paso)

Muestra el estado de la unión-búsqueda de `pegar(f, g)` después de `paso` identificaciones
(primero las de vértices, luego las de flechas). Los vértices de una misma clase se pintan igual.
"""
function visor_pegado(f, g, paso)
    K, X, Y = f.dom, f.cod, g.cod
    eventos = [(c, k) for c in (:V, :A) for k in 1:K.tam[c]]
    hechos = first(eventos, clamp(paso, 0, length(eventos)))
    raices, clases = Dict{Symbol,Vector{Int}}(), Dict{Symbol,String}()
    for c in (:V, :A)
        nx = X.tam[c]
        padre = collect(1:nx + Y.tam[c])
        raiz(a) = (while padre[a] != a; a = padre[a]; end; a)
        for (cc, k) in hechos
            cc == c || continue
            a, b = raiz(f.comp[c][k]), raiz(nx + g.comp[c][k])
            a != b && (padre[max(a, b)] = min(a, b))
        end
        raices[c] = raiz.(1:length(padre))
        nombre(e) = e <= nx ? "<i>x</i><sub>$e</sub>" : "<i>y</i><sub>$(e - nx)</sub>"
        juntos(r) = findall(==(r), raices[c])
        clases[c] = join([(length(juntos(r)) > 1 ? "<b class=\"fundidos\">{" : "{") * join(nombre.(juntos(r)), ", ") * (length(juntos(r)) > 1 ? "}</b>" : "}") for r in sort(unique(raices[c]))], " ")
    end
    nx = X.tam[:V]
    pX, pY = encajar(posiciones_de(X), 10, 20, 250, 230), encajar(posiciones_de(Y), 290, 20, 250, 230)
    io = IOBuffer()
    print(io, svg_grafica(X; pos = pX, etiquetas = false, color_v = v -> color_de(raices[:V][v]), color_a = a -> "var(--tinta-suave)"),
        svg_grafica(Y; pos = pY, etiquetas = false, color_v = v -> color_de(raices[:V][nx + v]), color_a = a -> "var(--tinta-suave)"),
        texto_svg(135, 270, "X"; estilo = "italic"), texto_svg(415, 270, "Y"; estilo = "italic"))
    for (pos, letra) in ((pX, "x"), (pY, "y")), (v, (x, y)) in enumerate(pos)
        print(io, texto_svg(x, y + 4, "$letra<tspan font-size=\"10\" dy=\"3\">$v</tspan>"; tam = 14, estilo = "italic", color = "var(--sobre)"))
    end
    for (c, k) in hechos
        if c == :V
            (x1, y1), (x2, y2) = pX[f.comp[:V][k]], pY[g.comp[:V][k]]
            print(io, """<path d="M $(f2(x1)) $(f2(y1 - 15)) Q $(f2((x1 + x2) / 2)) $(f2(min(y1, y2) - 62)) $(f2(x2)) $(f2(y2 - 15))" fill="none" stroke="var(--oro)" stroke-width="2.2" stroke-dasharray="6 4"/>""")
        end
    end
    siguiente = if paso < length(eventos)
        c, k = eventos[paso + 1]
        "Siguiente: identificar <i>f</i>($k) = <i>x</i><sub>$(f.comp[c][k])</sub> con <i>g</i>($k) = <i>y</i><sub>$(g.comp[c][k])</sub> en <i>$c</i>."
    else
        "Listo: estas clases son los elementos del pushout."
    end
    HTML(lienzo_svg(String(take!(io)); ancho = 550, alto = 280, dice = "Unión-búsqueda después de $paso identificaciones") *
        """<div class="tx clases">Vértices: $(clases[:V])<br>Flechas: $(clases[:A])<br><i>$siguiente</i></div>""")
end;

# ╔═╡ 215235c9-eed5-56e8-9b90-d42d690ed7bb
cuadros(0:4; etiqueta = "paso:") do paso
    visor_pegado(f_arista, g_arista, paso)
end

# ╔═╡ b389432c-ec70-57c8-aca1-c5dbfe02130b
"""
    diagrama_dpo(rw)

Dibuja el doble pushout completo: arriba `L ← K → R`, abajo `G ← D → H`, con las flechas verticales.
"""
function diagrama_dpo(rw)
    regla = rw.regla
    L, K, R = regla.l.cod, regla.l.dom, regla.r.cod
    G, D, H = rw.m.cod, rw.D, rw.H
    W, h, sep = 190, 150, 34
    celdas = [(L, "L", 1, 1), (K, "K", 2, 1), (R, "R", 3, 1), (G, "G", 1, 2), (D, "D", 2, 2), (H, "H", 3, 2)]
    fondo = Dict("D" => "var(--rojo-claro)", "H" => "var(--verde-claro)")
    io = IOBuffer()
    for (X, nombre, c, f) in celdas
        x0, y0 = 14 + (W + sep) * (c - 1), 16 + (h + 50) * (f - 1)
        print(io, """<rect x="$x0" y="$y0" width="$W" height="$h" rx="4" fill="$(get(fondo, nombre, "var(--pieza-2)"))" stroke="$TINTA" stroke-width=".9"/>""",
            texto_svg(x0 + 15, y0 + 21, nombre; tam = 17, estilo = "italic"))
        if X.tam[:V] == 0
            print(io, texto_svg(x0 + W / 2, y0 + h / 2 + 5, "∅"; tam = 20, color = "var(--tinta-suave)"))
        elseif es_grafica(X)
            print(io, svg_grafica(X; pos = encajar(posiciones_de(X), x0 + 14, y0 + 4, W - 20, h - 8; margen = 24), r = 9.0, lazo = 36.0, sep = 22.0, grosor = 1.6))
        end
    end
    flecha(p, q, rotulo) = (g = geo_flecha(p, q, 0.0; r = 0.0);
        "<path d=\"" * trazo(g) * "\" stroke=\"$TINTA\" stroke-width=\"1.2\" fill=\"none\"/><path d=\"" * punta(g; largo = 9, ancho = 3.8) * "\" fill=\"$TINTA\"/>" *
        texto_svg((p[1] + q[1]) / 2 + (p[2] == q[2] ? 0 : 12), (p[2] + q[2]) / 2 + (p[2] == q[2] ? -7 : 4), rotulo; tam = 14, estilo = "italic"))
    izq(c) = 14 + (W + sep) * (c - 1)
    for (y, a, b) in ((16 + h / 2, "l", "r"), (66 + h + h / 2, "", ""))
        print(io, flecha((izq(2) - 4, y), (izq(1) + W + 4, y), a), flecha((izq(2) + W + 4, y), (izq(3) - 4, y), b))
    end
    for c in 1:3
        print(io, flecha((izq(c) + W / 2, 16 + h + 4), (izq(c) + W / 2, 66 + h - 4), c == 1 ? "m" : ""))
    end
    HTML(lienzo_svg(String(take!(io)); ancho = 3W + 2sep + 28, alto = 2h + 82, dice = "Doble pushout: arriba la regla L, K, R; abajo la anfitriona G, el complemento D y el resultado H"))
end;

# ╔═╡ 58464072-0f72-5827-9fc7-4548411816cd
begin
    regla_ej1 = Regla(l12, morfismo(K12, simetrica(2, [(1, 2)]); V = [1, 2], A = Int[]))
    ej1_completo = reescribir(regla_ej1, coincidencia(L4, seis; V = [1, 2, 3, 4], A = Int[]))
    figura(diagrama_dpo(ej1_completo), "7.1", "La reescritura de doble pushout del ejemplo 1: arriba la regla *L* ← *K* → *R*; abajo, la anfitriona *G*, el complemento *D* y el resultado *H*.")
end

# ╔═╡ 257b7596-ef42-5363-a0f4-eb95e996488e
begin
    "Una caja en perspectiva isométrica cuya tapa se abre y se cierra."
    function caja_animada(; dur = 8.0)
        s, cx, cy = 92.0, 270.0, 206.0
        P(x, y, z) = (cx + (x - y) * s * cos(π / 6), cy + (x + y) * s * sin(π / 6) - z * s)
        pts(vs) = join(["$(f2(P(v...)[1])),$(f2(P(v...)[2]))" for v in vs], " ")
        tapa(θ) = [(x, y * cos(θ), 1 + y * sin(θ)) for (x, y) in ((0, 0), (1, 0), (1, 1), (0, 1))]
        angulos = vcat(zeros(3), range(0, 1.92; length = 10), fill(1.92, 4), range(1.92, 0; length = 10), zeros(2))
        tiempos = join([string(round(k / (length(angulos) - 1); digits = 3)) for k in 0:length(angulos)-1], ";")
        valores = join([pts(tapa(θ)) for θ in angulos], ";")
        carton = "#4a3b22"                                       # el borde del cartón: igual de día y de noche
        cara(vs, color; ancho = 1.0, dentro = "") = """<polygon points="$(pts(vs))" fill="$color" stroke="$carton" stroke-width="$ancho" stroke-linejoin="round">$dentro</polygon>"""
        io = IOBuffer()
        # interior (se ve cuando la tapa está abierta)
        print(io, cara([(0, 0, 0), (1, 0, 0), (1, 1, 0), (0, 1, 0)], "#cdbf9f"), cara([(0, 0, 0), (1, 0, 0), (1, 0, 1), (0, 0, 1)], "#d9cbaa"), cara([(0, 0, 0), (0, 1, 0), (0, 1, 1), (0, 0, 1)], "#e3d6b8"))
        print(io, cara(tapa(0.0), "#efe3c4"; ancho = 1.2, dentro = """<animate attributeName="points" values="$valores" keyTimes="$tiempos" dur="$(dur)s" repeatCount="indefinite"/>"""))
        # paredes del frente
        print(io, cara([(1, 0, 0), (1, 1, 0), (1, 1, 1), (1, 0, 1)], "#e6d3a8"; ancho = 1.2), cara([(0, 1, 0), (1, 1, 0), (1, 1, 1), (0, 1, 1)], "#d8c08c"; ancho = 1.2))
        (x1, y1), (x2, y2) = P(0, 0, 1), P(1, 0, 1)
        print(io, """<line x1="$(f2(x1))" y1="$(f2(y1))" x2="$(f2(x2))" y2="$(f2(y2))" stroke="var(--c1)" stroke-width="3.2"/>""",
                  texto_svg(x2 + 10, y2 + 5, "bisagra"; tam = 15, ancla = "start", estilo = "italic", color = "var(--c1)"))
        HTML(lienzo_svg(String(take!(io)); ancho = 540, alto = 310, anim = true, quieto = 0.42dur, dice = "Una caja de cartón cuya tapa se abre girando sobre la bisagra"))
    end

    "Dibuja la cocina: cada comida encima de la entidad que le toca."
    function dibujar_cocina(X)
        F = X.fun
        mostrador = isempty(F[:mostrador_es]) ? 0 : F[:mostrador_es][1]
        plato = isempty(F[:plato_es]) ? 0 : F[:utensilio_es][F[:plato_es][1]]
        fundidos = mostrador != 0 && mostrador == plato
        borde = "#4a3b22"
        io = IOBuffer()
        if fundidos                                             # ¡una sola cosa! ni mostrador ni plato
            print(io, """<rect x="24" y="112" width="472" height="20" rx="10" fill="#dfe6ee" stroke="var(--c1)" stroke-width="2.4" stroke-dasharray="7 4"/>""",
                texto_svg(260, 156, "mostrador = plato: ¡una sola entidad!"; tam = 15, estilo = "italic", color = "var(--c1)"))
        else
            print(io, """<rect x="24" y="118" width="472" height="16" rx="2" fill="#c49a63" stroke="$borde" stroke-width="1.2"/>""", texto_svg(60, 155, "mostrador"; tam = 14, estilo = "italic"),
                """<path d="M 352 107 Q 412 124 472 107 L 456 118 L 368 118 Z" fill="#eef2f6" stroke="$borde" stroke-width="1.2"/>""", texto_svg(412, 155, "plato"; tam = 14, estilo = "italic"))
        end
        pan(x, y) = """<path d="M $(x - 27) $y L $(x - 27) $(y - 24) Q $(x - 34) $(y - 42) $(x - 14) $(y - 42) L $(x + 14) $(y - 42) Q $(x + 34) $(y - 42) $(x + 27) $(y - 24) L $(x + 27) $y Z" fill="#edc98a" stroke="#8a5a24" stroke-width="2.6" stroke-linejoin="round"/>"""
        queso(x, y) = """<path d="M $(x - 25) $y L $(x + 25) $y L $(x + 25) $(y - 13) L $(x - 25) $(y - 5) Z" fill="#f6c945" stroke="#a67c12" stroke-width="1.6" stroke-linejoin="round"/><circle cx="$(x + 12)" cy="$(y - 5)" r="2.4" fill="#d9a520"/><circle cx="$(x)" cy="$(y - 4)" r="1.7" fill="#d9a520"/>"""
        libre = 78
        for c in 1:X.tam[:Comida]
            panes, quesos = findall(==(c), F[:rebanada_es]), findall(==(c), F[:queso_es])
            en_plato = !fundidos && F[:comida_sobre][c] == plato
            x, y = en_plato ? (412, 113) : (libre, fundidos ? 111 : 117)
            en_plato || (libre += 96)
            alto = 0
            for r in panes
                print(io, pan(x, y), texto_svg(x, y - 15, r; tam = 14, color = "#5c3a10"))
                alto = 43
            end
            isempty(quesos) || print(io, queso(x, y - alto))
        end
        lienzo_svg(String(take!(io)); ancho = 520, alto = 166, dice = "Dibujo de la cocina")
    end

    "Dice y dibuja qué hay en una cocina y sobre qué está cada cosa."
    function describir_cocina(X)
        function nombre(e)
            partes = String[]
            e in X.fun[:mostrador_es] && push!(partes, "el mostrador")
            for u in 1:X.tam[:Utensilio]
                X.fun[:utensilio_es][u] == e && push!(partes, u in X.fun[:plato_es] ? "el plato" : "un utensilio")
            end
            for c in 1:X.tam[:Comida]
                X.fun[:comida_es][c] == e && push!(partes, nombre_comida(c))
            end
            isempty(partes) ? "la entidad $e" : join(partes, " = ")
        end
        cosas_de(c) = vcat(["la rebanada $r" for r in 1:X.tam[:Rebanada] if X.fun[:rebanada_es][r] == c],
                           ["el queso" for q in 1:X.tam[:Queso] if X.fun[:queso_es][q] == c])
        nombre_comida(c) = isempty(cosas_de(c)) ? "la comida $c" : join(cosas_de(c), " y ")
        lineas = vcat(["<li>$(nombre_comida(c)) $(length(cosas_de(c)) > 1 ? "están" : "está") sobre <b>$(nombre(X.fun[:comida_sobre][c]))</b>$(length(cosas_de(c)) > 1 ? " (¡son una sola comida!)" : "")</li>" for c in 1:X.tam[:Comida]],
                      ["<li>el plato está sobre <b>$(nombre(X.fun[:utensilio_sobre][u]))</b></li>" for u in 1:X.tam[:Utensilio]])
        HTML("""<div class="instancia"><div class="instancia-titulo">La cocina <span class="tenue">(<i>$(join(["$o: $(X.tam[o])" for o in X.esquema.objetos], ", "))</i>)</span></div>$(dibujar_cocina(X))<ul class="tx cosas">$(join(lineas))</ul></div>""")
    end
end;

# ╔═╡ e6b8be29-e122-5450-8fb0-8e816b554201
figura(caja_animada(), "8.1", "La tapa (cara 1) gira sobre su bisagra. En los datos, la cara vieja se borra y se pega una nueva que comparte con la caja solo la arista de la bisagra.")

# ╔═╡ 51994fb1-81f5-58b8-9c4b-7600a30eb466
begin
    COCINA = Esquema("cocinas", [:Entidad, :Comida, :Utensilio, :Mostrador, :Rebanada, :Queso, :Plato],
        [Flecha(:comida_sobre, :Comida, :Entidad), Flecha(:comida_es, :Comida, :Entidad),
         Flecha(:utensilio_sobre, :Utensilio, :Entidad), Flecha(:utensilio_es, :Utensilio, :Entidad),
         Flecha(:mostrador_es, :Mostrador, :Entidad), Flecha(:rebanada_es, :Rebanada, :Comida),
         Flecha(:queso_es, :Queso, :Comida), Flecha(:plato_es, :Plato, :Utensilio)], Ecuacion[])
    vacios = (Utensilio = 0, Mostrador = 0, Plato = 0, utensilio_sobre = Int[], utensilio_es = Int[], mostrador_es = Int[], plato_es = Int[])
    # Entidades: 1 el mostrador, 2 el plato, 3 y 4 las rebanadas, 5 el queso. Todo está sobre el mostrador.
    cocina = instancia(COCINA; Entidad = 5, Comida = 3, Utensilio = 1, Mostrador = 1, Rebanada = 2, Queso = 1, Plato = 1,
        comida_sobre = [1, 1, 1], comida_es = [3, 4, 5], utensilio_sobre = [1], utensilio_es = [2],
        mostrador_es = [1], rebanada_es = [1, 2], queso_es = [3], plato_es = [1])
    describir_cocina(cocina)
end

# ╔═╡ 9afab407-d72e-5d36-b451-db85341a2390
begin
    # L = K: un queso q y una rebanada s; sus comidas 1 y 2; entidades: 1 = es(q), 2 = sobre(q), 3 = es(s), 4 = sobre(s)
    L_q = instancia(COCINA; Entidad = 4, Comida = 2, Rebanada = 1, Queso = 1, comida_sobre = [2, 4], comida_es = [1, 3],
        rebanada_es = [2], queso_es = [1], vacios...)
    R_q = instancia(COCINA; Entidad = 2, Comida = 1, Rebanada = 1, Queso = 1, comida_sobre = [2], comida_es = [1],
        rebanada_es = [1], queso_es = [1], vacios...)
    poner_queso = Regla(identidad(L_q),
        morfismo(L_q, R_q; Entidad = [1, 2, 1, 2], Comida = [1, 1], Rebanada = [1], Queso = [1], Utensilio = Int[], Mostrador = Int[], Plato = Int[]))
    m_queso = coincidencia(L_q, cocina; Entidad = [5, 1, 3, 1], Comida = [3, 1], Rebanada = [1], Queso = [1], Utensilio = Int[], Mostrador = Int[], Plato = Int[])
    describir_cocina(reescribir(poner_queso, m_queso).H)
end

# ╔═╡ 0dde6cc9-9f5d-53d6-963b-9e0a30d99ca6
begin
    # L: rebanada s con su comida; entidades 1 = es(comida), 2 = sobre(comida), 3 = es(plato), 4 = sobre(plato)
    L_pl = instancia(COCINA; Entidad = 4, Comida = 1, Utensilio = 1, Mostrador = 0, Rebanada = 1, Queso = 0, Plato = 1,
        comida_sobre = [2], comida_es = [1], utensilio_sobre = [4], utensilio_es = [3], mostrador_es = Int[],
        rebanada_es = [1], queso_es = Int[], plato_es = [1])
    R_pl = instancia(COCINA; Entidad = 3, Comida = 1, Utensilio = 1, Mostrador = 0, Rebanada = 1, Queso = 0, Plato = 1,
        comida_sobre = [2], comida_es = [1], utensilio_sobre = [3], utensilio_es = [2], mostrador_es = Int[],
        rebanada_es = [1], queso_es = Int[], plato_es = [1])
    plato_libro = Regla(identidad(L_pl),
        morfismo(L_pl, R_pl; Entidad = [1, 2, 2, 3], Comida = [1], Utensilio = [1], Mostrador = Int[], Rebanada = [1], Queso = Int[], Plato = [1]))
    m_plato = coincidencia(L_pl, cocina; Entidad = [4, 1, 2, 1], Comida = [2], Utensilio = [1], Mostrador = Int[], Rebanada = [2], Queso = Int[], Plato = [1])
    describir_cocina(reescribir(plato_libro, m_plato).H)
end

# ╔═╡ 22d621c1-99d9-5c8d-9242-994e33e21c88
begin
    # K: solo el plato, sus entidades y la entidad donde estaba la rebanada (no se borra el mostrador)
    K_m = instancia(COCINA; Entidad = 3, Comida = 0, Utensilio = 1, Mostrador = 0, Rebanada = 0, Queso = 0, Plato = 1,
        comida_sobre = Int[], comida_es = Int[], utensilio_sobre = [3], utensilio_es = [2], mostrador_es = Int[],
        rebanada_es = Int[], queso_es = Int[], plato_es = [1])
    # R: lo mismo, más una rebanada nueva con su comida y su entidad 4, sobre la entidad del plato (2)
    R_m = instancia(COCINA; Entidad = 4, Comida = 1, Utensilio = 1, Mostrador = 0, Rebanada = 1, Queso = 0, Plato = 1,
        comida_sobre = [2], comida_es = [4], utensilio_sobre = [3], utensilio_es = [2], mostrador_es = Int[],
        rebanada_es = [1], queso_es = Int[], plato_es = [1])
    sin_partes(; kw...) = (Comida = Int[], Mostrador = Int[], Rebanada = Int[], Queso = Int[], kw...)
    mover_al_plato = Regla(morfismo(K_m, L_pl; sin_partes(Entidad = [2, 3, 4], Utensilio = [1], Plato = [1])...),
                           morfismo(K_m, R_m; sin_partes(Entidad = [1, 2, 3], Utensilio = [1], Plato = [1])...))
    describir_cocina(reescribir(mover_al_plato, m_plato).H)
end

# ╔═╡ 376e0677-bfab-58cf-bec8-d393edac9101
html"""<div class="pie"><i>Pensar en relaciones</i> · NeoCats, 2026<br>Basado en <i>Relational Thinking</i> (Topos Institute) y en la tesis de S. Libkind (Stanford, 2023). Hecho con Pluto.jl, en Julia puro, sin paquetes.</div>"""

# ╔═╡ Cell order:
# ╟─bf57a44a-cd20-5ba3-a63d-9acb8bdbce03
# ╟─2e35f47d-35ad-54c2-b0b4-fb4ac9fc79d1
# ╟─def5f5ea-bea9-59d3-83a7-2026da817772
# ╟─b577b727-b2e3-5148-8919-44821267da51
# ╟─bebd8a77-11aa-5319-8bbb-e4fc238acb5f
# ╟─9e4ae011-d26e-54be-b4c1-7ca8969772f9
# ╟─01018d62-2603-59e0-b3ac-fe5c3a31c7ce
# ╠═39bc1e58-2ae2-59de-99f1-d6dca7f62ddb
# ╟─10e9f61f-ef2b-51e3-aa1b-74439436eb2f
# ╠═f6677ad1-c7b9-50c6-b51a-8002feba59ca
# ╟─c5a4052c-ae32-5a5c-8641-f5f42e247ec6
# ╠═2bc6794d-1ae1-5991-a871-f7beeda01a7d
# ╟─ce07c4a7-1dbe-5589-abbf-7939bb8cf64f
# ╠═8a9729aa-56cc-5e77-9625-fb66242a9c97
# ╟─ba738f19-9f61-5f1c-9f6d-e05e2a881fe4
# ╟─a156f93c-ba59-5884-a471-3295f1663397
# ╟─454a1e7f-d47a-53ab-a33a-04819ec4728e
# ╟─8d065de9-852b-5f74-bb6a-87733cae7d06
# ╟─a847335a-d8e6-5c98-9c92-4eb68b214c6d
# ╟─a92108ce-ce1c-5eb6-a4df-79b13cada8fe
# ╟─96f50f02-2a37-59e8-a327-aef825925957
# ╟─046a8922-00e8-5893-b7f6-6124b92d4171
# ╟─ccb1b875-f1bf-571d-bf62-dab8bd3be6c8
# ╟─f0f3f684-d519-5371-8ca4-0ed257cd4d7f
# ╠═bf791513-e005-59ca-bce7-002176af2d9e
# ╟─0df0c559-c66a-5e59-b814-bcc230e1c1cd
# ╠═a9fe1ee1-c721-5b99-8a36-3ee3509a4f97
# ╟─8bbafa21-be8a-5043-a703-e68a480d55c2
# ╠═2a0e3159-f4e6-5a4e-b065-64664f907eac
# ╟─4d37a97a-cb3e-5441-804e-08d2a67f9f15
# ╟─e656c50c-0568-5cd5-9d63-d0cee2b24047
# ╟─3117de57-c042-59ef-8b1f-a2ad147cfa70
# ╟─b726adcd-01d5-556e-bef9-241b55a98550
# ╟─9b1fae95-4977-5fbc-957b-449e99d207f7
# ╟─9fe0d494-697e-5c76-afe0-d9d09c4444da
# ╟─e1c09f89-8011-543c-a0f8-161ef8457fc1
# ╟─9c92e501-b269-55af-84bb-1ac4057113ce
# ╟─ee6057ec-f3ad-5a56-bee1-41c5e568b752
# ╟─e55d7307-7fa2-5215-a98a-98b3c54d2913
# ╟─451f3eab-7dca-5d46-b14b-4ca13e70128e
# ╟─62d8fc3f-10a7-5844-acd2-b4af10d7d715
# ╠═09250e63-4c79-5135-bbb9-d7f97c1d893f
# ╟─0a8321a5-3e6a-5d69-a87f-a9d9e5993cca
# ╟─73625934-6045-57f6-b6d0-3da01b46ba67
# ╠═92b258d9-f786-5073-bdf6-9287ecd03d5e
# ╟─96751e58-6841-5e1b-a21f-c02d567b477d
# ╟─e4330943-2686-5123-aca7-fb97a6e82fa0
# ╟─cd6e47a1-6bd3-5fe7-8098-f9baf3a7bb92
# ╟─cd06c528-7d45-5c0a-8536-be675826faa8
# ╟─c3427924-fa33-55ec-8015-d97fe9f65c22
# ╠═59a66855-7549-5f66-a792-c62318d47dd9
# ╟─2a5b4d42-8013-537d-96c0-db88f0fe1eeb
# ╠═5b06b190-134f-5afe-8f68-166567def24a
# ╟─75d8a794-08dd-5b64-be6d-2f16a60f7644
# ╠═285abcd7-a273-5ca8-8892-4d1c554e4b5e
# ╟─1d382c2e-1dd5-5d0b-870d-80a36ac700a0
# ╠═7ae4fcf3-f18f-5b46-a859-5c6fdfa473c8
# ╟─c900bd4f-d2c8-57e1-af59-d640817f7727
# ╟─b0ae4dd8-4998-5d4d-9790-764656a8080c
# ╟─ed00967c-0cab-56e8-9171-b782d54d2350
# ╟─3fae6361-a8a3-565e-bd3c-d5777f8f8989
# ╠═5c632507-59c0-55b3-a38e-bc0674b46355
# ╟─5536c4eb-973b-5c7a-936d-8e24aea2d9c0
# ╠═638a62d4-04be-5660-8015-acae7b8acd2e
# ╟─db73dc8c-e0d3-5da3-a364-c2e23a8f3c35
# ╠═4c84594e-c3e9-5a47-b6f7-3fd83babcf89
# ╟─1238dd90-af2d-5e5e-acce-baa50ebbb553
# ╠═471bae22-36fd-5522-a275-a87c53419926
# ╠═1bde0fc1-1451-51b5-9713-92c95c25e26b
# ╟─39a777b6-f913-538d-9ecf-75b4c70fafc4
# ╟─36633a37-7852-53ab-b6d3-37c4798f40ea
# ╟─863ee743-c923-5f8a-a50b-82db7a83b39e
# ╟─cc875300-7243-5822-8e50-bdcf019322a9
# ╟─f10cd6d7-07bf-52fc-807b-4c9fb335c648
# ╟─12524514-9d27-51dc-a4e3-a04827a12220
# ╟─3e1441b3-3437-5043-85b8-92de17311cb9
# ╠═a273256e-27fa-5283-96bc-bf7d5da43daf
# ╟─ccbe80fc-aa76-58a2-a952-c8551fa1551b
# ╟─c3a29bb2-1f2e-5c77-88f7-0b87df52356d
# ╟─b77f53ad-17f8-5c3d-a222-9279517947bd
# ╟─4e6ec6c1-cae5-5b92-a588-838936829998
# ╟─569798f4-07cb-5d1c-b9f4-a5d8776c777a
# ╟─9774c711-019d-5ae5-aa7c-d7f19f380fe0
# ╟─135e00c9-93f4-5a49-a547-6877f1d989fe
# ╠═0ddb5b22-b14f-5f2a-9da7-b1765640788d
# ╟─547da3ed-d12f-5c24-9441-398dd2337ce2
# ╠═fd41011e-76d0-570d-ae45-c4c8c2e8ebb6
# ╟─8625f40e-6048-51da-85f6-2dd0c4e024dc
# ╟─673b2471-5ea4-59bd-b732-82c5b0d9cc03
# ╟─f6d3a1f9-18de-5654-9ee5-f383fa959c9c
# ╠═1ff5c942-f94a-5bb3-b43a-680be3e72c58
# ╠═cbfa349d-31e8-5d6a-8fa6-ea4469f0750d
# ╟─339e6c59-7db1-52cf-8736-4484d74e7256
# ╟─25cc4e4c-4094-5929-b638-10e1dd26415c
# ╟─4ac29d91-34d9-5289-9e2b-2efc25b0cb33
# ╟─6bb15eea-d9e6-51f9-863a-a18a83466904
# ╠═5f4f9ee3-23c9-5577-b413-24c5e37f574b
# ╟─945abfb2-776d-5b21-85b1-77b794b3fa51
# ╟─bcb5858a-cd31-5607-9b54-0a0ac7884b75
# ╟─96193dd8-a6cd-5500-93f3-7ef94e4718af
# ╟─0ed3307a-9d3b-5e74-9587-b53788998b0b
# ╟─3bfa6837-b75d-539b-a993-00017442777c
# ╠═57dd95aa-0484-5a37-9542-d87c1b3fc1d1
# ╟─5f34d7d1-952b-5e5c-b9ab-61ec8ea1ea35
# ╠═92c458c2-e82b-57e3-83f8-58abcd701b64
# ╠═4d9739c7-234f-5f8f-ace1-5f40807ddeea
# ╟─af9092a3-abe9-5fff-b9fb-df3e566431b5
# ╠═78c0814f-9a25-5a91-9a4b-feab632795ea
# ╠═9e580ac2-fc9d-554a-b288-7527de526ad0
# ╟─2b69126b-57e5-50cd-b0e5-f982e285bdda
# ╟─7680cd5f-b9b4-55f2-8d78-9e539841c742
# ╟─32ab4ce0-ccce-5ed3-b886-f3fb3c67ed0f
# ╟─67b930ef-355c-5a30-bde8-6dff41bbc305
# ╟─1d905863-84a1-58eb-bf94-36e698e1fc48
# ╠═c8a8f115-c283-5b78-ab7a-31c7fffd7261
# ╟─590139e5-7531-59e7-9a6d-dff2c4c887ba
# ╟─19084c06-ede8-5d62-a651-b1ad1fcb7011
# ╠═f4fb16d3-8cfe-56b6-988e-64ff8326743d
# ╟─db86057a-70fb-5e4a-ab53-781d9384953e
# ╠═2d210bda-1d29-5bd3-998f-6c2c5e0a9dab
# ╟─7bd29d50-3129-5726-880c-d90b359b592a
# ╟─7d1e9067-7e8b-55b4-b14d-6ba48d3d0094
# ╠═18e42f55-7d12-532c-9746-ded6e0153d02
# ╟─03a32d68-781d-5027-8bd0-66db3067a4a5
# ╟─ce8660ad-b03c-59df-9f87-38ee9e6d7aee
# ╟─279fe285-6167-5f60-82bf-b705049f2553
# ╟─5b6290fb-81db-52f7-a111-e3dc672b7dec
# ╟─4b67f0dd-0eb8-536e-912c-914d3acdf283
# ╟─2a8ab733-b7c6-5c37-8c46-b868d9d95b65
# ╠═2a01b175-f3fa-5098-b95a-6dfc47ed959d
# ╟─0000577d-e539-575c-92b8-bc6952baf521
# ╠═6c03fbe5-eed5-57f8-9a70-b626f271a25f
# ╟─aabea449-3d88-58f2-90a7-833b2eea998a
# ╟─f768aa01-416d-5255-9a5e-9d9da2b24b15
# ╟─e08c6eee-614d-5c7f-9677-794437e9cbb7
# ╠═5f618c41-3c1a-5814-b6b5-8d0a12c29e60
# ╟─c941cc0c-2605-51cc-8d7b-73f5606a74a2
# ╟─58f3efe4-5e31-5b74-ac65-b8f240ce2c77
# ╟─6abfbeb4-d71e-54f4-873a-cb5bd5ed4843
# ╟─773b0325-9f9b-5c73-8454-809084d6f4a0
# ╠═5ea913ea-bc88-5a02-8e08-3bb5355acae9
# ╠═18850d38-1dca-5b9f-9ff8-01b32d29ac58
# ╟─c3cc38da-6918-59ca-9396-9371b3f98130
# ╠═eb6e48b0-1f08-5e8b-b3c1-58674df893e0
# ╟─126412ba-1d6e-5f4c-9bf4-e2c9177917a4
# ╠═a3c4f5f4-0a4b-5738-8665-664209489d14
# ╠═3f4617f9-d05f-529e-92bf-51dd146b3f5d
# ╟─1ab79d37-0853-5f7d-9f4b-b8a58a8d0228
# ╠═4a00b2f6-0c26-5857-8fc0-5a6d05de827c
# ╟─586f206e-2748-5563-acbb-872e7065f967
# ╟─c2dd8b23-0a9e-52a9-8689-cb6163bf4eb5
# ╟─02abc644-f9b8-5054-889b-69557182778b
# ╠═8fd7aa01-c158-5ff4-abd2-33daca6f2299
# ╟─3b32ae86-bedc-5502-bed4-8e0101d8953f
# ╟─e2578f3c-2f15-529b-a811-ee719670dab8
# ╠═382bcb15-1017-57e0-8d0c-099038bcc102
# ╠═1af6347a-6e94-5de6-821d-3614fa068f3d
# ╟─68db52cd-56bd-546c-b31f-40036f496190
# ╠═8e5bed49-91e1-59e2-a368-75d4fec2d20d
# ╟─6c8e9c42-1679-5b66-b723-8affbd2614ca
# ╟─7eee9602-4f4d-592b-9fe5-f8cc65171684
# ╟─c426b067-4c1f-584b-aff3-879b42a311bc
# ╟─bec8d48b-8ac2-5f06-9853-eebf71a92f34
# ╟─ee20f562-661d-522a-8cb1-b72122fdb98a
# ╠═59fe5b37-3342-58d8-8f49-414f4780c30c
# ╟─6aa9a8b0-bb39-5c1b-8690-887ce6ef395a
# ╟─2f97998b-c0d7-5dd7-ba87-13124442c534
# ╟─375b1f32-faa1-5557-8d18-a14e86d86963
# ╠═d7199139-a604-5bdb-a9c6-7b16cade4745
# ╟─59d9b97e-c838-591b-b579-cd7ef59e98da
# ╟─9131bf1c-300c-5649-a0b3-ab1582b0d492
# ╟─64b6fb43-24b0-5453-97bc-6b0ca1c953f5
# ╟─0b058142-ce2d-5481-8234-22fc3b64ea24
# ╟─0dea632e-97ac-595e-98c9-e51e0cb320af
# ╠═ff1fe8ad-82dc-5eb9-97e3-9523f61ec58b
# ╟─0547dbd0-e438-5d41-a60e-d328964ab04c
# ╟─8701a574-e2a9-5c22-8be7-8d18144b4dc8
# ╟─64c7e805-a1af-5d0b-93b0-4434aa8859b7
# ╟─c725a938-3a66-57ae-8f3e-15a6b9861c59
# ╟─2eb1af7d-be9b-597f-954b-fe005378cff6
# ╟─7150e339-678c-58ea-8a13-372d9e75b39d
# ╟─0468a7d6-fe96-52d1-888f-aa243c18a275
# ╠═3ed712f2-267e-5c08-bb6a-dfac92b50634
# ╟─39a07172-dfce-55ab-aa44-5a45e469bc4c
# ╟─388e2772-0e13-52dd-bdc8-fd4ae19d3764
# ╟─44f2b229-f60a-5e83-9a47-aa8d5d3d1810
# ╟─892f98af-7e65-5ee4-b0e6-801afac9ef8a
# ╟─a2b148d4-1e2e-5a78-9371-c3e023a25f54
# ╟─d3608e32-7107-570a-9829-1a802803f6e9
# ╟─79612b3d-2b76-5d80-95de-ecf0f8d3eedd
# ╠═af7c2c41-396d-5539-85e9-e8e2432f9404
# ╟─d3f61a65-9317-585e-9c81-ee8617a31a1d
# ╟─3286dadb-1d56-52f4-9e4a-f7ccdd2a0b39
# ╟─092fe119-095c-58d9-a9d8-27e722110e4b
# ╟─41701be6-a662-5692-acdc-3338e7142fa9
# ╠═d3dde211-12b6-55d6-9c90-1128695ce1cb
# ╟─7e197b89-2f00-519b-9e95-9ebc0d920afa
# ╟─0bf590db-27cb-57bb-a284-8a4c49b8aef4
# ╟─f642bd1c-e1c6-5fbb-8148-a6ab71f38cf5
# ╟─6866386a-e39f-57ee-8694-686c3bdd516e
# ╟─883029ef-550b-5ae4-9654-b14f45a11ca9
# ╠═b81df694-f657-5bb0-802b-62dc2538d4d1
# ╟─9c4770be-adac-5b00-814a-99383663899a
# ╟─215235c9-eed5-56e8-9b90-d42d690ed7bb
# ╟─b8a1cd21-6998-5977-92ef-13038f3fd80e
# ╠═ac0e5a97-0d80-52cd-8bc3-def1a1265d41
# ╟─d3640fd5-fa1e-5219-9e27-71610a21f945
# ╠═842f2c84-406e-5ff0-83a4-e771e8669a18
# ╟─a433fdbc-2c34-5cef-91f2-a624a6461927
# ╟─c080a283-0909-5858-aeb3-4a434f2c2329
# ╠═585fa77f-c932-598c-a44b-ed4dc70e7c25
# ╟─b9275d2b-8a8f-59f5-ab29-142d7a028028
# ╟─e0e8ffa8-c59c-5d8d-a33f-4c54e8391842
# ╠═ebe25ee2-2d34-52cf-87ac-8dbb60b2d4da
# ╟─98d3841f-6799-50f1-bb6b-900379fde91d
# ╟─3504760c-508a-5771-80d4-94db1413538b
# ╟─33982fc5-eeeb-5da5-8c58-d3b1e403575e
# ╟─d76ec8b1-f33f-5288-a995-a21c152f04de
# ╟─b5b60642-d548-53fe-80d7-bb002a55dee1
# ╠═7a7b8429-16fa-5fbd-9712-4e956de11394
# ╟─4b6bf99f-6030-5789-9fb2-10fff3231856
# ╠═09d91651-5e2b-550c-8d84-542b9bd09dca
# ╟─aa71057c-e605-5407-8688-d418be27ded3
# ╟─a7122288-56f5-5268-9287-30853564128d
# ╠═3959eca8-79d7-54a0-bb96-05f823fb3250
# ╟─bf33ae92-2a30-5fcf-a87e-c179ed2d6457
# ╠═6ce0cd29-bd32-5830-bb04-3eb5177f37ba
# ╟─b69978e4-808b-599e-bab0-1c68a3928afd
# ╠═7a54c56a-3565-5904-a830-910d8e606f3e
# ╟─7e168e42-073d-57c4-be37-ceef85c967bd
# ╟─59569bcf-c486-5eee-ada1-9188add44ea2
# ╠═680789e9-59c8-5a3a-b25a-caffb117aed4
# ╟─34397ce1-c3b9-5927-9ccd-2ba918e2c2f2
# ╠═a3ef55ad-d9ac-5640-9248-0569b2a7394a
# ╟─eccd5b94-8ca4-50d3-a048-e22a3d7b61d9
# ╠═46bc43a6-5bad-5cf6-b145-4e8031514f11
# ╟─e0192187-1093-5131-ae83-ea5c3de9d0c1
# ╠═59e68a57-29de-5564-a248-665ce604ad5c
# ╟─a76ace55-7d79-5ae3-8aaf-5600617d08b7
# ╠═2068a6fd-d411-5bd7-9a79-8a5ee8d57bd0
# ╟─f58fd378-e4a4-57a1-a49c-49a0f3ced396
# ╠═774d04b4-b1da-554d-bbba-ad75bad5d99e
# ╟─d22fda23-5284-5c1b-ab98-88df410b7c17
# ╠═d5a6e1db-b9b8-5375-9c27-8440661f9a68
# ╟─f76a363e-19f2-5cea-ac5a-aaa22dfe5b3b
# ╠═74ead1af-c7f3-5370-8391-5cbe1a55f751
# ╟─9d4d90ce-a7fb-5036-9998-362685d270d3
# ╠═ad8a595f-0cf7-52f6-bfc2-77a3c9f2b5d8
# ╟─c83f40a3-7c06-5ed2-afb7-073288bee72f
# ╟─149d06a5-e225-546d-b7c4-ca693411cc85
# ╟─fc9641d2-ea1c-50ca-a489-bad2ee521a80
# ╠═91bb3bd7-f38a-5218-bd4b-3c1db3798d41
# ╟─f84039b3-a818-5ac2-8337-4f0643f734a6
# ╠═58464072-0f72-5827-9fc7-4548411816cd
# ╟─998c0dd9-fe8f-58c7-a43c-f84ee92caf45
# ╠═0abc5661-b86c-5b1f-abfb-16a4f9f51644
# ╟─3bd21b02-1eeb-51cd-b467-3c293272ec46
# ╠═88210300-8e1b-564b-8cbd-909b975164a6
# ╟─07ad9969-f61f-5bf8-932b-8d331c3e9db7
# ╠═0903082f-957a-5603-8f00-a2bca4989bb3
# ╟─746ce55c-e43b-545e-889b-5bc332814b1a
# ╟─0bfdb110-00fb-5e44-9d0e-47a1c877e629
# ╟─9bf32df4-b935-5c64-9b12-c928e4e4784c
# ╟─eb047405-25c5-5351-bb78-d40c7cfc499d
# ╟─a3b3b246-9a98-5789-9594-f2edfb7dca81
# ╟─4ad2b31d-c238-5d2e-80f3-ba37cd3f3efe
# ╟─f92cc18c-4050-53a2-a3bf-b5e0c653d880
# ╠═4378c5d6-3b5a-5dcf-b959-681eaf1712cf
# ╟─7c30704b-34c8-5b21-abd5-a4dec678a5e2
# ╠═0f07d7fd-b88b-5921-9cd9-fab29777aa2b
# ╟─d60f2264-637f-5fb6-9a4c-521628d87c25
# ╠═86c57d8e-bcad-5854-ace1-5693c8274c7a
# ╠═2270f5dc-5c33-5f20-a1bf-d56348893830
# ╟─b07627fb-fbd1-5fdd-b7de-20945233e340
# ╟─e6b8be29-e122-5450-8fb0-8e816b554201
# ╠═6ed7fee1-db51-5eb8-83d8-67bfd6f0e12e
# ╟─e3e45db4-9e65-564b-9ca4-327626d6f0a4
# ╠═82f57dab-1bcd-5a5b-a141-cce3f229293b
# ╟─f89b585d-b51d-519b-b759-9f4c72325d1c
# ╟─1c9318f7-640b-5fb4-83f5-7fab27dae033
# ╟─436e7dd0-2c61-58e6-8c6c-6d0d559115da
# ╠═3777ceec-c5e7-59d7-96cd-8dd2afeb581a
# ╟─a7b10c23-82b7-5a16-bd79-22017dcfca97
# ╠═51994fb1-81f5-58b8-9c4b-7600a30eb466
# ╟─759dd431-70fd-54fb-82f1-1210bd1c56cd
# ╠═9afab407-d72e-5d36-b451-db85341a2390
# ╟─10a9af67-55ed-5eec-8c75-d11033c41ba0
# ╠═0dde6cc9-9f5d-53d6-963b-9e0a30d99ca6
# ╟─94a091d5-d3e3-5d8f-b89d-ca539b562d36
# ╠═22d621c1-99d9-5c8d-9242-994e33e21c88
# ╟─603e578f-c3ea-557d-8540-5540d9c402fe
# ╟─174ca263-4ddf-54de-a27c-3467550cbfaa
# ╟─5c9f3f76-5ed4-5fea-9336-8f9cd6716c10
# ╠═656be427-9d54-5c11-95d4-6007e3438726
# ╟─0102f647-2fa9-555f-a953-d2ad15cd8446
# ╠═cd405b83-d024-58a1-bf1c-def67ea5af96
# ╠═9768319a-a82c-5cb9-ade3-537f5099bd38
# ╠═39e8f582-373e-5ca1-ba01-a5590c5bec7f
# ╟─513f3289-7739-55ff-b1c6-7b8689283662
# ╠═f91e3feb-a4d8-5b34-802b-01bd72e8136f
# ╟─a219e98a-2b57-5ebc-835d-af252ba0b70b
# ╠═3fe0f221-e05a-57c9-85b9-ed512ba965d5
# ╟─a7d8fbb1-13c0-517e-96d3-ba7bb7bac92f
# ╠═df4bdd27-92a4-579f-8024-acf14b2e7f2b
# ╠═1d126724-7b96-5597-a9ae-5600d210f724
# ╠═6a0032dc-57cd-53f6-a823-20df1aba0d31
# ╠═7802185c-2ae6-53d3-8128-a176b5a66f6b
# ╟─6408e4a5-a780-55a1-898d-15b622798a3c
# ╠═7c10b3f4-ca42-5309-bc09-89b9232fbaf6
# ╟─f2aeb010-4491-53ee-9dfa-d095440fc3da
# ╠═78ac9885-3b5c-549d-8edb-ba7f009d443a
# ╠═d1885993-74b6-5f64-9fec-10a34247096a
# ╟─9707f589-475a-5f74-878e-eccf2b171fef
# ╠═e9eb397b-9a32-55f8-8e33-412b0a1bb69e
# ╟─95471a6e-7517-501b-9c57-f63e4d89eb58
# ╟─9f1614aa-08e2-5039-91bd-b5235ae65006
# ╠═4ba7e1cd-2fed-5591-b3ff-bfee18e487e5
# ╟─38b3b7a0-bd97-5535-ad12-fd72607363ac
# ╠═44be6c8e-ae1b-57a6-bd06-d873ce5b5986
# ╠═e325813f-c2a5-5e40-ad73-62ef26df5b15
# ╠═b2297747-0d46-5d2c-b6a8-b9a145210680
# ╟─98e95be8-694c-5fc7-bd0d-5a4c5b679b41
# ╟─cdfc29ae-0035-5951-bbc9-d25c23f113b7
# ╟─ee8f7076-fb65-5ca3-acc5-774cfd8c0d72
# ╟─1d133a2d-5eaa-548d-be5a-0439d6fef8ca
# ╟─5e724bee-5c03-52c0-9c45-d7322fcd4ba5
# ╟─090ca995-4593-5a7a-a6a4-518fe7bebf74
# ╟─4cb9060e-6d52-590e-af5c-66abf3f0885c
# ╟─905b6f4f-6005-5c1e-9c0e-fa8b1b4a093e
# ╟─48a901d1-6514-5d6f-bd50-478b91b3a895
# ╟─2b2ce078-d00a-5a32-bca6-05ac7f0db1e4
# ╟─67cc7686-6086-50aa-be90-b65950b31e5f
# ╟─5111cd59-202e-5745-9553-5f46019e51fc
# ╟─4b2509aa-e159-54b3-bcc0-34224193d9e2
# ╟─b8be8b46-4d8e-5aed-8c3e-eabb183d898d
# ╟─38f5fc7f-721c-50e1-a6da-3c48359ec943
# ╟─2d7df016-758f-5577-8ba1-25c0df486596
# ╟─a08c4636-849b-579d-99b0-30165e4c0c5c
# ╟─1da9c72a-a651-5bf7-9073-c48ad956c59d
# ╟─0541ab2b-82fd-5ded-9c54-94bf4ead7414
# ╟─0f002c83-8edc-5d43-a14e-ae75a6764114
# ╟─f146ffc5-08d7-5d53-9de3-9b7fe037571d
# ╟─2136c842-5c9c-548c-8372-ee80ddb6ffff
# ╟─6b551182-7c2e-5909-9a31-b561a6f0589a
# ╟─33ce5819-d3e1-5264-9763-00b10161c7c5
# ╟─a3248da9-8081-5e75-b174-ac37b29195f7
# ╟─f1aa92b9-d3f5-5e61-8adb-9f6441918262
# ╟─1479c3a0-b56e-54fe-8bf5-749682357566
# ╟─31c0e510-db94-5198-89ab-2e4ec22acb50
# ╟─ae375977-c55b-5c20-a069-2d661cd446fa
# ╟─bc5864cd-afe9-5511-a5f1-5041ce92322b
# ╟─978326e7-304d-5fe1-b648-d29ede2a93ab
# ╟─300b861d-c0da-53cc-84b5-a84296e959bf
# ╟─b389432c-ec70-57c8-aca1-c5dbfe02130b
# ╟─257b7596-ef42-5363-a0f4-eb95e996488e
# ╟─376e0677-bfab-58cf-bec8-d393edac9101
