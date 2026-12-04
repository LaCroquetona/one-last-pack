# Changelog

Numeración `0.X.Y`: el último número sube con cada versión de prueba (una
parte de una fase); el del medio solo cuando termino una fase entera y la doy
por buena. Los arreglos de una versión que todavía estoy probando van en esa
misma versión. El juego se queda por debajo de 1.0 hasta que esté completo.

Fases (hasta la 0.8): fase 1 = v0.6.0, fase 2 = v0.7.0-0.7.1,
fase 3 = v0.7.2-0.7.4, fase 4 = v0.8.0-0.8.2. Desde la v0.9.0 ya no hay
fases: se sigue el roadmap. La v0.9.0 se preparó como v0.8.3 y salió con
otro número.

## v0.11.3 - 2026-11-21 - Repaso a fondo y tins de todos los sets

- **INSPECCIONAR cobra vida**: la carta grande se inclina y brilla al pasar
  el ratón, se balancea un poco, se mueve al arrastrarla y vuelve con un
  rebote. Se acerca con la rueda o pellizcando (de x3 a x6). Se gira con
  clic derecho, F o doble clic (arrastrar ya no la gira).
- **Tins de todos los sets**: del S3 al S8 también salen en la tienda, cada
  uno con su top loader de color y sus promos. Las promos que ya había no
  cambian.
- **Fundas de chase**: ahora son la secreta de cada set, también en el S7 y
  el S8.
- **Sobre acolchado nuevo** en los envíos de la venta: se nota el bulto del
  taco por dentro y lleva cinta.
- **Venta en directo**:
  - Si abría otro sobre (o pulsaba espacio) mientras salía el resumen de
    un comprador, su pedido se quedaba colgado en la mesa. Ya llega a su
    hueco y sale el paquete.
  - Coger el móvil a mitad de un resumen ya no deja la apertura colgada.
  - No entran más pedidos que huecos, también los del chat de Twitch.
  - Un producto que compra alguien del chat y se queda a medias: al cortar
    el directo se le devuelve lo que no se abrió y sus sobres son tuyos.
  - Al cortar el directo a mitad de un envío ya no sigue saliendo el
    paquete sin columna.
  - Al cerrar el directo, lo que quede suelto en el tapete se mete en el
    taco.
  - HITS ordenados por rareza y, a igual rareza, por nombre.
- **Mesa**: fuera el botón RECOGER MESA (el taco se arrastra al armario).
  Al pasar el ratón por el taco o por las holos se ve la carta de debajo.
  SACAR SOBRES solo sale en las cajas. Las cartas que van volando ya no se
  cogen ni salen en el abanico.
- **La carga del sobre**: en cuanto sale el aura con el color del premio,
  el sobre se abre solo; ya no se puede guardar.
- **Armario**: SACAR DEL ÁLBUM en VER COPIAS deja libre una carta de un
  álbum especial. Las placas del canal ya no enseñan FICHA, VENDER ni
  PUBLICAR (la ficha petaba).
- **Móvil**: al vender algo que tenías apartado te avisa antes, y lo que
  compres después ya no sale apartado. Los precios de la tienda que enseña
  el móvil son los de verdad (con la rebaja de MAYORISTA). Los avisos ya no
  se gastan con la pantalla en negro.
- **Menú**: una partida de una versión vieja sale como PARTIDA ANTIGUA y
  pide confirmación antes de borrarla.
- Las reimpresiones dejan el set agotado 15 días como poco.
- Fuera el SOBRE DE RESCATE GRATIS de la tienda.
- Un sobre suma al encargo más antiguo primero.
- Nombres nuevos en el chat.
- Arreglos: una caja apartada ya no se abre en la mesa; lo que escribes
  (nombre de carpeta, canal) se acaba al pulsar otra cosa; "+1 A TU
  COLECCIÓN" cuenta bien las promos; la noticia nueva del día ya no la pisa
  una vieja; copiar la partida 1 cambia también las cartas del menú; y
  más cosas pequeñas de guardado y de rendimiento.

## v0.11.2 - 2026-11-18 - Árbol de mejoras

- **Las mejoras son ahora un árbol** en la app MEJORAS del móvil. Se
  arrastra para moverlo, se acerca con la rueda, pellizcando o con - y +,
  y CENTRAR lo devuelve al centro. Cada nodo enseña si se puede comprar,
  si está a medias o al máximo, y su ficha dice qué da el siguiente nivel.
  Las de después de la demo se ven apagadas.
- Cinco ramas: SUERTE, VENTA, DIRECTO, TIENDA y MESA. Algunas piden una
  mejora de otra rama antes (VENDER TIN pide TIN, TIENDA EN EL PERFIL pide
  MANOS RÁPIDAS): se ven punteadas y la ficha dice qué falta.
- Niveles de uno en uno, más baratos al principio y más caros arriba.
- Mejoras nuevas:
  - VENTA EN DIRECTO: ya no va por seguidores, es una mejora barata. Al
    llegar a 50 seguidores, un aviso te manda a comprarla.
  - PIEDAD CORTA: te aseguran una holo o mejor antes.
  - CUPO POR PRODUCTO: la tienda te guarda los productos sellados aparte
    de los sobres.
  - TIN, BLÍSTER y DISTRIBUIDOR DE CAJAS: el tin y las cajas salen en la
    tienda con su mejora; cada nivel de BLÍSTER es uno más al día y cada
    nivel de DISTRIBUIDOR, una caja más al día.
  - VENDER BLÍSTER, VENDER TIN y VENDER CAJAS: en la venta en directo te
    piden productos enteros.
  - MÁS PEDIDOS: hasta 5 compradores a la vez en la venta.
- CUENTA PRO y BUENA REPUTACIÓN tienen 5 niveles; al máximo, la oferta
  del móvil puede subir hasta un 50%. PROVEEDOR tiene 4 niveles más grandes.
- Partidas guardadas: las mejoras vuelven a cero y se devuelve todo lo
  gastado en ellas.
- La tienda recibe menos sobres sueltos al día: 6 en el lanzamiento, 12
  después y 15 en la reimpresión.
- El ritmo normal de apertura en directo sube a 5 sobres por minuto.
- El móvil tiene el cuerpo casi negro y las barras del color de la
  pantalla, para que no parezca un rectángulo pegado.

## v0.11.1 - 2026-11-11 - Cartas en la mesa durante el directo

- **En directo, las cartas se quedan en la mesa**, en zonas pintadas en el
  tapete:
  - **TU TACO** (abajo a la izquierda): lo que no es hit, en un taco con su
    contador que coge 1 px de grosor cada 4 cartas (cian si van
    enfundadas) y se le ve un poco el lado. Si no cabe en su recuadro,
    asoma por arriba. Al dejar el ratón encima se abre en abanico (en el
    móvil, tocándolo); tocar una carta la abre en INSPECCIONAR. La promo del
    blíster y del tin también va aquí (o a hits).
  - **HITS** (abajo): las holo, en su propio taquito con abanico; al lado,
    en fila, lo de encima (alt holo, full art, secretas) y todas las
    promos. Si no caben se solapan con la mejor delante. Se les puede soltar una funda o un top encima.
  - Las cartas del taco y de los hits se pueden sacar al tapete; al abrir
    el siguiente sobre vuelven a su sitio.
  - **PEDIDOS** (en la venta, a la derecha): un hueco por comprador con su
    post-it (nombre y progreso, "S1 2/3") y su taquito. Al completarse, el
    taco se mete en un sobre acolchado y sale volando con lo cobrado; el
    chat reacciona.
- El taco y los hits se quedan aunque abras otro sobre o acabe el directo.
  Para guardarlos, arrastra el taco (te lo llevas entero) o un hit a tu
  caja: se van todos los de ese grupo. Si sueltas el taco en otro sitio,
  vuelve al suyo. Sin directo, la mesa va como
  siempre.
- El primer directo de venta lo explica todo en cuatro frases.
- Las cartas de la mesa tienen siempre el mismo tamaño: no cambian al
  moverlas.
- Las promos se enfundan siempre con el servicio de fundas.
- En directo, el resumen del sobre y los textos de ayuda van más arriba, y
  lo de la esquina (caja abierta, sobres de la ETB) se aparta para dejar
  sitio a los pedidos.

## v0.11.0 - 2026-11-11 - Sets reordenados, calendario y colabs

- **Sets en otro orden**, para que la subida de precio sea más suave al
  principio: S1 (2 €), S2 tierra (5 €, antes S3), S3 viento (3 €, antes
  S6), S4 hielo y metal (8 €, antes S2), S5 veneno (6 €), S6 astral (12 €,
  antes S4), S7 luz (9 €, antes S8) y S8 dragón (15 €, antes S7). Cada set
  conserva sus cartas, sus dibujos, sus precios y sus colores; solo cambia
  el número. Las promos y fundas van con su set (el tin ahora es del S1 y
  del S2 nuevo).
- **Calendario**: el S1 sale el primer día y los siguientes, al principio
  cada 10 días y luego más espaciados (hasta 20). La 1ª edición dura algo
  menos (16-20 días).
- **Colabs**: se anuncian el día antes y solo se venden 2-4 días a precio
  oficial; en el móvil pone QUEDAN N DÍAS o HOY ÚLTIMO DÍA. Después, solo
  en la reventa.
- **Mesa**: sin los bocadillos amarillos de ayuda.
- Las partidas de versiones anteriores no cargan (cambian los sets).
- Herramientas: el arnés va más rápido (PC y móvil a la vez, reloj y
  semilla fijos, las pruebas salen iguales en cada pasada) y los bots
  pueden dejar partidas guardadas como punto de partida.

## v0.10.5 - 2026-11-10 - Arreglos de la 0.10.4

- **ALT**: ahora tienen ALT todas las holo y las full art (antes solo unas
  pocas), y una ALT nunca sale más de 1 de cada 5 veces que sale su carta.
  Antes, para que salieran tan a menudo, algunas cartas salían casi siempre
  en ALT (Bosque y Trueno, 8 de cada 10). Cada ALT sale menos y vale más; lo
  que vale un sobre de media no cambia.
- **Venta en directo**:
  - Lo que compra alguien entero (blíster, tin, ETB o caja) es suyo: solo
    cuentan los sobres de ese producto, y su promo, sus fundas, sus tops y su
    sobrecito se los lleva él. Hasta que no acabas sus sobres no abres otro.
  - Con solo productos (sin sobres sueltos) también hay compradores. El chat
    ya puede pedir tins y cajas (`!comprar tin`, `!comprar caja`).
- **Sobres de torneo y sobrecitos promo**: se pueden apartar desde el
  armario. Apartados no salen en los ganchos de la mesa ni se venden.
- **Colabs en el mercado**: precio oficial fijo mientras queda stock y como
  mucho 5 por cliente (antes 3). El stock baja cada día hasta AGOTADA; luego
  sigue en la lista unos días con el botón de la reventa, que sube cuanto
  menos quedan.
- **Fundas y tops**:
  - Al girar una carta del inicio ya no pierde la funda ni el top.
  - En los montones del armario, cada copia de detrás enseña su funda y su
    top (delante, las que llevan algo).
  - INSPECCIONAR: el top básico salía de la lista cuando la carta tenía
    funda. Ya sale.
  - La funda de premio de cada set lleva el bicho de su carta (la del S1
    enseñaba otro).
  - Lo que se enfunda solo cuenta para los encargos de enfundar y de top.
- **Colabs y placas en blanco**: si se pintaban por primera vez dentro de
  una lista con recorte (el mercado), salían casi vacías. Arreglado.
- **Mesa**: en la balda, pilas de 2 (cajas y ETB) o 3 (tins) con su
  contador, cada una justo encima de la otra; ya no tapan el selector de
  set.
- **Tin** sin los píxeles sueltos de las esquinas y con el cuerpo alineado
  con la tapa.

## v0.10.4 - 2026-11-09 - Caja de 36 y chat de Twitch

- **Caja de 36 sobres**, como una de verdad (antes traía 18), con el mismo
  descuento: la del S1 sale a unos 65 €. Así la ETB queda como la opción
  barata y la caja como la compra gorda. Las cajas que tengas cerradas
  también traen 36.
- **Caja expositor**: al abrirla, la tapa se queda de pie detrás como cartel
  y los sobres salen de cara en tres columnas de 12, que se gastan de
  delante a atrás. Cada sobre pequeño es el sobre de verdad en miniatura.
  La tapa cerrada lleva el mismo dibujo que el cartel (rombo en medio y
  rejilla de rombos a los lados) y el frente, el nombre del set en la franja
  negra. La tapa ya no sale volando: el cartel sube mientras asoman los
  sobres.
- **Chat de Twitch**:
  - Sin antispam: sale todo lo que se escribe.
  - `!comprar` en la venta de sobres: `!comprar 3` pide 3 sobres,
    `!comprar etb` una ETB y `!comprar bl` un blíster. Como mucho 3 compras
    del chat a la vez entre todos y una por persona; con el tope lleno el
    mensaje no sale. Arriba se ve COMPRAS 2/3 y cada compra sale como aviso.
  - `!soplar`: cuanta más gente sopla, más tiembla el sobre antes de abrirlo.
  - `!pausa` y `!seguir`: tus mods (y tú) paran y vuelven a poner las ventas.
  - Tarjeta con lo que puede hacer el chat: botón COMANDOS junto a TWITCH y
    unos segundos al empezar el directo, con las palabras que sacan emoji.
  - Unas 40 palabras más que pasan a emoji (BASADO, SUS, NPC, CLUTCH,
    SUERTE, GRACIAS, BRUH...), solo en mensajes cortos o al final.
  - Los emotes propios del canal sacan un emoji según su nombre (LOVE,
    POG, LUL, SAD...) y, si no dice nada, uno fijo: el mismo emote siempre
    da el mismo.
  - Subs: los meses de las resubs, quién regala una sub a quién y, con un
    regalo de varias, un solo aviso con lluvia de emojis según cuántas son.
- **Arreglo**: pasar el día ya no peta en partidas que tenían guardadas
  cartas que ya no existen (promos de una versión anterior).

## v0.10.3 - 2026-11-03 - Carpetas, promos y arreglos

- **Inicio nuevo**: a la izquierda, PARTIDA 1, 2 y 3 con su día y su
  dinero, COPIAR LA PARTIDA 1 AQUÍ, CONTINUAR, PARTIDA NUEVA, OPCIONES,
  REPORTAR BUG y SALIR. A la derecha, un abanico con tus mejores cartas de
  esa partida (mezcladas cada vez; sin partida, al azar). Se cogen, se
  arrastran y se giran al tocarlas. VACÍA ya se lee.
- **OPCIONES**: VER TUTORIAL y PANTALLA COMPLETA pasan aquí, con un
  TUTORIAL SÍ/NO nuevo. Sin tutorial no hay intro ni explicaciones y lo que
  se desbloquea llega como aviso pequeño.
- **Carpetas propias**: en ARMARIO > ÁLBUM, de pie en la estantería junto a
  los álbumes (hasta 12). Páginas de 9 bolsillos, tapa con los colores de
  un set y nombre (de una lista o escrito). Abajo está tu colección con
  filtros (set, rareza y SIN CARPETA): arrastras una carta a un bolsillo y
  entra su mejor copia libre. Tocando un bolsillo sale INSPECCIONAR para
  cambiar la copia o sacarla; arrastrándola fuera vuelve al armario. Las
  cartas de una carpeta no se venden, ni se publican, ni van en la venta en
  lote, y siguen contando para el álbum.
- **Promos**: cada set tiene las suyas (16 en el S1 y el S2, 14 en el
  resto, que no tienen tin), con los bichos y nombres de sus cartas, los
  colores de su set y un estilo según de dónde salen. No cuentan para el
  100%: cada set tiene su página de PROMOS en el álbum de 1ª edición. Van
  numeradas seguidas de un set al siguiente (P001-P014 en el S1, el S2
  empieza en P015...); la ALT lleva el número de su promo.
  - ETB y caja: traen un sobrecito promo (1 de 4; la dorada sale menos y vale
    más), del tamaño de un sobre y con su propio diseño (la de la ETB con
    los colores del set; la de la caja, negra con estrellas). Se queda en la mesa: al tapete se abre y
    a tu caja se guarda como producto sellado, con su precio, y se vende en
    el armario SELLADO o en el móvil.
  - Blíster y tin: su promo (en el blíster se ve en pequeño y en diagonal a
    través del plástico, igual que la carta) y, 1 de cada 10, su ALT dorada.
    Al abrirlos en el tapete la promo sale a la vez que los sobres y vuela a
    la mesa.
  - Preventa: mientras un set está anunciado, una compra de 15 € o más de
    una vez en la tienda te da su promo (una al día).
  - Torneo: sobres de torneo en el mercado del móvil (PROMOS Y TORNEO) con
    3 promos: participación, top 8 (plata) y la final (dorada, la más rara).
    Cada vez hay menos y suben.
  - Las promos no se reimprimen: los primeros 60 días después de salir su
    set se quedan quietas y luego suben solas, las doradas más deprisa.
    Las mejores pueden acabar valiendo 100-300 €.
  - Colabs: cada 15-20 días sale una carta ONE LAST PACK X una marca de
    broma (24 marcas). Pocas copias, solo en el mercado (arriba del todo),
    se agotan rápido y suben deprisa. Como mucho 3 copias.
  - Álbum ESPECIALES: la primera carpeta de la estantería (negra y oro). Las
    primeras páginas son las colabs y las últimas, las placas del canal.
  - Placas del canal: One Last Pack te manda una por CORREO al llegar a 100,
    500, 1.000, 5.000 y 10.000 seguidores (bronce, plata, oro, rubí y
    diamante), con el nombre de tu canal. El correo cuelga en los ganchos de
    la mesa y se abre en el tapete. No se venden.
  - Logros nuevos: tu primera promo y todas las promos de un set.
  - Por su promo, el blíster S1 pasa a 4,10 €, el tin S1 a 11,50 € y la ETB S1
    a 18,10 €. Ningún producto da más del 105% de lo que cuesta.
- **Economía**: todas las cartas (también las promos) valen un 7% menos. En
  las partidas empezadas los precios bajan poco a poco, como cualquier
  movimiento del mercado.
- **Mercado del móvil**: en cada carta se ve si la tienes a la venta (EN TU
  TIENDA X2) y cuántas vende la gente hoy. En SELLADO, cada producto se
  toca y abre su ficha con su gráfica, lo que tienes, VENDER y quién lo vende.
- **Arreglos de la 0.10.2**:
  - La funda con diseño se ve de frente: su dibujo asoma 1 px por detrás de
    la carta y el brillo del plástico va encima.
  - La funda básica por detrás ya se ve, con su filo como de frente.
  - El pack de fundas del set trae cada día un diseño (lisa o rayas, van
    alternando) y la ficha dice cuál.
  - Las flechas de la tienda ya no se iluminan con las pestañas.
  - En el MIX, tocar las fundas o los tops básicos ya no los compra: abre su
    ficha con su botón.
  - Los top loaders sin carta se ven vacíos (tienda, cajitas y fundario).
  - El tutorial del armario abre cada pestaña mientras la explica.
  - Con el tutorial apagado, entrar en una app o una pantalla nueva ya quita
    su punto rojo.
  - En la mesa, las fundas colgadas van siempre a la izquierda (sin top
    loaders ya no se quedan en el medio).
  - El aviso SIN DINERO solo sale si tienes una repetida que vale al menos 5
    sobres y, como mucho, cada 3 días.
  - Chat: las palabras que pasan a emoji ya no rompen la frase (solo si el
    mensaje es entero de esas palabras o son coletillas del final), y las
    frases que dependen de algo (la caja, el blíster, el tin, la ETB, la 1ª
    edición, la reimpresión, el set 2, "esa carta") solo salen cuando toca.

## v0.10.2 - 2026-11-02 - Fundas con diseño e INSPECCIONAR

- **Varias partidas**: en el menú, PARTIDA 1, 2 y 3, cada una con su día y
  su dinero. Se puede empezar de cero, ver el tutorial o tocar cosas en una
  sin perder las otras, y en la 2 y la 3 hay COPIAR LA 1. El juego se
  acuerda de la última que usaste. La 1 es la de siempre (`partida.lua`).
- **Fundas con diseño**: la básica sigue siendo la transparente (detrás se
  ve el dorso de la carta). Las de diseño se notan de frente por el filo
  del color de la funda y, al girar la carta, por su dibujo. Son solo de
  estilo: no cambian el precio y no se venden sueltas; al vender la carta,
  su funda y su top vuelven a su caja.
  - Tienda del set: pack de 10 lisas o de rayas (al azar) con sus colores.
  - ETB: 10 fundas con el motivo de su set (llamas, olas, dunas, galaxia,
    burbujas, nubes, escamas y sol); 1 de cada 10, holo o plata.
  - MIX: cada 3 o 4 días sale una funda de temporada (ajedrez, lunares,
    atardecer retro, circuito, camuflaje, tartán, dorso clásico, noche),
    con aviso en el móvil y su raya en el calendario. Luego se va.
  - Premios: la de la chase de cada set al completarlo y la dorada por el
    MASTER SET.
- **Top loaders con diseño**: del color de su set (los trae el tin), con la
  pegatina de un set (pack del MIX) y el magnético (marco negro con filo
  dorado, en el MIX).
- **Mesa en 4 filas**: 3 ganchos de sobres (con flechas si hay más), los
  blísters, las fundas y los tops básicos colgados y dos cajitas: fundas y
  tops con diseño. En cada cajita, < > cambia el de arriba y tocando el
  nombre sale una rejilla con todos los que tienes (TODAS, SET, MIX,
  ESPECIALES). Se arrastra a una carta (si ya tenía funda, la de antes
  vuelve a su caja) o se suelta una carta de la mesa encima de la cajita.
  El autoenfundado usa siempre lo básico colgado.
- **INSPECCIONAR**: al tocar una carta de la mesa, la grande del armario o
  una del álbum, sale en grande y se gira con clic derecho, F, doble toque
  o arrastrando a los lados. Ficha con COPIA, FUNDA y TOP con flechas, tus
  copias en fila, VENDER ESTA y AL ARMARIO (las de la mesa).
- **FUNDARIO** en el armario: los diseños conseguidos y los que faltan, de
  fundas y de tops, con su logro (10 distintas).
- **Blíster**: ya no se rasga al tocarlo. Se arrastra al tapete, se abre
  con animación y sus 2 sobres van al abanico de la esquina. Tocándolo sale
  SACAR SOBRES. En la venta, si alguien compró el blíster entero se abre
  para él; si compra un sobre suelto, se vende uno de la esquina.
- **Precios**: blíster 10 céntimos más barato (S1 3,90 €), tin y ETB algo
  más baratos (tin S1 11 €, ETB S1 17,60 €). Ahora los productos dan un
  poco más que su sobre: blíster ~82% (S1 92%), tin y ETB ~85% (S1 95%).
- **Balda de la mesa**: cada pila con su ancho de verdad (las cajas ya no
  tapan las ETB) y el mueble con su lateral en perspectiva.
- **Chat en español** con la jerga de los chats de aquí: F, GG, EZ, pog,
  sadge, kappa, clip, AFK, BRB, chetado, manco, carrear, tryhard, salseo,
  funar, illo, quillo, miarma, picha, noniná, fetén, ONE MORE TIME... Las
  palabras más típicas salen como emoji (XD, F, GG, ILLO, OLE, CLIP,
  palomitas para el salseo, músculo para lo chetado...).
- **Emojis**: 35 nuevos (palomitas, claqueta, chancla, tortilla, músculo,
  enfado, mueca, a mimir, sudor, guiño, hola, pizza, corazón roto, cebolla,
  bocata, gato, perro, lupa, reloj, regalo, ancla, globo, pato y XD, OLE,
  ILLO, UFF, +1, TOP, GOD, CLIP, YOLO, OP, BRB y AFK).

## v0.10.1 - 2026-11-02 - Chat vivo y Twitch

- **Twitch**: el juego lee el chat de tu canal por IRC, sin iniciar sesión.
  Se pone en OPCIONES (o con CONECTAR TWITCH en el panel del directo) y se
  vuelve a conectar solo al abrir el juego. CHAT DEL JUEGO: MEZCLADO (tu
  chat y el del juego juntos) o SOLO TWITCH (el del juego se calla; los
  espectadores y las propinas siguen como siempre). Emotes como KEKW, LUL,
  PogChamp o <3 se cambian por emojis del juego. Antispam: tope de mensajes
  por segundo, uno cada 2 segundos por persona y fuera los repetidos.
- **El juego reconoce tu chat**: los saludos tienen respuesta (en
  MEZCLADO), los emotes y el hype animan un poco el directo, las raids y
  los subs salen avisados con fiesta de emojis y, en la venta de sobres,
  `!comprar` es una compra de verdad con el nombre de quien la escribe.
- **El chat reacciona más**: frases propias al abrir blíster, tin y ETB;
  rachas de sobres buenos (y un pelín más de gente), la carta que
  buscabas, los sobres de 1ª edición y las repetidas. Más frases en cada
  rareza.
- **Cadenas**: cuando sale algo gordo, el chat se pone a copiar lo mismo
  (un texto o un emoji en fila).
- **Propinas destacadas**: las de 1,50 € o más se quedan arriba del chat
  unos segundos con su mensaje.
- **Emojis**: 13 dibujos nuevos (llorando, gafas, sobre, carta, trofeo,
  rayo, billete, pulgares, manos, dado, bomba y cerebro) y F, RIP, EZ, GL y
  ZZZ. Los emojis también van dentro de los mensajes.
- **Nombres del chat** mucho más graciosos (ManosDeMantequilla, BulkLord,
  SobreAdicto2009...).
- **Venta de varios**: en el directo de venta piden 2 a 4 sobres del mismo
  set, un blíster entero o una ETB. Los sobres se cobran uno a uno al
  abrirlos; el blíster o la ETB, enteros al abrirlos, y lo que sale de
  dentro es del comprador. Una vez empezados no caducan.
- **Mercado de cada producto**: blíster, tin, ETB y caja tienen su propio
  precio, que sale del valor del set y lleva su propia tendencia (sube y
  baja sola, como mucho un 30%). En el móvil, cada producto con su línea
  del último mes y cuánto ha cambiado en 7 días.
- **Mesa**: los blísters salen de los ganchos y cuelgan a tamaño real de
  una barra debajo de los sobres (si hay de varios sets se solapan). La
  balda de arriba es más larga y honda, y lo sellado va más al fondo.
- **Armario SELLADO**: lo de un hueco se arrastra a otro (si está lleno,
  se cambian).
- **Arreglos**: al sacar un producto de 1ª edición (tin, ETB, blíster) el
  siguiente pasaba a ser de reimpresión, y por eso salían cartas de
  reimpresión y su álbum antes de tiempo. En el álbum de reimpresión, las
  cartas que tienes de las dos ediciones salían marcadas como de 1ª. El
  sobre que coges del tapete seguía contando en su gancho. DEV > +2 DE
  CADA PRODUCTO respeta la edición que hay en la tienda.
- **Tienda**: llega menos cada día (2 blísters, 1 tin y 1 ETB por set).

## v0.10.0 - 2026-11-01 - Productos nuevos

- **Productos sellados**: blíster de 2 sobres, tin del set (5 sobres y 10
  tops; de momento en el S1 y el S2) y ETB (9 sobres y 10 fundas). Cada
  producto es una línea de `datos/productos.lua` y la tienda, la mesa, el
  armario y el mercado leen de ahí: uno nuevo es una línea más. La caja es
  uno más de la lista.
- **Precios**: blíster S1 4 €, tin S1 12 € y ETB S1 20 € (el resto en
  proporción). Lo que llevan a precio base no pasa del 80% de lo que
  cuestan (S1 90%), como los sobres. Llegan cada día mientras el set está en
  la tienda y tienen su 1ª edición, como las cajas.
- **Tienda por set**: una pestaña por set (los que aún no salen, en gris y
  con su día) y otra MIX. La estantería de cada set tiene arriba los
  sobres y el blíster, en medio los tins y las ETB y abajo las cajas, con
  huecos libres para lo que vendrá (el case). En MIX están las fundas y los
  tops. Ficha de cada producto con lo que lleva, lo que vale cerrado y
  COMPRAR.
- **Mesa**: selector de set en la columna (TODO o un set). En un set salen
  sus sobres de 1ª edición y de reimpresión por separado y sus blísters. El
  blíster se rasga al tocarlo y deja sus 2 sobres. La ETB y el tin se abren
  como la caja: tiemblan, se abren y sus sobres salen volando a la esquina
  en abanico. Las fundas y los tops se quedan sueltos en la mesa hasta que
  los arrastras a tu caja. RECOGER MESA lo guarda todo.
- **Armario SELLADO**: ahora es un armario de 3 estantes de 4 huecos, como
  en la vida real: cada cosa va al primer hueco libre o se junta con lo
  mismo si cabe (20 sobres, 5 blísters, 4 tins, 2 ETB o 2 cajas por hueco).
  Si se llena sale otro armario. ORDENAR POR SET y ORDENAR POR TIPO lo
  recolocan una vez. Al tocar un hueco: lo que vale, cuántas mandar,
  SACAR A LA MESA, APARTAR y SACAR SUS SOBRES. Ahora se aparta por
  cantidad.
- **Mercado**: la sección de cajas pasa a SELLADO, con una fila por
  producto para venderlo y los vendedores que revenden ETB, tins y
  blísters.
- Logro nuevo: ELITE TRAINER (abre una ETB). 21 logros.

## v0.9.5 - 2026-10-28 - Cartas de fuera de set y MASTER SET

- **Fuera de set**: las secretas ya no cuentan para el 100% del álbum. Van
  numeradas después de las del set (en el S1, la #79 y la #80) junto con
  las cartas nuevas: un set se completa con sus cartas y pasa del 100% con
  las de fuera (el S1 llega al 114%).
- **ALT**: el mismo bicho con el dibujo de lado a lado y marco dorado. Las
  tienen algunas holo (1-3 por set), algunas full art (1-2, siempre la
  chase) y todas las secretas (con joyitas en las esquinas). La ALT de full
  art lleva un fondo de rayos y el bicho grande sobre el suelo.
- **SILVER y GOLDEN**: cada secreta tiene su SILVER (la chase, su GOLDEN):
  una placa de metal grabada con el bicho en relieve en un medallón. Brillan
  como metal cepillado y la GOLDEN lleva un aura que late.
- **Apertura especial** de SILVER y GOLDEN: la pantalla se oscurece, los
  latidos van cada vez más rápido y, al girarla, destello, explosión doble,
  cámara lenta, ¡SILVER! o ¡¡GOLDEN!! y sonido propio. El chat se vuelve
  loco como con un god pack. El resumen de varios sobres dice si ha salido
  alguna.
- **Álbum**: cuando sacas la primera de fuera de set aparece su página, con
  los huecos en ? (no se ve qué carta falta). Con todo, el set entero y lo
  de fuera, es **MASTER SET**: la página lleva marco dorado y el lomo del
  álbum se vuelve dorado con su placa MASTER. En la pestaña RAREZA van
  dentro de su rareza.
- **Precios**: cada carta vale según lo difícil que es sacarla. Un sobre de
  media vale como mucho el 80% de lo que cuesta (el S1, el 90%), así que el
  resto de cartas valen algo menos que antes.
- **God pack** más raro (en el S1, uno cada 20 cajas). La ficha de la tienda
  dice cuánto sale de fuera de set por sobre y el god pack vuelve a decir
  HOLO O MEJOR, que es lo que trae.
- **Logros nuevos**: OTRO ARTE, PURO ORO y MASTER SET.
- En la mesa, el % del set pasa de 100 con las de fuera y pone MASTER SET al
  completarlo todo.
- El panel DEV se desplaza (rueda o SUBIR/BAJAR) y ya se llega a todo.

## v0.9.4 - 2026-10-28 - Tienda, mesa y álbumes en 3D

- **Tienda nueva**: ahora es una estantería en 3D. Los sobres cuelgan de
  ganchos (se zarandean al comprarlos), las fundas y los tops cuelgan en su
  blíster y las cajas se apilan abajo. Cada mueble lleva 4 sets; con más
  sets se pasa al de al lado con las flechas.
- **Ficha del sobre**: qué puede salir en cada hueco, con una barra de
  colores y el porcentaje de cada rareza. El god pack sale como "1 de cada
  X", ya con el imán aplicado. Sin la piedad.
- **Mesa**: arriba, una balda con las cajas cerradas apiladas por set;
  debajo, un tablero con 6 ganchos de sobres (con más tipos salen flechas)
  y las fundas y los tops. Los sobres cuelgan en una pila recta y, si te
  queda alguno de 1ª edición, llevan una pegatina dorada; cuántos hay de
  cada uno sale al pasar por encima.
- **Álbumes**: una estantería con un álbum por set, el de 1ª edición arriba
  y el de reimpresiones abajo (cada uno cuenta solo sus cartas). Se abre
  tocándolo y se vuelve con A LA ESTANTERÍA o ESC.
- **Arreglos**: el aviso de pasar el día ya solo sale cuando no te queda
  nada por abrir y has acabado con la tienda. La X para rechazar compras
  del directo de venta, redibujada. Los álbumes de arriba ya no se salen
  del mueble ni parpadean al entrar por la derecha. Las flechas de sets del
  armario y el ARMARIO de arriba ya no se elevan al pasar por otro botón, e
  IR AL ARMARIO de VENTAS ya lleva al armario.

## v0.9.3 - 2026-10-27 - Encargos nuevos, velocidad de apertura y arreglos

- **Encargos nuevos**: además de abrir sobres de un set, ahora piden enfundar
  cartas, ponerles top loader o sacar cartas de una rareza (menos cuanto más
  rara: muchas comunes, una secreta, con más plazo). Los de rareza solo
  cuentan lo que sale de tus sobres desde que lo aceptas, y enfundar la misma
  carta dos veces no cuenta doble.
- **Mejora MANOS RÁPIDAS** (pestaña nueva MESA en MEJORAS, 6 niveles): abres
  más rápido. En la mesa, el botón >> de arriba a la izquierda cambia la
  velocidad de X0,75 a la que tengas, también en plena apertura.
- **Mejora LISTA NEGRA** (DIRECTO, una sola compra): en la venta de sobres en
  directo cada compra tiene una X para rechazarla.
- **PROVEEDOR** sube de golpe: +3, +5, +8, +12, +16, +20, +25 y +30 sobres al
  día, en vez de uno en uno.
- **Cajas**: ya no salen con el S2; aparecen solas al abrir 30 sobres y la
  mascota avisa de que ha llegado algo nuevo a la tienda.
- **Directo de venta** desde 50 seguidores (antes 20) y explicado en 4 pasos
  más claros.
- **Top loader sin funda**: ya no pone funda sola. Te deja, pero avisa de que
  la carta se puede rayar.
- **Premio nuevo al 90% del set** (+5 sobres), para que entre el 75% y el
  100% también caiga algo.
- **Tienda**: el god pack sale ya con el imán aplicado (y sin él entre
  paréntesis); la piedad ya no se enseña. Si no quedan sobres, recuerda que
  hay en el mercado del móvil.
- **Tutorial**: en el paso del directo ya no salen a la vez el bocadillo de
  ¡GANA PROPINAS! y la flecha. Si sale una full art antes que ninguna rara, un
  solo aviso explica fundas y tops. Al quedarte sin sobres el aviso de la
  tienda sale al momento, y si la tienda está vacía te manda al mercado. El
  armario se explica pestaña por pestaña y el aviso de coger el móvil en
  directo está reescrito.
- **Arreglos**: una carta con funda y top salía solo con funda en el armario
  y sin top en VENTAS. La carta grande del armario se salía del panel y
  tapaba su nombre. Fuera el "BUSCAS X DE 5" del álbum.

## v0.9.2 - 2026-10-27 - Tutorial con mascota y cartas buscadas

- **Mascota**: una croqueta trajeada (provisional, 3 poses) explica todo con
  su bocadillo. Se pinta a la resolución de la pantalla, sin emborronarse.
- **Explicación al entrar**: la primera vez que entras al armario, la tienda,
  el móvil o cada app (y la sección de un set, la ficha de una carta y las
  cajas de la tienda), la mascota la explica en 1-4 pasos. Oscurece todo
  menos lo que señala y no deja tocar nada más hasta SIGUIENTE / SALTAR (o
  ESC). El directo de venta se explica la primera vez que lo haces, sin
  parar la mesa.
- **Botón ?** en la barra (o en el riel del móvil): vuelve a explicar la
  pantalla o app en la que estás. VER TUTORIAL del menú lo reinicia todo.
- **Lo nuevo de otras pantallas** ya no sale como panel en la mesa: un aviso
  corto arriba y un punto rojo en MÓVIL / TIENDA y en el icono de la app
  hasta que entras.
- **Coger el móvil en directo**: la primera vez la mascota avisa de que se
  corta (y de la cámara que llegará), con SEGUIR EN DIRECTO o COGERLO IGUAL.
- **Cartas buscadas**: en el ÁLBUM toca una que te falte, o la estrella de
  su ficha en el móvil (hasta 5). Al abrir un sobre sale ¡LA QUE BUSCABAS!
  con confeti, se quita de la lista y avisa; en el mercado del set van
  primero con estrella y A LA VENTA si alguien la vende; al pasar el día
  avisa si la venden.
- **Apertura un 20% más rápida** (velocidad base 1,2: entrada, rasgar,
  revelado y resumen).
- **Arreglos**: lo que desbloquea un sobre (fundas, tops) sale nada más
  acabarlo, aunque sean dos (1/2, 2/2), sin esperar 25 s ni a otro sobre.
  Los avisos de la mesa ya no salen en otras pantallas con flechas a cosas
  que no están.

## v0.9.1 - 2026-10-26 - Atajos de la mesa, reportes de bugs y opciones

- **Guardar un sobre sin abrir**: mientras cae o está en el tapete sin rasgar,
  botón GUARDAR, arrastrarlo a la caja de cartón, ESC o clic derecho. Vuelve a
  donde estaba (la caja abierta o tus sobres) con las cartas que ya le
  tocaron: al abrirlo después salen esas mismas (no se puede usar para cambiar
  la suerte). Si alguien del chat lo había comprado, se le devuelve el dinero
  y el pedido vuelve a la lista.
- **Cajas sin abrir**: tocar una caja cerrada en la mesa (sin arrastrarla)
  saca el chip SACAR SOBRES; en el armario > SELLADO, botón SACAR por caja.
  Sus 18 sobres pasan a los guardados sin animación.
- **Caja abierta**: un sobre suyo soltado en la caja de cartón guarda todos
  los que le quedan.
- **RECOGER MESA**: sin sobres, un botón manda las cartas sueltas al armario
  (y el espacio hace lo mismo).
- **Bocadillos**: cada gesto nuevo se explica una vez con un bocadillo.
- **Lo que llevas del set**: arriba a la izquierda del tapete, el set del
  último sobre con cartas y %. En el álbum, el total con % y VER LAS QUE
  FALTAN (con su precio en el mercado).
- **Venta en directo**: las cajas cerradas también cuentan; el chat te pide
  sobres aunque solo tengas cajas.
- **Tutorial**: en el último paso pone TERMINAR TUTORIAL.
- **Música**: suena `intro_theme.ogg` en la intro y el menú; se apaga al
  entrar a jugar. Va en la carpeta `musica/`.
- **Opciones**: volumen de la música y de los efectos, guardados aparte de la
  partida.
- **Reportar bug** (menú): escribes qué ha pasado y se guarda un reporte con
  tu partida, la versión, el dispositivo y tus últimas 200 acciones; también
  se copia al portapapeles. `herramientas/reporte.sh` lo abre y carga la
  partida.
- **Pantalla de error propia**: si el juego peta, guarda un reporte solo con
  el error y lo dice (botones COPIAR REPORTE, ABRIR CARPETA y SALIR).
- **Arreglos**: el contador de piedad (sobres seguidos sin holo) ya se guarda
  al cerrar el juego; el calendario de reimpresiones llega mucho más allá del
  día 800.

## v0.9.0 - 2026-10-25 - Desbloqueos por hitos, móvil y mejoras nuevas

### Arreglos tras probarla (misma versión)

- **Avisos de uno en uno**: los ¡NUEVO! ya no se juntan. Sale uno, y el
  siguiente espera 25 segundos de juego (6 tras el tutorial). Nunca salen ni
  se miran mientras abres un sobre o tienes uno en el tapete.
- **Avisos que ya no valen se quitan**: "sin dinero" y "sin sobres" se
  comprueban al ir a enseñarlos. Gastarte todo en la tienda o poner tu último
  sobre en el tapete ya no hace creer al juego que te has quedado sin nada.
- **Desbloqueos más espaciados**: el mercado sale con repetidas tras 6 sobres
  (o sin dinero) y los encargos tras 2 directos.
- **Economía** (se ganaba demasiado abriendo rápido y revendiendo cajas):
  - abrir más de 4 sobres por minuto en directo no da más: cada sobre trae
    menos propinas, seguidores y subidón; lo viral (secreta, chase, god pack)
    cuenta entero;
  - propinas más bajas (probabilidad 0,010, las gordas piden más gente, la
    full art ya no es viral);
  - la venta de sobres en directo paga algo menos de margen;
  - las cajas de los vendedores se venden caras (de media un 12% sobre la
    tienda o sus sobres cerrados): ya no sale a cuenta comprarlas para vender
    sus sobres sueltos.
- **Chat**: las líneas largas (VENDIDO A ...) y los textos de la venta ya no
  se salen. Los nombres no llevan huecos ni símbolos raros.
- **Caja abierta**: sus sobres cuentan en SOBRES de arriba y en la venta en
  directo (antes decía "no tienes sobres que vender").
- **Menú lateral**: ya no desaparece al abrir un sobre (se ve igual, solo no se
  pulsa hasta acabar).
- **Sobre que parpadeaba al cogerlo** en el móvil: saltaba un fotograma a donde
  tocaste la vez anterior.
- **Mejoras**: CUENTA PRO enseña decimales (8% > 7,5%) y todas las
  descripciones van al mismo tamaño.
- **APK**: Android enseña la versión de verdad (0.9.0) y no la 0.5.3. Va
  firmada con una clave nueva del juego (`herramientas/clave/`): hay que
  desinstalar la anterior una vez (se pierde la partida del móvil); las
  siguientes ya se instalan encima.

- **Móvil y pantallas alargadas**:
  - en pantallas de 19,5:9 o más (Redmi Note 13 y casi todos los móviles
    de ahora) TIENDA, MESA, ARMARIO y MÓVIL pasan a botones grandes en
    columna a la izquierda, en el hueco que sobraba; en 16:9 y 18:9 siguen
    arriba;
  - en pantallas táctiles ningún botón baja de 14 de alto y si el dedo no
    acierta justo vale el botón más cercano (hasta 8 píxeles del juego);
  - los botones de la carta de la mesa (enfundar, vender, top, armario), más
    grandes en el móvil;
  - el título de las compras del directo y el "20 SEG." ya no se pisan con
    el texto grande.

- **Desbloqueos por hitos** (`src/desbloqueos.lua`, `datos/desbloqueos.lua`):
  al empezar solo hay sobres, la mesa y el directo de apertura. Lo demás sale
  jugando, cada cosa con un aviso corto (¡NUEVO! + VALE) y una flecha:
  - fundas con la primera rara; top loaders (y 3 de regalo) con la primera
    full art o secreta;
  - CARTERA, MERCADO, VENTAS y LOGROS al tener una repetida o quedarte sin
    dinero; ENCARGOS tras el primer directo; MEJORAS con 25 €; NOTICIAS y
    CALENDARIO al anunciarse el S2; CAJAS en la tienda al salir el S2;
  - venta de sobres en directo con 20 seguidores;
  - avisos sueltos: sin sobres (ve a la tienda), pasar el día y sin dinero
    (vende cartas, como mucho una vez al día).
- **Intro de 3 mensajes** en vez del tutorial de 14 pasos: bienvenida, empezar
  directo y arrastrar/abrir. Lo demás se explica al desbloquearse.
- **Top loaders arrastrables** desde la caja de la mesa, al lado de las fundas
  (si la carta no tiene funda se la pone).
- **Propinas y espectadores con umbral**: pasados 800 seguidores los
  espectadores suben mucho más lento (los de más cuentan un 20%). En lo normal
  (sobre, raras, holos) solo dan propina 25 espectadores y de los de más un
  12%; full art, secreta, chase y god pack cuentan con toda la gente (clip
  viral).
- **Arranque del canal**: con menos de 30 seguidores se ganan x2,5, para llegar
  pronto a la venta de sobres.
- **Venta de sobres en directo**:
  - se desbloquea con 20 seguidores;
  - el primer comprador llega a los ~10 s;
  - botón VENDIENDO / PARA MÍ: con las ventas paradas los sobres son tuyos y
    los pedidos esperan;
  - hype: lo que abres (tuyo o vendido) y sobre todo lo bueno da ganas de
    comprar: más compradores (x1 + hype) y algo más de margen; barrita naranja;
  - margen más bajo: 0-8% + hasta 6% por espectadores + hype (antes 8-22%).
- **Mejoras nuevas** (10 niveles baratos al principio, al máximo dan lo mismo
  que antes): pestaña TIENDA con MAYORISTA (tienda hasta -8%), PROVEEDOR (hasta
  +8 sobres al día por set) y SERVICIO DE FUNDAS (el autoenfundado ahora es una
  mejora: fundas, luego fundas y tops); en DIRECTO, TIENDA EN EL PERFIL (más
  compradores en la venta).
- **Arreglo**: sin dinero, el botón de 5 sobres de la tienda ponía el precio de
  2 (4 € en el S1).
- **Partidas de antes**: todo desbloqueado, niveles de mejora x2 (5 = 10) y
  autoenfundado incluido.
- **Bots** (`herramientas/bots`): perfiles nuevos vendeDirecto (el que sabe),
  ludopata, especulador y novato; minutos de directo al día (`MINUTOS`),
  sobres por día limitados y traza (`TRAZA=1`).

## v0.8.2 - 2026-10-22 - Paso del día, venta en directo y reajustes

- **Paso del día con fundido a negro**: la pantalla se funde, se pone el sol,
  sale la luna, el contador pasa de DÍA X a DÍA X+1 y se ve lo que ganaste y
  los sobres que abriste el día anterior. Tocar lo acorta; mientras dura no
  se puede tocar nada. Las notificaciones salen al volver la imagen.
- **Venta de sobres en directo** (nuevo tipo de directo, VENTA DE SOBRES):
  como los directos de internet, el chat te compra sobres que tienes
  guardados. Arriba del chat salen las compras (sobre, precio y tiempo, hasta
  3 a la vez, 90 s). Al abrir un sobre de ese set cobras al momento y las
  cartas son del comprador: se ven, pero se van al acabar. Pagan el precio de
  mercado del sobre con un margen del 8-22% que sube con la gente que mira
  (hasta +15% más). Si le toca holo o mejor lo celebra y ganas seguidores.
  Con más espectadores llegan más compradores (hasta 4 por minuto). El
  resumen del directo enseña los sobres vendidos y lo cobrado.
- **1ª ediciones y sellado suben más rápido** tras agotarse: una carta de 1ª
  ed va x1,9 a los 30 días y x3,4 a los 100 (antes x1,5 y x2,2); los sobres y
  cajas cerrados de 1ª ed, x2,3 a los 30 y x4,6 a los 100.
- **Mejoras reajustadas** (medido abriendo 20.000 sobres de cada set):
  - SUERTE: cada una sube unos 6-8 puntos lo que trae un sobre y con las tres
    al máximo queda en un ~100-105% (el imán de god packs a x3,5 daba tanto
    como las otras dos juntas). Segunda oportunidad hasta 16%, carta extra
    hasta 45%, imán hasta x2,2.
  - VENTA: ESCAPARATE más caro y hasta +5 anuncios; CUENTA PRO y BUENA
    REPUTACIÓN más baratas (la reputación llega más lejos).
  - DIRECTO: CÁMARA HD más cara; MICRO DE ESTUDIO hasta x2,5 propinas y
    más barato; ARO DE LUZ hasta x2,3 en peticiones y también sube el margen
    de la venta de sobres.
  - Cada nivel cuesta x2-2,3 el anterior (antes x2,4).

## v0.8.1 - 2026-10-21 - Móvil nuevo, tutorial, mejoras y directo

- **Móvil rediseñado**: ahora parece un móvil y no una tablet (más estrecho y
  alto, esquinas redondeadas, cámara en la pantalla, batería). Las apps van
  en 3 columnas sin que nada las tape y solo queda un botón de PASAR DÍA, el
  del panel de la izquierda.
- **MERCADO por secciones**: al entrar en un set eliges SOBRES 1ª ED, CAJAS
  1ª ED, SOBRES REIMPR., CAJAS REIMPR. o CARTAS DEL SET, y salen ya sus
  precios y vendedores. Las de reimpresión solo aparecen cuando ese set ya
  ha tenido una.
- **App MEJORAS** (sustituye a SUERTE), con tres pestañas:
  - SUERTE: las de siempre.
  - VENTA: CUENTA PRO (comisión del 8% hasta el 3%), ESCAPARATE (hasta 6
    anuncios más) y BUENA REPUTACIÓN (más ofertas de +20%).
  - DIRECTO: CÁMARA HD (hasta x1,5 seguidores), MICRO DE ESTUDIO (hasta
    x1,75 propinas) y ARO DE LUZ (peticiones del chat hasta x1,5).
- **Tutorial** guiado en la partida nueva (14 pasos, con flecha a lo que hay
  que tocar). Se puede saltar y repetir desde el menú (VER TUTORIAL). Las
  partidas de antes no lo enseñan.
- **Directo más llamativo**: el móvil del trípode parpadea en rojo y se puede
  tocar para emitir, el botón late y brilla con un bocadillo, y si abres un
  sobre sin directo te avisa (en tus 3 primeros directos). En la mesa vacía
  sale el consejo de empezar un directo antes.
- Arreglo: con 5 sets o más, la flecha > de la tienda quedaba tapada por el panel. Las pestañas se estrechan un poco cuando hay flechas.
- Arreglo: al empezar una partida nueva con una caja de sobres a medias, la caja se quedaba en la mesa. Ahora se va con lo demás.
- **Emojis nuevos**, todos propios: rana, cara de flipar, llorando de risa,
  payaso, diamante, cohete, gráfica que sube y los textos L, OMG, POG y 100.

## v0.8.0 - 2026-10-21 - Pantalla de móvil, sets nuevos y dorso

Fase 3 terminada: empieza la fase 4.

- **Pantallas alargadas** (móviles 20:9 como el Redmi Note 13): el juego ya no
  se queda en un 16:9 con bandas. Se ve más mesa a los lados, la barra de
  arriba va de borde a borde (botones a la izquierda, dinero a la derecha) y
  se respeta la zona de la cámara.
- **Texto más grande en el móvil** (x4/3), automático en Android. Lo que no
  cabe en su botón se queda a su tamaño. El juego se dibuja ahora al triple
  de resolución para que la letra grande salga nítida (en PC se ve igual).
- **4 sets nuevos**, uno cada 18 días como siempre, cada uno con su elemento
  y su sobre:
  - S5 (6 €, 60 cartas, 8 por sobre): veneno.
  - S6 (3 €, 70 cartas, 7 por sobre): viento.
  - S7 (15 €, 50 cartas, 8 por sobre): dragón. El caro y el más duro.
  - S8 (9 €, 80 cartas, 10 por sobre): luz.
  Equilibrados como los de antes: un sobre trae de media un 85-90% de lo que
  cuesta sin mejoras.
- **Dorso nuevo, "constelación rombo"**, igual para todas las cartas.
- Con muchos sets: la tienda los enseña de 4 en 4 con flechas, las pestañas
  del armario se desplazan con flechas, SELLADO va por páginas y la caja de
  la mesa enseña primero los sobres que tienes (caben 4).
- Las partidas de antes siguen igual: los sets nuevos salen cuando les toca
  y las fechas de los viejos no cambian.

## v0.7.4 - 2026-10-20 - Vendedores, logros y torneos

- **Vendedores de segunda mano** en Móvil > MERCADO. Cada set tiene ofertas
  de sobres y cajas (1ª ed y reimpresión), y la ficha de cada carta, las de
  quien la vende. Cada vendedor tiene nombre, estrellas, ventas, unidades y
  precio, y eliges a quién comprar. Las ofertas cambian cada día.
- **Precios en campana**: mientras la tienda vende el set, alrededor de su
  precio oficial (la tienda no cambia y siempre está); cuando ya no, del
  precio de mercado. Lo normal, cerca; de vez en cuando un chollo (como
  mucho dos unidades) o alguien carísimo. Las cartas suelen salir algo por
  encima de lo que valen; los de más estrellas piden un poco más.
- Ya no hay botón de comprar sobres de reventa a precio fijo: son los
  vendedores.
- **Logros** (app LOGROS): 17, de abrir sobres, sacar cartas buenas,
  completar un set, el directo y el dinero. Avisan al conseguirlos; no dan
  dinero. En partidas de antes se marcan solos sin avisar.
- **Torneo nacional**: de vez en cuando se anuncia con unos días de
  antelación diciendo de qué set se espera mucho. Ese día gana un mazo con
  tres cartas de ese set y se disparan unos días. (DEV: TORNEO NACIONAL lo
  anuncia y la segunda vez lo resuelve.)
- **Emojis en el chat**: suben por el chat con las raras o mejores, las
  chase, los god packs, las cajas y las propinas (calaveras si el sobre es
  malo y hay gente).

## v0.7.3 - 2026-10-20 - Peticiones, encargos y suerte

Arreglos tras probarla:

- **Caja nueva (booster box)**: dibujo de pixel en vista 3/4 con tapa,
  frente y lateral, rombo del set, banda BOOSTER BOX, borde de la tapa y
  reflejos del plástico. Abierta se ven los 18 sobres de pie en dos filas.
  En la caja lateral sale una versión pequeña.
- **Lo que llevas en la mano gira limpio**: sobres, cajas, fundas y cartas
  se pintan encima a la resolución de la pantalla, sin escalones al girar.
  La caja al abrirse y la tapa volando, igual.
- **Péndulo también en las cartas de la mesa**: cuelgan del punto por donde
  las coges y el centro se queda atrás al moverlas; al soltarlas se
  asientan poco a poco. La caja pesa más y se mece menos.

- **Fundas y top loaders por rareza.** En el armario (abajo a la izquierda)
  eliges desde qué rareza se ponen solas la funda (F) y el top loader (T)
  a las cartas nuevas: NO, RARA+, HOLO+, FULL+ o SECR. Ahora se protegen
  todas las copias de esa rareza, no solo la primera (por eso parecía que
  unas sí y otras no). Por defecto: funda desde holo y top desde full art.
- **Top loaders**: se compran en la tienda (10 por 1,50 €), van encima de
  la funda y se ven en la carta. Se ponen a mano desde la bandeja (TOP) o
  en la mesa (PONER/QUITAR TOP). Al vender o quitar la funda vuelven.
- **Vender en lote por protección**: solo sin funda, solo con funda, solo
  con top loader o todas.
- **God packs**: todas las cartas son holo o mejor (sin raras). La chase
  puede salir con su probabilidad normal.
- **Set 2 con mejor pull rate**: holo o mejor en el 25% de los sobres
  (antes ~19%); sus cartas valen algo menos para que el sobre siga dando
  de media un 85%. Los 4 sets quedan con un 85% de media.
- **Más días entre sets**: sale uno cada 18 días (antes 16).
- **Directos más rentables**: más gente da propina y las propinas son algo
  más grandes (con 5 espectadores, hasta 1,50 €).
- Sin espectadores ya no escribe nadie en el chat.
- **Tienda separada en SOBRES y CAJAS**: cada set tiene su caja aparte,
  con su dibujo y su precio. Las cajas se venden en el móvil (MERCADO >
  el set), con la comisión, no en la tienda.
- **Colección sellada** (armario > SELLADO): tus sobres y cajas cerrados
  de cada set, de 1ª edición y de reimpresión. Lo APARTADO no sale en la
  mesa ni lo abre el ESPACIO, para no abrirlo sin querer.
- En la caja lateral de la mesa caben cajas de los 4 sets (antes solo se
  veían 2). La caja abierta va arriba a la derecha y el resumen del sobre
  baja un poco para no taparla.

- **Cajas selladas** de verdad. Se compran cerradas en la tienda (un 10%
  más baratas que sus 18 sobres, 2 al día por set) y se quedan cerradas:
  en la tienda puedes venderlas al momento por lo que valen sus sobres
  cerrados (un 85%; mientras la tienda las vende, nunca más del 90% de lo
  que cuesta nueva), así que una caja de 1ª edición guardada sube con el
  tiempo.
  - **Abrir una caja** es en la mesa: salen en la caja de cartón de la
    izquierda; la arrastras al tapete, cae rebotando, tiembla con su aura,
    salta la tapa dando vueltas con destello, confeti y rayos, asoman los
    sobres y la caja abierta se va a la esquina de abajo a la derecha.
    En directo el chat lo celebra ("BOX BREAK!").
  - De la caja abierta se arrastran los sobres al tapete (o con ESPACIO,
    que saca primero de la caja abierta y luego de tus sobres guardados).
    Si abres otra caja, los sobres que quedaban en la anterior pasan a tus
    sobres guardados.
  - La caja se ve desde arriba y un poco inclinada: tapa, frente con
    "BOOSTER BOX", laterales y los sobres de pie dentro.
- **Peticiones del chat.** En directo, alguien del chat te pide que abras
  un sobre concreto ("¡ABRE UN S2!") y te paga si lo haces en 2 minutos.
  La petición sale fija arriba del chat con lo que paga y el tiempo que
  queda (parpadea al final). Si la cumples, cobras, el chat lo celebra y
  ganas un par de seguidores; si no, se va con un "L". Salen más cuanta
  más gente te ve (hacen falta 2 espectadores) y a veces piden sobres que
  no tienes: la tienda no corta el directo.
- **Encargos.** App nueva en el móvil, ENCARGOS: gente que te paga por
  abrir sobres concretos en unos días ("abre 3 sobres S2", a veces de 1ª
  edición, que pagan más). Te quedas las cartas: te pagan por abrirlos.
  Aceptas o rechazas; puedes tener 3 en marcha. Cada día puede llegar uno
  nuevo (más con más seguidores) y avisa al cumplirlo o si se acaba el
  plazo. Se cambian en `datos/encargos.lua`.
- **Mejoras de suerte** en una app nueva del móvil, SUERTE, cada una con
  5 niveles y cada nivel más caro:
  - Segunda oportunidad: el hueco de rara o mejor se tira dos veces y te
    quedas la mejor (del 8% al 40% de los sobres).
  - Carta extra: el sobre trae una carta más (del 6% al 30%).
  - Imán de god packs: multiplica la probabilidad (de x1,5 a x3,5).
  Con todo al máximo un sobre trae de media un 93-98% de lo que cuesta:
  ayudan, pero no regalan dinero. Se cambian en `datos/mejoras.lua`.
- **Ganar dinero cuesta más.**
  - Las cartas valen un 15% menos: un sobre trae de media un 72-77% de lo
    que cuesta sin mejoras (el resto sale del móvil, los directos, los
    encargos y la suerte).
  - Los premios por completar ya no dan dinero, solo sobres: 2, 3 y 4 al
    25%, 50% y 75% y 8 al completarlo. Fuera el premio por tenerlo entero
    en 1ª edición (al empezar siempre abres de 1ª).
  - En el móvil las ofertas muy altas salen mucho menos: casi todas rondan
    el valor de la carta y las del +30-40% son raras (`curva` en
    `datos/mercado.lua`).
  - Propinas mucho más pequeñas: casi siempre de 0,10 a 0,30 €; de 0,40 a
    1 € hacen falta 5 espectadores, de 1 a 3 € unos 25, y de 3 a 8 € unos
    80.
  - Los encargos pagan entre un 15% y un 35% de lo que cuestan los sobres
    que piden, y las peticiones del chat entre un 15% y un 40% del sobre.
- **Set 1 con 80 cartas** (antes 40): 40 cartas nuevas de todas las
  rarezas (16 comunes, 10 infrecuentes, 7 raras, 4 holo, 2 full art y una
  secreta más). Completarlo cuesta bastante más. Las cartas se renumeran
  por rareza; en las partidas de antes no se pierde nada.
- **Arreglado**: en un directo con casi nadie mirando podía caer una
  propina de casi 100 €.
- DEV: encargo nuevo y petición del chat al momento.
- **Arreglado**: el álbum del armario daba error al quitar el premio de 1ª
  edición. El guion de pruebas ahora recorre todas las vistas del armario
  y todas las apps del móvil.

## v0.7.2 - 2026-10-20 - La mesa y los directos

- **Los sobres se abren en la mesa.** Nueva pestaña MESA (TIENDA · MESA ·
  ARMARIO · MÓVIL). A la izquierda hay una caja de cartón con tus sobres
  guardados y las fundas. Coges un sobre, lo arrastras al tapete (se
  balancea colgando del dedo, con su peso) y cae rebotando. Lo mantienes
  pulsado para rasgarlo y se abre como siempre. Si lo sueltas fuera del
  tapete, vuelve a la caja. La tienda ya es solo para comprar.
- **Las cartas se quedan sueltas en la mesa.** Al acabar el sobre se ve el
  resumen un momento y las cartas pasan a ser cosas de la mesa: se
  arrastran, se tocan para enfundar, vender o guardar, y llevan su cartel
  de NUEVA si lo eran. Al poner otro sobre en la mesa, todo lo que hay
  encima vuelve solo al armario. En el PC, ESPACIO hace lo mismo y abre el
  siguiente. Ya no hay botones de "siguiente sobre" en pantalla.
- **Fundas a mano.** Cuando el sobre ya está abierto, sacas una funda de la
  caja y la sueltas encima de una carta (brilla al enfundarse). Mientras se abre un sobre no se
  pueden coger ni fundas ni sobres.
- **Las copias que sacas a la mesa** (máximo 10) se ven ahora en el tapete,
  igual que las del sobre: todas del mismo tamaño y todas se pueden
  arrastrar. Se enfundan, se venden o se devuelven al armario (con sus
  botones o soltándolas en la caja). Se quita la vista MESA del armario.
- **Cajas de sobres** en la tienda: 18 sobres un 10% más baratos que
  sueltos (S1: 32,40 €; S4: 194,40 €). Llegan 2 cajas al día de cada set
  mientras se vende en la tienda y no gastan los sobres sueltos. Se cambia
  en `datos/sobres.lua`.
- **Directos.** A la derecha de la mesa está el móvil en un trípode. Le
  pones nombre al canal, eliges el idioma del chat (español o inglés) y el
  tipo de directo (de momento solo APERTURA; evaluación y colección salen
  como "próximamente"), y pulsas EMPEZAR DIRECTO. Lo paras cuando
  quieras y sale un resumen con la duración, los sobres abiertos, el pico de
  espectadores, los seguidores nuevos y las propinas.
  - Al principio casi nadie te ve: 0 o 1 espectadores y como mucho un
    mensaje al acabar el sobre. Con más seguidores hay más gente y el chat
    reacciona a cada carta ("???" en el suspense, "F" y "next" con las
    comunes...). Con una chase o una secreta explota y caen propinas.
  - El chat pregunta lo típico (qué set es, cuánto vale, si sorteas algo),
    se impacienta si no abres ("abre ya", "se ha dormido") y habla con
    slang ("6-7", "aura +1000", "W pull", "no cap", "cooked"...). Solo
    texto, sin emojis por ahora. Con el chat en español sale algún mensaje
    en inglés y al revés. Hay unas 800 frases (`datos/chat.lua`): no se
    repite ninguna de las últimas 60 y a veces cambian un poco ("xd",
    "!!", letras alargadas). Muchos más nombres en el chat.
  - Las propinas llegan a tu dinero con su mensaje en amarillo. Los
    seguidores se guardan en la partida: son el progreso del canal. Cuantos
    más tienes, más cuesta conseguir nuevos.
  - En la tienda y el armario el directo sigue (arriba sale "EN DIRECTO N"),
    pero la gente se va yendo si tardas. Ir al MÓVIL o pasar el día lo
    corta: el móvil es el que graba.
  - Los números están en `datos/directo.lua` y las frases en `datos/chat.lua`.
- **Economía nueva.** La venta rápida paga el 100% del valor de mercado
  (antes, el 50%). Las ofertas del móvil son del 100% al 140% del valor,
  menos la comisión del 8%. Los valores de las cartas suben para que un
  sobre de 1ª edición a mitad de tirada dé de media un 90% de lo que
  cuesta (el resto sale del móvil, los directos y la suerte). Los
  seguidores llegan un 20% más despacio que en la primera prueba. El hype de salida es más suave (+35% las normales, +70% las chase)
  y la 1ª edición baja menos durante la tirada (un 10% como mucho).
  Con los bots, abrir y vender gana claramente más que esperar, y abrir en
  directo más aún, sin dinero infinito.
- **Android solo en horizontal.** El juego ya no gira a vertical al girar
  el móvil: siempre horizontal (en el PC la ventana se puede seguir
  cambiando de tamaño).
- Herramientas: el guion de pruebas empieza una partida nueva y prueba la
  mesa y el directo (el de convertir partidas v5 sigue como
  `guion_conversion.lua`). Hay un bot que abre en directo y `SOLO=nombre`
  para pasar solo una estrategia.

## v0.7.1 - 2026-10-20 - Premios y un mercado que se puede jugar

(La APK salió numerada como v0.8.0 por error; es una versión dentro de la 0.7.)

- **Premios por completar.** Cada set da sobres al llegar al 25%, 50% y
  75% de sus cartas, y al completarlo sobres y dinero. Completarlo entero
  en 1ª edición da otro premio gordo. Salen con un aviso y confeti, y se
  ven en el álbum (en amarillo los conseguidos). Se cambian en
  `datos/premios.lua`. En las partidas de antes, lo que ya tenías
  completado cuenta como cobrado.
- **El día de salida compensa.** Las cartas de un set recién salido valen
  bastante más los primeros días (todo el mundo las quiere) y se va
  pasando en una semana. Abrir el día de salida y vender las repes suele
  salir rentable; abrir a mitad de tirada, no. Los sobres cerrados casi no
  suben al salir, para que no se pueda comprar y revender sin abrir.
- **El móvil paga mejor.** Los compradores ofrecen entre un 85% y un 135%
  del valor (antes 75%-120%): vender por el móvil en vez de a la tienda se
  nota.
- **Se empieza con 3 sobres** del Set 1 de 1ª edición para abrir nada más
  empezar.
- **Picos más largos.** Las burbujas suben durante 1-2 semanas y se
  desinflan en 4 días; los golpes de las noticias tardan unas dos semanas
  en irse (antes 4-5 días). En la gráfica de 600 días ya no parecen agujas
  de un día.
- **Arreglado**: al empezar una partida nueva se quedaba abierta la bandeja
  de una carta de la partida anterior.

## v0.7.0 - 2026-10-20 - Mercado con memoria

- **Rachas que duran.** Cada carta y cada set van una temporada subiendo,
  bajando o quietos (de una a varias semanas). Lo que sube no vuelve solo a
  la media: el precio se queda donde lo dejó la racha y solo regresa muy
  despacio.
- **Los picos dejan huella.** Una noticia (vídeo viral, torneo, copias
  falsas...) da un golpe al precio que se va deshaciendo, pero un 30% se
  queda para siempre.
- **Sets de moda.** Un set entero puede ponerse de moda o perder interés
  durante semanas, y sale en las noticias. Si sus chase suben mucho, tiran
  del resto del set.
- **1ª edición con precio propio.** Cada carta tiene ya dos precios con su
  historial: el de 1ª edición (desde que sale el set) y el normal (desde la
  primera reimpresión). La gráfica de la ficha enseña las dos líneas.
- **Vintage sin techo.** La 1ª edición agotada sube cada vez más despacio
  pero sin pararse nunca: unas x2 a los 100 días, x3,7 a los 300, x5 a los
  600 (las chase y los sobres cerrados, más). Antes se quedaba plana a los
  dos meses.
- **Tirada de 1ª edición.** Cada set imprime al menos 2.000 sobres de 1ª
  edición. Lo que compras tú nunca pasa de entre un 5% y un 15% de la
  tirada (se sortea por set): si compras más, se imprimen más, y cuanto más
  grande la tirada, más baratas sus 1ª ediciones. No se puede acaparar un
  set. Se ve en la tienda y en el móvil.
- **Crashes.** A veces aparece un almacén lleno de sobres de 1ª edición de
  un set agotado: su tirada crece para siempre y su 1ª edición se hunde.
  También pueden aparecer cajas de reimpresión que hunden las normales.
- **Ganar dinero cuesta más.** Los valores de las cartas se han bajado para
  que abrir un sobre dé de media un 70% de lo que cuesta, como en los TCG de
  verdad. Se gana guardando sobres y cartas de 1ª edición, acertando rachas
  y con la suerte de sacar una chase. La secreta del Set 1 vale entre 12 y
  16 veces el sobre al salir.
- **Arreglado**: con pocas copias, la bandeja las ponía a la izquierda en
  vez de en el centro, y la carta con el ratón encima se veía doble.
- **Arreglado**: cuando ya había 40 noticias guardadas dejaban de llegar
  avisos de noticias nuevas al móvil.
- **Arreglado**: empezar una partida nueva con la ficha de una carta abierta
  en el móvil podía cerrar el juego.
- Herramientas de desarrollador: pasar 100 y 300 días, poner un set de
  moda, hacer que pierda interés y forzar un crash.
- Las partidas de la v0.6 se convierten al cargar: los precios de hoy se
  respetan.

## v0.6.0 - 2026-10-20 - Copias una a una

- **Cada copia va por separado.** El juego ya no guarda "tienes 25 de esta
  carta, 10 de 1ª edición": guarda cada copia con lo suyo (1ª edición o
  normal, con funda o sin ella, en el móvil, en la mesa). Las partidas de
  la v0.5 se convierten solas al cargarlas, sin perder nada.
- **Bandeja de copias.** Al pulsar un montón se abren abajo todas sus
  copias en fila, primero las de 1ª edición (con una rayita amarilla
  debajo). Click en una para elegirla o mantén y arrastra por encima para
  elegir varias de golpe. Filtros rápidos: todas, 1ª edición, normales,
  sin funda, ninguna. Con las elegidas: vender, publicar en el móvil,
  enfundar, quitar funda o sacarlas a la mesa. Al pasar por encima de una
  copia se ve en grande a la izquierda.
- **Venta en lote con opciones.** Un solo botón, "Vender en lote", abre un
  panel donde eliges: solo repes (deja la mejor copia de cada carta) o
  todo, si entran las de 1ª edición, si entran las enfundadas y si es de
  todos los sets o solo del que estás viendo. Dice cuántas cartas, por
  cuánto y cuántas se irían del álbum. Por defecto no vende ni 1ª edición
  ni enfundadas. Nunca vende las del móvil ni las de la mesa.
- **La mesa ya no es un desorden.** Solo están las copias que sacas desde
  la bandeja (10 como mucho). Al pulsar una se puede enfundar, vender o
  devolver al armario.
- **Fuera el almacén.** Sin estanterías ni cajas: no hay límite de sobres
  ni de cartas.
- **Gráfica de la ficha arreglada.** La línea de 1ª edición empezaba el
  día de la reimpresión, como si hubiera salido después. Ahora la 1ª
  edición va desde que salió el set y la normal desde la primera
  reimpresión.
- **Scroll arrastrando en el móvil.** En Android no hay rueda y las apps no
  se podían mover. Ahora se arrastra la lista con el dedo (o el ratón); un
  toque sin arrastrar sigue abriendo lo que pulsas.
- El armario pasa páginas si un set no cabe (en el Set 2 no se veían las
  últimas 15 cartas).
- Más rápido: el valor de la colección, las ventas en lote y la lista de
  la cartera ya no se recalculan cada frame, solo cuando cambia algo.
- Se ha limpiado código que ya no se usaba y cargas de módulos dentro de
  funciones que se repetían.

## v0.5.3 - 2026-10-19 - Precio y carta nueva al abrir

- **Precio al revelar**: al girar una carta sale lo que vale al lado,
  contando desde cero. Cuanto más vale, más se nota:
  - menos de 0,50 €: un número pequeño y gris;
  - hasta 5 €: en amarillo, con su moneda;
  - hasta 30 €: grande, contando con tic-tac y un chorro de monedas;
  - más de 30 €: enorme, parpadeando y temblando, con lluvia de monedas
    mientras cuenta, destello y sacudida al terminar.
  La carta no pasa hasta que se ha visto su precio.
- **Carta nueva**: cartel de ¡NUEVA! que entra con rebote encima de la
  carta, confeti, doble sonido, chispas y "+1 A TU COLECCIÓN (13/40)".
  En el resumen, las nuevas tienen un marco amarillo que late.
- El resumen del sobre enseña el precio de cada carta.
- Partículas nuevas: monedas que giran, saltan y rebotan, y confeti.
- **Montones en el armario**: al pasar el ratón por un montón, las copias
  de detrás se abren en abanico (con su sello si son de 1ª edición).
- Las cartas se inclinan menos al pasar el ratón; antes se giraban de más.
- **Arreglado**: en algunos casos guardar la partida podía fallar al
  escribir listas con huecos.

## v0.5.2 - 2026-10-19 - Vender repes

- **Arreglado**: vender repes dejaba sin vender las copias repetidas de las
  raras o mejores, porque el auto-enfundado les ponía funda a todas y las
  enfundadas nunca se vendían en lote. Parecía que el botón no hacía nada.
- El auto-enfundado ya solo enfunda la primera copia de cada carta; las
  repes no gastan funda.
- Vender repes deja una copia en el armario, además de las que tengas
  publicadas en el móvil, y vende el resto aunque esté enfundado. Las
  fundas de lo que vendas vuelven a la caja. "Vender todo" sigue sin tocar
  las enfundadas.
- El botón de repes dice exactamente lo que vas a cobrar: antes no contaba
  que vender muchas copias de una carta baja su precio.
- Al pasar el ratón por el botón de repes se explica qué vende y cuántas se
  quedan por estar en el móvil.

## v0.5.1 - 2026-10-19 - Arreglo de god packs

- **Arreglado**: en un god pack podía salir dos veces la misma carta cuando
  ya habían salido todas las de una rareza (por ejemplo, dos veces la única
  secreta del set). Ahora se vuelve a tirar la rareza.

## v0.5.0 - 2026-10-19 - Ciclo de sets, mercado nuevo y móvil nuevo

- **Sets que salen, se agotan y se reimprimen.** Cada 16 días más o menos
  sale un set nuevo, que se pisa unos 8 días con el anterior. Mientras se
  imprime, sus sobres están en la tienda a su precio. Cuando se agota, solo
  se consiguen de reventa, y tarde o temprano vuelve como reimpresión. Las
  reimpresiones van en rueda, así que la tienda nunca se queda vacía. Las
  fechas se sortean al empezar cada partida (`datos/calendario.lua`).
- **Set 3** (60 cartas, elemento nuevo: tierra, sobre de 8 cartas a 5,00 €)
  y **Set 4** (50 cartas, elemento nuevo: astral, sobre de 8 cartas a
  12,00 €). Los sets que aún no han salido no se ven en la tienda ni en el
  armario hasta que se anuncian.
- **Primera edición.** Las cartas de los sobres de la primera tirada llevan
  un sello dorado. Cuando llega la reimpresión, las normales bajan y las de
  1ª edición siguen subiendo. Los sobres cerrados también son de 1ª edición
  o de reimpresión, y se abren antes los de reimpresión.
- **Precios con ancla.** Cada carta persigue cada día un precio objetivo que
  sale de su valor, la fase de su set, las noticias y las burbujas. Se mueve,
  pero siempre por algo. Fuera las tendencias por elemento.
- **Chase.** Cada set tiene dos cartas que todo el mundo busca. Se mueven
  más y pueden tener **burbujas**: suben muy rápido, se venden muchísimo y
  acaban pinchando.
- **Noticias nuevas**: anuncio de set, lanzamiento, últimos días, agotado,
  rumor de reimpresión (no siempre se cumple), reimpresión, aniversario,
  escasez. La primera vez que sale cada tipo explica qué significa.
- **Stock diario.** La tienda recibe cada día un número de sobres de cada set
  (menos en el lanzamiento). El precio en tienda ya no sube por comprar
  muchos.
- **Almacén.** Los sobres cerrados ocupan sitio en estanterías (20 cada una)
  y las cartas en cajas (250 cada una). Si no caben, no puedes comprar más
  sobres. Se compran más en la tienda.
- **Comisión.** Las ventas por el móvil (cartas y sobres cerrados) pagan un
  8% a la app. Comprar sobres de reventa cuesta un 6% más que su precio.
- **Móvil nuevo**: pantalla de inicio con iconos, avisos y fondo de pantalla,
  apps que se abren desde su icono y scroll con la rueda. Apps:
  - Cartera: valor de tu colección con su gráfica, tus cartas más caras, las
    que más suben y bajan y las que sigues.
  - Mercado: cada set con su fase y sus sobres cerrados para comprar o vender
    de reventa, y todas sus cartas por precio.
  - Ficha de cada carta: gráfica de precio (7 días, 30 días o todo) con la
    línea de 1ª edición, barras de ventas por día, marcas de noticias y el
    valor de cada día al pasar el ratón. Se puede seguir y publicar desde
    ahí. La carta se ve en grande al lado.
  - Ventas, Noticias y Calendario (lo que se sabe de cada set en los
    próximos días).
- **Cartas más vivas.** Se inclinan en 3D con perspectiva al pasar el ratón
  y se balancean un poco en reposo. Cada rareza tiene su acabado: reflejo
  (rara), foil a rayas en el dibujo (holo), purpurina (full art) y oro con
  estrellas (secreta). En las holo o mejores el bicho respira y parpadea.
- **Revelado**: destello que cruza la carta al girarla, nombre de la rareza
  que cae de golpe, chispas en las full art y secretas, y el fondo se
  oscurece con las mejores.
- Botón FICHA en el armario y selector de edición cuando tienes copias
  normales y de 1ª edición.
- D pasa el día desde cualquier pantalla.
- Herramientas de desarrollador: pasar 16 y 30 días, burbuja en una chase,
  más almacén.
- La partida se guarda como mucho una vez por segundo y siempre al salir.
- **Partidas anteriores**: ya no se cargan, hay que empezar una nueva.

## v0.4.0 - 2026-10-19 - Set 2 y escritorio

- **Set 2**: 70 cartas nuevas con dos elementos nuevos, hielo y metal.
  Tiene su propio sobre (azul) a 8,00 € con 10 cartas: 4 comunes,
  3 infrecuentes, 2 comodines y 1 rara o mejor.
- El set 2 es más difícil: solo un 19% de los sobres trae holo o mejor
  (en el set 1, un 32%), el god pack es 1 de cada 500 y la piedad llega a
  los 20 sobres. A cambio sus cartas valen mucho más: una holo ronda los
  15 €, una full art los 60 € y una secreta los 300 €. De media un sobre
  trae 9,83 € en cartas, pero la mitad de las veces no llega a 3,58 €.
- Cada set tiene sus propios valores en `datos/sets.lua` y cada sobre sube
  de precio por separado si compras muchos.
- **Tienda** con selector de sobre. **Armario** con pestañas de set en la
  barra de arriba: copias, rareza, álbum y mesa enseñan solo las cartas de
  ese set. El panel de sobres tiene una fila y un botón de abrir por tipo.
  La barra enseña el progreso de cada set.
- **Cartas nuevas**: el recuadro del dibujo es más plano y ocupa menos, el
  bicho es más pequeño y el fondo es ahora un paisaje: cielo con degradado
  de pixel y suelo con la trama de cada elemento. Arriba sale el código del
  set (S1, S2) y abajo el número de la carta en su set (#12/70).
- **Escritorio**: el fondo es ahora una mesa de madera que ocupa toda la
  pantalla. Las cartas buenas la tiñen de su color un momento. Si se pone
  una imagen en `sprites/escritorio.png`, se usa esa en su lugar.
- **El móvil se saca y se guarda**: sube desde abajo con un rebote al
  entrar y baja al irte a otra pantalla.
- El resumen de un sobre de 10 cartas se encoge para que quepan, y abrir
  muchos sobres de golpe pasa a cartas pequeñas cuando hay más de 48
  distintas.
- **Arreglado**: un mismo comprador podía mandar varias ofertas al mismo
  anuncio, y volver al día siguiente con otra más alta aunque le hubieras
  pedido más o lo hubieras rechazado. Ahora cada comprador hace una sola
  oferta por anuncio, los que rechazas o se van no vuelven, hay 3 ofertas
  como mucho a la vez y hay 36 compradores en vez de 16. Si una oferta
  caduca sin respuesta, ese comprador puede volver otro día.
- **Vender sobres cerrados** desde la app Mercado del móvil, de uno en uno o
  todos. Lo que te pagan no tiene nada que ver con lo que costaron: cada
  sobre tiene su precio de reventa, que se mueve cada día.
- **Fundas de pago**: empiezas con 20, cada carta enfundada gasta una y al
  quitarla la recuperas. En la tienda se compran 20 por 1,00 €. Sin fundas
  no se enfunda, ni a mano ni en automático.
- Las herramientas de desarrollador dan sobres de los dos tipos.
- Las partidas de la v0.3 se cargan sin perder nada.

## v0.3.1 - 2026-10-19 - Pantalla completa

- Pantalla completa con F11, Alt+Enter o el botón del menú. El juego se
  acuerda de cómo lo dejaste la próxima vez que lo abras.
- La imagen llena siempre la pantalla, también en monitores que no son
  1080p y con el escalado de Windows al 125% o 150%. Se amplía con pixel
  duro y se ajusta suavizado al tamaño exacto, así que el pixel sigue
  nítido. Si la pantalla o la ventana no son 16:9 (16:10, ultrapanorámica,
  ventana maximizada), el fondo de puntos y la barra de arriba se extienden
  por toda la pantalla, así que no queda ningún borde.
- El panel DEV enseña los datos de la pantalla (tamaño de la ventana,
  pixeles reales, escritorio, DPI y escala) por si algo se ve raro.

## v0.3.0 - 2026-10-19 - Mercado, móvil y fundas

- **Euros**: todo el dinero pasa a euros con céntimos. El sobre cuesta 2,00 €
  y una partida nueva empieza con 20,00 €. De media un sobre trae 2,96 € en
  cartas, pero la mitad de las veces no llega a 1,12 €: los pelotazos son
  los que compensan.
- **Mercado vivo**, que avanza por días:
  - Cada carta tiene su valor según su rareza, y unas valen algo más que
    otras de la misma rareza.
  - Vender muchas copias de una carta hunde su precio; se recupera cada día.
  - Cada elemento tiene su tendencia, que sube y baja día a día.
  - Noticias: vídeos virales, torneos, copias falsas, rumores de
    reimpresión, escasez de sobres... cambian precios durante unos días.
  - Comprar muchos sobres seguidos los encarece; cada día bajan.
  - Todos los números están en `datos/mercado.lua`.
- **Móvil** (nueva pestaña) con tres apps: Mercado (precio del sobre,
  tendencia de cada elemento con gráfica, cartas que más suben y bajan),
  Ventas y Noticias. Botón PASAR DÍA (o tecla D).
- **Vender por el móvil**: publicas cartas desde el armario (6 anuncios como
  mucho) y cada día llegan ofertas de compradores. Puedes aceptar, rechazar
  o pedir un 15% más; si pides más, el comprador puede irse. Al aceptar, la
  carta se empaqueta sola (funda, toploader y sobre) y se envía.
- **Venta rápida** en el armario: al momento, pero a la mitad del valor.
- **Vender todo**, y ahora también la última copia de una carta. Las dos
  cosas piden confirmación con un aviso grande en rojo.
- **Fundas**: botón para enfundar y quitar la funda, arrastrar la carta a la
  caja de fundas y opción para enfundar solas las raras o mejores al
  abrirlas. Las cartas enfundadas se ven con su plástico y nunca se venden
  en lote.
- **Arrastrar cartas**: reordenar el armario en la vista de copias, soltar
  cartas en la caja de fundas y una vista nueva, MESA, donde se dejan donde
  quieras.
- **Menú principal**: continuar, partida nueva (con aviso si ya hay una) y
  salir. ESC vuelve al menú guardando.
- **Herramientas de desarrollador** (F1 o botón DEV): dar dinero y sobres,
  abrir 5 o 20 sobres de golpe con un resumen agrupado, velocidad de
  animación x1/x2/x4/x8, saltar la animación de apertura, forzar god pack o
  secreta en el siguiente sobre, pasar días, generar ofertas y noticias,
  reiniciar el mercado y dar una copia de cada carta.
- Las partidas de la v0.2 se cargan con sus cartas y sobres; el dinero pasa
  a los 20,00 € de inicio. La partida se guarda ahora en `partida.lua`.

## v0.2.1 - 2026-10-19 - Pantalla de firma

- Al arrancar sale la firma del autor: el logo aparece pixel a pixel y el
  nombre se escribe letra a letra. Se salta con click o cualquier tecla.
  Nombre y logo se cambian en `datos/firma.lua`; el logo va en
  `sprites/logo.png` y, si no está, sale solo el nombre.
- Logo en pixel art sacado del sello `croquetina_logotipo.svg`: solo el
  cubo-planeta con su anillo y la luna, con los colores del original.
- La fuente de pixel tiene ahora una Ñ que se distingue de la N.

## v0.2.0 - 2026-10-19 - Tienda, armario y cartas nuevas

- **Sobres por huecos**, como los de Pokémon: 7 cartas (3 comunes fijas,
  2 infrecuentes que pueden subir a rara, 1 comodín de cualquier rareza y 1
  rara o mejor). Todo se configura en `datos/sobres.lua`. Dentro de un sobre
  ya no se repite carta.
- **Dinero y tienda**: se empieza con $1.000 y un sobre. Los sobres cuestan
  $120 y se compran de uno en uno o de cinco en cinco. La tienda enseña las
  probabilidades de cada hueco, el god pack y la piedad. Si te quedas sin
  dinero, sin sobres y sin repes, hay un sobre de rescate gratis.
- **Armario** con los sobres guardados y tres formas de ver las cartas:
  - Copias: un montón por carta, las repetidas apiladas con su contador.
  - Rareza: un montón por rareza; al pulsarlo se abren sus cartas debajo.
  - Álbum: carpeta de dos páginas de 3x3. Las que faltan salen como hueco
    oscuro con la silueta del bicho.
- **Vender repes**: carta a carta o todas de golpe. La última copia de cada
  carta nunca se vende.
- **Hover estilo Balatro**: las cartas se inclinan hacia el ratón, se levantan
  y les pasa un reflejo; tooltip con rareza, copias y precio.
- **Cartas nuevas** al estilo de Bitlatro: paleta Sweetie 16, contorno negro,
  esquinas de pixel, fondo con trama según el elemento y un bicho de pixel
  generado para cada carta (cuernos, patas, ojos y panza distintos). Nombres
  provisionales para las 40.
- Fuente de pixel propia de 3x5.
- Dorso y sobre redibujados en pixel art.
- Sonidos de interfaz: pasar por encima, click y monedas.
- La partida de la v0.1 se carga sin perder nada.

## v0.1.0 - 2026-10-19 - Prototipo de apertura

- Mantener click o espacio para cargar el sobre y rasgarlo. Si trae holo o
  mejor, brilla del color de la rareza antes de abrirse.
- Revelado de peor a mejor: las normales pasan solas, las raras tiemblan con
  latidos antes de girarse.
- 6 rarezas (común, infrecuente, rara, holo, full art, secreta) con brillo
  arcoíris por shader en las tres últimas, rayos, cámara lenta y fondo teñido.
- God pack (1 de cada 200) y piedad (holo o mejor segura a los 12 sobres sin).
- Álbum de 40 cartas y guardado automático en `partida.txt`.
- Sonidos generados por código.
