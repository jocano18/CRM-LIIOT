# CRM LIIOT: funcionalidades (paso 1 de 3)

Versión 3 · 2 de diciembre de 2026. Basado en 9 informes de CRMs, una revisión independiente de 37 funcionalidades candidatas, una investigación del embudo de ventas según referentes del mercado y la revisión del repositorio `Liiot-Co/leads-scrapper`.

---

## 1. Resumen

El CRM de LIIOT es un CRM de **seguimiento**, no de registro. Cada mañana le dice a cada founder a quién contactar y por qué, sin que nadie tenga que cargar datos a mano.

Tres ideas lo definen:
- **Todo es por proyecto y todo se configura.** CUSTOM, BLEEPY y cualquier proyecto nuevo se crean desde el CRM. Cada uno tiene sus etapas, criterios, umbrales y formularios, y se pueden ajustar desde la pantalla o pidiéndoselo al asistente.
- **El embudo empieza antes del lead.** Recorre Contacto potencial → Lead → Prospecto → Oportunidad → Cliente. Los contactos potenciales llegan del buscador de leads (`leads-scrapper`), de personas que los founders conocen o de cargas manuales.
- **La actividad se registra sola.** Los correos de Gmail, las reuniones de Google Calendar y los chats de WhatsApp de cada founder entran solos al CRM. Así puede avisar cuándo un lead escribió y nadie le respondió, y cuándo un lead dejó de responder.

Lo que **no** debe ser: una suite de marketing con puntajes por clics, un constructor genérico de automatizaciones, una herramienta de envíos masivos, una conexión no oficial a WhatsApp ni un chat de IA con interfaz propia.

---

## 2. El embudo de LIIOT

### 2.1 Las cinco etapas

| Etapa | Qué es | Cómo entra | Cómo sale |
|---|---|---|---|
| **Contacto potencial** | Persona o empresa que creemos que puede estar interesada, pero que aún no ha mostrado interés. Es la prospección en frío. | La trae el buscador de leads, la carga un founder (alguien que conoció en un evento, un conocido, una lista) o llega por importación. | Pasa a **Lead** cuando responde con interés. Si no le interesa, queda como **No interesado**. Si pide que no lo contacten, queda en **No contactar**, y eso es definitivo. |
| **Lead** | Persona o empresa que mostró interés y dejó sus datos. Aún no se sabe si encaja. | Llena un formulario, escribe por WhatsApp o correo, llega referida o un contacto potencial responde con interés. Proveedores, aliados y clientes actuales no son leads. | Pasa a **Prospecto** cuando cumple los criterios de encaje del proyecto y queda segmentada. También puede terminar como **Nutrir** (no es el momento) o **Descartado** (no encaja, con motivo). |
| **Prospecto** | Lead evaluado que encaja con el perfil de cliente ideal (ICP) del proyecto, con diálogo en ambas direcciones. | Ficha de encaje completa y proyecto asignado. | Pasa a **Oportunidad** cuando se confirman problema, decisor, presupuesto y prioridad, y existe un proceso de compra activo. |
| **Oportunidad** | Prospecto con necesidad real, capacidad de decisión y proceso de compra activo. Tiene valor estimado y fecha probable de cierre. | Al convertir el prospecto, se crea un deal en el pipeline del proyecto con valor y fecha de cierre. | **Ganada** → Cliente. **Perdida** → con motivo, y vuelve a Nutrir si aplica. |
| **Cliente** | Ya compró o contrató. | Al ganar la primera oportunidad. | Pasa por onboarding, cliente activo y renovación. Desde aquí nacen las oportunidades de renovación, venta cruzada y ampliación. |

Dos reglas, tomadas de cómo lo resuelven HubSpot y Salesforce:
- **La etapa solo avanza sola, nunca retrocede automáticamente.** Una empresa que ya es Cliente de CUSTOM sigue siendo Cliente aunque se le esté vendiendo BLEEPY. Esa venta se maneja como una oportunidad de tipo "venta cruzada" en el pipeline de BLEEPY.
- **Convertir no borra nada.** Al pasar de una etapa a otra, la historia anterior queda en el mismo timeline.

Las cinco etapas son comunes a todos los proyectos para poder comparar sus embudos. Lo que cambia por proyecto (sección 4, bloque A) son los criterios para pasar de una a otra, las etapas del pipeline de oportunidades y los umbrales.

### 2.2 Qué dicen los referentes y qué toma LIIOT de cada uno

| Referente | Qué propone | Qué toma LIIOT |
|---|---|---|
| HubSpot | Etapas de ciclo de vida (Lead, MQL, SQL, Oportunidad, Cliente) y, dentro del lead, un estado (nuevo, intentando contactar, conectado, no calificado) ([KB](https://knowledge.hubspot.com/records/use-lifecycle-stages), [lead status](https://blog.hubspot.com/sales/automatically-tracking-reporting-sales-leads)). | La idea de etapa más estado. No se usan MQL y SQL: sin equipo de marketing no hay a quién pasar el lead, y varias consultoras recomiendan quedarse con Lead, Oportunidad y Cliente ([Blend](https://www.blendb2b.com/blog/hubspots-lifecycle-stages-explained)). |
| Salesforce / Microsoft Dynamics | El lead se califica y luego se "convierte": se crean la cuenta, el contacto y la oportunidad, con valor y fecha de cierre estimada. Si no califica, se descalifica dejando registro ([Trailhead](https://trailhead.salesforce.com/content/learn/modules/leads_opportunities_lightning_experience/create-and-convert-leads-lightning), [Microsoft Learn](https://learn.microsoft.com/en-us/training/modules/explore-lead-qualification-dynamics-365/3-describe-lead-opportunity-process)). | El botón "Convertir en oportunidad" y el descarte con motivo. |
| Forrester B2B Revenue Waterfall | Incluye clientes actuales: renovación, venta cruzada y ampliación como tipos de oportunidad. Mide el embudo con volumen, conversión, velocidad y valor ([Forrester](https://www.forrester.com/press-newsroom/forrester-debuts-next-generation-b2b-revenue-waterfall-to-help-firms-accelerate-revenue-growth), [visualización](https://www.forrester.com/report/visualizing-a-waterfall/RES176638)). | Los tipos de oportunidad y las cuatro métricas del reporte del embudo. |
| Winning by Design (Bowtie) | El embudo continúa después de la venta: onboarding, impacto y expansión ([Bowtie](https://winningbydesign.com/bowtie), [resumen](https://resources.rework.com/libraries/revenue-operations/bowtie-model)). | Las sub-etapas del cliente y las alertas de renovación y check-in. |
| BANT / CHAMP / MEDDIC | BANT y CHAMP sirven como filtro rápido en ventas simples; MEDDIC es para ventas empresariales complejas ([Spotio](https://spotio.com/blog/lead-qualification/), [Qwilr](https://qwilr.com/blog/bant-vs-meddic)). | Campos de calificación estilo CHAMP: primero el problema, luego decisor, presupuesto y prioridad. Cada proyecto puede ajustarlos. |
| SPIN Selling (Rackham) | Venta consultiva basada en preguntas de situación, problema, implicación y beneficio, a partir de un estudio de más de 35.000 llamadas de venta ([Salesforce](https://www.salesforce.com/blog/spin-selling/)). | Una plantilla de notas de descubrimiento. |
| Encaje frente a interés | El encaje con el cliente ideal ("quién es") se mide aparte del interés ("qué está haciendo") ([Pedowitz](https://www.pedowitzgroup.com/how-do-you-define-fit-vs.-engagement-scoring), [Clearbit](https://clearbit.com/blog/2d-lead-scoring)). | El buscador puntúa el encaje y las señales de dolor de los contactos potenciales. El interés lo marca la respuesta del contacto. |
| Criterios de salida por etapa | Una etapa avanza por una acción verificable del comprador, no por la impresión del vendedor ([Close](https://help.close.com/best-practices/build-a-sales-process/designing-your-sales-pipeline), [monday](https://monday.com/blog/crm-and-sales/sales-pipeline-stages/)). | Criterios de salida configurables en cada etapa del pipeline. |
| Velocidad de respuesta | Contactar un lead en la primera hora multiplica la probabilidad de calificarlo frente a esperar más ([HBR, 2011](https://scholarsarchive.byu.edu/facpub/9711), resumen en [Vendasta](https://vendasta.com/blog/lead-response-time)). | Umbral por defecto de primera respuesta: 1 hora hábil, ajustable por proyecto. |

### 2.3 Plantillas iniciales de pipeline

Al crear un proyecto se elige una plantilla y luego se ajusta: se agregan, quitan o renombran etapas, y se cambian criterios y umbrales. Estas son las dos plantillas de partida, pensadas para CUSTOM y BLEEPY.

**Venta consultiva (LIIOT CUSTOM)**

| Etapa | Criterio de salida |
|---|---|
| Descubrimiento | El cliente confirmó el problema y el alcance general, y se sabe quién decide. |
| Diseño de propuesta | Requisitos validados con el cliente y rango de presupuesto conversado. |
| Propuesta enviada | El cliente revisó la propuesta en una reunión o respondió con comentarios. |
| Negociación | Aceptación verbal y condiciones (precio, alcance, fechas) acordadas. |
| Ganada / Perdida | Contrato o anticipo recibido / motivo de pérdida registrado. |

**Venta recurrente (LIIOT BLEEPY)**

| Etapa | Criterio de salida |
|---|---|
| Diagnóstico | Reunión hecha y objetivo de contenido de la marca claro. |
| Plan enviado | El cliente recibió el plan con el precio mensual y respondió. |
| Decisión | El cliente eligió plan y fecha de inicio, o pidió un piloto con fecha. |
| Ganada / Perdida | Primer pago recibido / motivo de pérdida registrado. |

---

## 3. CRMs investigados

| CRM | Propuesta de valor | Precio de entrada (USD) | Fortaleza principal | Falla principal |
|---|---|---|---|---|
| HubSpot | CRM gratis que crece hasta suite completa de ventas, marketing y servicio | Free (2 usuarios, 1 pipeline). Starter 20/usuario/mes de lista, con hasta 15 pipelines | Gmail, tracking de correo y enlaces de Meet desde el plan gratis | Las secuencias y alertas automáticas exigen Professional (90–100/usuario + 1.500 de onboarding). Es la queja más repetida |
| Pipedrive | Pipeline visual centrado en la siguiente actividad de cada negocio | Lite 14/usuario (anual). El plan útil es Growth (39) | Kanban con siguiente actividad y alerta de deal estancado ("rotting") | Reportes rígidos y funciones bloqueadas en planes altos |
| Zoho Bigin | CRM de pipeline para microempresas que salen de Excel y WhatsApp sueltos | Express 7/usuario (anual): WhatsApp API oficial, Calendar y 3 pipelines | Precio más bajo con WhatsApp oficial incluido | Reportes básicos e integraciones frágiles; Calendar duplica eventos. Las alertas y la IA requieren Premier (12) |
| Attio | Modelo de datos flexible que se llena solo desde el correo y el calendario | Plus 40/workspace + 35 por usuario (unos 110/mes para 3, anual) | Captura automática de actividad y enriquecimiento de contactos | Precio cambió 3 veces en 2026 y los créditos de IA se agotan. No tiene WhatsApp nativo |
| Lightfield | CRM nativo de IA para startups en etapa de ventas lideradas por founders | Starter 89/usuario/mes (máximo 3). Pro 999/mes | Grabación, resumen y brief previo de reuniones | Casi sin reseñas independientes (15 en G2). Es caro y no tiene alertas por inactividad |
| Kommo | Ventas conversacionales: cada chat de WhatsApp o Instagram entra como lead | Base 25/usuario, con prepago mínimo de 6 meses | Bandeja de WhatsApp con API oficial y un embudo por línea | Soporte y reembolsos mal calificados (Trustpilot 2,5/5). Automatizaciones desde 35 y sin Meet |
| folk | CRM ligero de relaciones para equipos pequeños | Standard 24/usuario (anual) | Asistente que detecta conversaciones quietas con algo pendiente | Deals y secuencias solo en Premium (48). Reportes pobres. WhatsApp solo de lectura |
| Close | Comunicación integrada para que un equipo pequeño venda como uno grande | Essentials 35/usuario (anual) | Inbox de seguimientos con aviso de "no respondió" | Reportes débiles. Workflows solo en Growth (99). WhatsApp no nativo |
| Twenty | CRM open source planteado como framework para construir el propio | Cloud Pro 9/usuario. Self-hosted gratis (AGPLv3) | Modelo de datos extensible; Gmail y Calendar bien resueltos | Sin multi-pipeline nativo. El self-hosting se rompe entre versiones |

Precios verificados entre noviembre y diciembre de 2026. Varios cambiaron durante el año, así que hay que confirmarlos antes de cualquier decisión de compra.

---

## 4. Funcionalidades

Prioridades:
- **MVP:** sin esto el CRM no cumple su objetivo.
- **Fase 2:** después de 4 a 8 semanas de uso real del MVP.
- **Después:** depende de algo que LIIOT aún no tiene.

Vista rápida:

| Bloque | MVP | Fase 2 | Después |
|---|---|---|---|
| A. Proyectos y configuración | A1, A2, A3 | | |
| B. Captura de contactos y leads | B1, B2, B3, B4 | | |
| C. Búsqueda de leads (`leads-scrapper`) | C1, C2 | C3, C4 | |
| D. Ciclo de vida y calificación | D1, D2, D3, D4, D5 | | |
| E. Pipeline de oportunidades | E1, E2, E3, E4 | | |
| F. Clientes: retención y expansión | F1, F2, F3 | | |
| G. Seguimiento y alertas | G1, G2, G3, G4, G5, G6 | | |
| H. Comunicación | H1, H2, H3 | H4 | |
| I. Agenda y reuniones | I1, I2 | I3 | I4 |
| J. Asistente IA | J1 | | |
| K. Reportes | K1 | K2 | |
| L. Acceso | L1 | | |

### A. Proyectos y configuración

#### A1. Crear proyectos
Un proyecto es un área de negocio de LIIOT: CUSTOM, BLEEPY o cualquiera que se lance después. Se crea desde el CRM con nombre, tipo de ingreso (único, recurrente o ambos), founders responsables y una plantilla de pipeline (2.3). Todo lo demás del CRM (leads, oportunidades, formularios, búsquedas, reportes) cuelga de un proyecto.
- **Historia:** Como founder quiero crear un proyecto nuevo desde el CRM para empezar a venderlo el mismo día, sin rehacer nada.
- **Por qué vende:** lanzar un producto no puede esperar a que alguien programe su pipeline. Twenty no permite varios pipelines y hay usuarios que lo piden desde febrero de 2025 ([GitHub #10631](https://github.com/twentyhq/twenty/discussions/10631)). HubSpot los cobra desde el plan Starter.
- **Prioridad:** MVP
- **Complejidad:** media (modelo de datos). **Dependencias:** ninguna.

#### A2. Configuración por proyecto
Cada proyecto se configura por separado, desde una pantalla de ajustes o por medio del asistente (J1):
- **Etapas del pipeline:** agregar, quitar, renombrar y ordenar. Cada etapa tiene criterio de salida, campos obligatorios para entrar y umbral de días para marcarla como estancada.
- **Ficha de encaje (ICP):** de 3 a 5 criterios de sí o no y el mínimo para pasar de Lead a Prospecto.
- **Campos de calificación** para pasar a Oportunidad (por defecto: problema, decisor, presupuesto, prioridad).
- **Umbrales de seguimiento:** tiempo máximo para responder a un lead, días para "no respondió", días de aviso antes de renovar y meses para el check-in después de ganar.
- **Motivos** de descarte y de pérdida.
- **Plantilla de descubrimiento** (E4).

Los cambios no borran datos. Si se elimina una etapa con deals, el CRM pide a cuál moverlos.
- **Historia:** Como founder quiero ajustar las etapas y los umbrales de un proyecto cuando cambia cómo lo vendemos para que el CRM siga reflejando la realidad.
- **Por qué vende:** los criterios de salida y los umbrales son los que hacen que las alertas sean útiles, y cambian con cada producto ([Close](https://help.close.com/best-practices/build-a-sales-process/designing-your-sales-pipeline)). Bigin y HubSpot solo dejan configurar reglas por etapa en planes pagos superiores ([Bigin](https://www.bigin.com/pricing.html)).
- **Prioridad:** MVP
- **Complejidad:** media. **Dependencias:** ninguna.

#### A3. Formularios de captura por proyecto
Cada proyecto puede tener sus propios formularios. Se diseñan en el CRM (campos, textos, preguntas de calificación) y se publican como enlace propio, como código para insertar en una web o como dirección (webhook) para webs que ya tienen su formulario. Cada respuesta crea un Lead en ese proyecto, con la fuente y las respuestas en su ficha.
- **Historia:** Como founder quiero crear el formulario de un proyecto nuevo y ponerlo en su web el mismo día para que los interesados entren solos al CRM.
- **Por qué vende:** si el lead no entra solo, la alerta de lead sin atender no lo ve. En una reseña de Kommo, crear el lead automáticamente bajó el tiempo de respuesta de unas 3 horas a menos de 5 minutos ([Capterra Kommo](https://www.capterra.com/p/120048/Kommo/reviews/)). El módulo de formularios de `leads-scrapper` ya tiene un constructor con 19 tipos de campo, y se puede reutilizar.
- **Prioridad:** MVP
- **Complejidad:** media. **Dependencias:** ninguna externa.

### B. Captura de contactos y leads

#### B1. Contactos potenciales
Cualquier founder puede agregar un contacto potencial en 1 clic (nombre, empresa, teléfono o correo, proyecto, dónde lo conoció) o importar una lista en CSV. También llegan del buscador de leads (C1). Cada uno tiene un responsable y un estado (D2).
- **Historia:** Como founder quiero guardar a la persona que conocí en un evento y creo que le puede interesar BLEEPY para escribirle después sin perderla.
- **Por qué vende:** la prospección en frío y los contactos personales son hoy una fuente importante de LIIOT, y sin registro se pierden. Guardarlos en el embudo permite medir cuántos terminan en lead y en cliente según de dónde vinieron.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

#### B2. Captura de leads por canal
Un contacto entra como Lead solo cuando mostró interés:
- **Formulario:** se crea solo (A3).
- **WhatsApp:** cuando un número desconocido escribe a un founder, aparece en B4 para crearlo como lead en 1 clic, con la hora del primer mensaje.
- **Correo:** igual que WhatsApp, a partir de la captura de Gmail (H1).
- **Contacto potencial que responde con interés:** el founder lo pasa a Lead en 1 clic. Si llegó por una secuencia del buscador (C4), el paso es automático cuando la respuesta se clasifica como positiva.
- **Referido:** creación manual en 1 clic.

En todos los casos el lead queda con su fuente, su proyecto tentativo (se confirma al calificar, en D3) y un founder responsable. La hora del lead es la de su primer mensaje y no la de su registro, para que G2 mida bien.
- **Historia:** Como founder quiero que cada persona que muestra interés quede como lead con su responsable, llegue por donde llegue, para responderle antes de que se enfríe.
- **Por qué vende:** es la entrada de todo el embudo. Si un lead no queda registrado, ninguna alerta lo cubre.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** A3, H1 y H3.

#### B3. Ficha de contacto, empresa y deal con timeline único
Una sola ficha que muestra la etapa, el proyecto, correos, reuniones, chats de WhatsApp, notas, la evidencia del buscador (si vino de ahí) y los cambios de etapa en orden cronológico. Antes de crear un contacto, se buscan duplicados por correo y por teléfono normalizado, con +57 por defecto.
- **Historia:** Como founder quiero ver en una pantalla todo lo que ha pasado con un contacto para retomar la conversación sin preguntar lo que ya me dijo.
- **Por qué vende:** es la "fuente única" que más valoran las pymes en Bigin, por ejemplo una constructora que reemplazó hojas de cálculo, correo y WhatsApp ([G2 Bigin](https://g2.com/products/bigin-by-zoho-crm/reviews)). Los duplicados son una queja recurrente en folk ([Capterra folk](https://capterra.com/p/251534/folk/reviews/)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

#### B4. Bandeja de desconocidos
Lista de números y correos que escribieron a un founder y no están en el CRM. Con 1 clic se guardan como lead, como contacto sin etapa (proveedor, aliado u otro) o se ignoran. Los ignorados no vuelven a aparecer.
- **Historia:** Como founder quiero ver quién me escribió y no está en el CRM para no perder a alguien interesado entre los chats del día.
- **Por qué vende:** con WhatsApp y Gmail capturados solos, es la forma en que los leads de esos canales entran al CRM sin llenarlo de proveedores y chats personales. Crear todo automáticamente ensucia la base, como reportan usuarios de Attio y folk.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** H1 y H3.

### C. Búsqueda de leads (integración con `leads-scrapper`)

**Qué hace hoy `leads-scrapper`:**
- **Campañas por proyecto** en `projects/<slug>/campaign.yaml`, con segmentos, atributos, fuentes, reglas de descarte, puntaje por bloques, tiers A/B/C y guiones de primer contacto. Ya existen las de `liiot`, `bleepy` y `saas_b2b`.
- **Descubrimiento** por Google Maps (con topes de 120 resultados por búsqueda y 1.000 por semana, y se detiene al primer bloqueo), web e Instagram por medio de un agente, e importación de CSV o JSONL.
- **Enriquecimiento** en dos capas: una automática que lee la web (correos, teléfonos, redes, señales de dolor, stack) y otra con un agente que anota cada dato con la URL donde lo vio. Verifica los correos (MX y SMTP).
- **Exclusiones legales:** `no_contactar` y Registro de Números Excluidos son definitivos.
- **Servidor MCP** con herramientas para listar campañas, importar leads, enviar hallazgos, evaluar y obtener los leads listos.
- **Exportación** a CSV o JSON con formatos para HubSpot, Pipedrive y Smartlead.
- **Una app aparte** (TypeScript y Postgres) con formularios dinámicos, páginas de diagnóstico, secuencias de correo de 3 pasos, un clasificador de respuestas y métricas de embudo.

**Qué le falta para lo que necesita el CRM:**
- **Búsquedas a demanda.** Hoy las búsquedas salen de listas fijas de nichos y localidades en `rubric.yaml`, centradas en Bogotá. No se puede pedir "ferreterías en Medellín con menos de 3 sedes" en el momento.
- **Tamaño de empresa.** Google Maps no lo da. Hay que inferirlo (sedes, empleados en LinkedIn o en la web) y guardarlo como atributo para poder filtrar. La campaña `saas_b2b` ya tiene un atributo de empleados.
- **Un solo lugar para el ICP.** Hoy el perfil ideal vive en el YAML del buscador y también tendría que vivir en el CRM. Debe definirse una vez, en el proyecto del CRM (A2), y de ahí generar la campaña.
- **Envío directo al CRM.** Hoy exporta archivos; falta un envío al CRM que evite duplicados contra lo que ya existe.
- **Retorno de resultados.** El puntaje no aprende de qué contactos terminaron respondiendo o comprando.
- **Fuente de Google Maps.** El propio código advierte que el scraper va contra los términos de Google. `rubric.yaml` ya prevé pasar a la API oficial de Places si hay bloqueos, y conviene tenerla lista como fuente principal o de respaldo.

#### C1. Lanzar una búsqueda desde el CRM
Desde un proyecto, o pidiéndoselo al asistente (J1), se lanza una búsqueda con:
- ciudad y localidades;
- nichos o categorías;
- tamaño (sedes o empleados);
- señales de dolor del proyecto (sin web, web lenta, sin automatización, reseñas negativas, contrata personal);
- tope de resultados.

El CRM arma la campaña del buscador con el perfil ideal del proyecto y estos parámetros. El buscador descubre, enriquece y puntúa. Cuando termina, avisa en la bandeja "Hoy" con cuántos contactos encontró por tier.
- **Historia:** Como founder quiero lanzar una búsqueda de "restaurantes en Chapinero sin agenda online" para BLEEPY y recibir una lista puntuada de contactos potenciales.
- **Por qué vende:** convierte la prospección en frío en algo que se pide en una frase y se mide. El motor ya existe; lo que falta es lanzarlo con parámetros y que el resultado caiga en el embudo.
- **Prioridad:** MVP
- **Complejidad:** media.
- **Dependencias:** cambios en `leads-scrapper` (búsquedas a demanda y atributo de tamaño). Si se usa la API de Places en lugar del scraper, tiene costo por consulta.

#### C2. Traer resultados sin duplicar
Los contactos que el buscador marca como listos entran como Contactos potenciales en el proyecto, con su puntaje, tier, señales de dolor, decisor, primer paso sugerido y la URL de cada dato. Antes de entrar se cruzan con el CRM: no entran clientes actuales, leads existentes, descartados recientes ni nadie marcado como No contactar. Un No contactar del CRM se devuelve al buscador para que no lo vuelva a traer.
- **Historia:** Como founder quiero que los resultados de la búsqueda lleguen al CRM sin repetir a quien ya conocemos para no escribirle dos veces a un cliente.
- **Por qué vende:** escribirle en frío a alguien que ya es cliente o que pidió no ser contactado quema la relación y, en el segundo caso, incumple la ley.
- **Prioridad:** MVP
- **Complejidad:** baja a media. **Dependencias:** C1.

#### C3. Retroalimentación al buscador
El CRM devuelve al buscador qué pasó con cada contacto: respondió, pasó a Lead, a Oportunidad, se ganó o se descartó, y por qué. Con eso se revisa qué señales y qué nichos predicen ventas, y se recalibran los pesos de la campaña. Según las reglas del repositorio, recalibrar exige subir de versión la campaña y pedir aprobación.
- **Historia:** Como founder quiero saber qué tipo de contacto del buscador termina comprando para enfocar las próximas búsquedas.
- **Por qué vende:** sin retorno, el puntaje sigue siendo una suposición.
- **Prioridad:** Fase 2
- **Complejidad:** media. **Dependencias:** C2 y K1.

#### C4. Secuencias de prospección en frío
Usar el motor de secuencias de la app de `leads-scrapper` (3 pasos, con baja voluntaria y clasificador de respuestas) para el primer contacto de los contactos potenciales. Una respuesta positiva convierte al contacto en Lead y lo asigna a su founder; una baja lo pasa a No contactar. El CRM muestra en la ficha en qué paso va cada uno.
- **Historia:** Como founder quiero que los contactos del buscador reciban un primer correo y que el CRM me avise solo cuando alguien responda con interés.
- **Por qué vende:** la prospección en frío depende de constancia, y hacerla a mano no escala ni con tres founders.
- **Prioridad:** Fase 2
- **Complejidad:** media. **Dependencias:** buzones y dominio de envío propios del buscador. No se envía desde los Gmail personales de los founders, para no poner en riesgo esas cuentas.

### D. Ciclo de vida y calificación

#### D1. Etapa del ciclo de vida con fecha de cada paso
Cada contacto y empresa tiene una etapa (Contacto potencial, Lead, Prospecto, Oportunidad o Cliente) y la fecha en que llegó a cada una. La etapa avanza sola cuando ocurre el hecho que la define (por ejemplo, se gana una oportunidad → Cliente) y nunca retrocede automáticamente. Los contactos que no están en el embudo (proveedores, aliados) no llevan etapa y no cuentan en los reportes.
- **Historia:** Como founder quiero ver en qué etapa está cada contacto y desde cuándo para saber dónde se me acumulan y dónde se me caen.
- **Por qué vende:** sin etapas y fechas no se puede medir la conversión entre etapas ni el tiempo en cada una, que son la base del reporte del embudo (K2). HubSpot guarda la fecha de entrada a cada etapa y por defecto solo la hace avanzar ([HubSpot KB](https://knowledge.hubspot.com/records/use-lifecycle-stages)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

#### D2. Estado dentro de la etapa
Cada etapa temprana tiene un estado que dice qué toca hacer:
- **Contacto potencial:** Sin contactar, Contactado, No interesado o No contactar (definitivo).
- **Lead:** Nuevo, Contactando (se le escribió y no respondió), Conectado (respondió), Nutrir o Descartado (con motivo).

El estado cambia solo con la captura de correo, WhatsApp y reuniones. Si un founder escribe, pasa a Contactado o Contactando. Si la persona responde o asiste a una reunión, a Conectado.
- **Historia:** Como founder quiero ver a quién nadie ha contactado y quién no ha respondido para atacar primero a los que se están enfriando.
- **Por qué vende:** convierte la lista en una cola de trabajo. Es el modelo que HubSpot y Microsoft usan por defecto: nuevo, intento de contacto, conectado y no calificado ([HubSpot](https://blog.hubspot.com/sales/automatically-tracking-reporting-sales-leads), [Microsoft Learn](https://learn.microsoft.com/en-us/training/modules/explore-lead-qualification-dynamics-365/3-describe-lead-opportunity-process)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** H1, H3 e I1 para cambiar solo.

#### D3. Ficha de encaje (paso a Prospecto)
Al calificar un lead, el founder marca los criterios de encaje del proyecto (A2) y confirma el proyecto y el segmento. Si cumple el mínimo, pasa a Prospecto. Si no, se descarta con motivo o se manda a Nutrir. Si el lead vino del buscador, la ficha llega prellenada con lo que el buscador encontró, y el founder solo confirma.
- **Historia:** Como founder quiero calificar un lead con criterios claros para dedicar mi tiempo solo a quienes de verdad pueden comprar.
- **Por qué vende:** evita gastar reuniones en leads que nunca iban a comprar. El encaje se mide aparte del interés, y es la base que se recomienda usar antes que cualquier puntaje por comportamiento ([Pedowitz](https://www.pedowitzgroup.com/how-do-you-define-fit-vs.-engagement-scoring), [Clearbit](https://clearbit.com/blog/2d-lead-scoring)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** A2.

#### D4. Calificación de oportunidad y conversión
Para pasar de Prospecto a Oportunidad, el founder llena los campos de calificación del proyecto (por defecto, estilo CHAMP: **problema**, **decisor**, **presupuesto** y **prioridad**). Con eso, el botón "Convertir en oportunidad" crea el deal en el pipeline del proyecto con valor estimado y fecha probable de cierre.
- **Historia:** Como founder quiero confirmar problema, decisor, presupuesto y fecha antes de crear una oportunidad para que mi pipeline muestre ventas reales y no deseos.
- **Por qué vende:** BANT y CHAMP son filtros rápidos para ventas con pocos decisores, y CHAMP pone el problema del cliente primero ([Spotio](https://spotio.com/blog/lead-qualification/), [Copper](https://www.copper.com/blog/lead-qualification-frameworks)). Salesforce y Microsoft resuelven el paso igual: calificar y convertir, con valor y fecha de cierre en la oportunidad ([Trailhead](https://trailhead.salesforce.com/content/learn/modules/leads_opportunities_lightning_experience/create-and-convert-leads-lightning)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** A2.

#### D5. Nutrir y reciclar
Los leads en Nutrir y las oportunidades perdidas por "mal momento" llevan una fecha de recontacto. Ese día aparecen en la bandeja "Hoy" (G5).
- **Historia:** Como founder quiero que el CRM me recuerde volver a escribir a quien me dijo "ahora no" para recuperar ventas que no estaban perdidas.
- **Por qué vende:** un "ahora no" mal manejado se vuelve un lead olvidado. Forrester dedica un informe a reciclar las oportunidades que se salen del embudo ([Forrester](https://www.forrester.com/report/deals-that-detour/RES176993)), y HubSpot separa "mal encaje" de "mal momento" para volver a los segundos ([HubSpot](https://blog.hubspot.com/sales/automatically-tracking-reporting-sales-leads)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

### E. Pipeline de oportunidades

#### E1. Pipeline por proyecto con criterios de salida
Cada proyecto tiene su vista kanban con las etapas configuradas en A2. El criterio de salida se muestra en la tarjeta para que el founder sepa qué tiene que pasar para moverla. Un mismo contacto puede tener deals en varios proyectos a la vez.
- **Historia:** Como founder quiero ver los negocios de cada proyecto por etapa y saber qué falta para mover cada uno.
- **Por qué vende:** el kanban es lo más elogiado de Pipedrive en G2 ([G2 Pipedrive](https://www.g2.com/products/pipedrive/reviews)). Los criterios de salida hacen que el pipeline refleje el avance real del comprador y no el optimismo del vendedor ([Close](https://help.close.com/best-practices/build-a-sales-process/designing-your-sales-pipeline)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** A1 y A2.

#### E2. Campos obligatorios por etapa
Cada etapa puede exigir campos para entrar, configurados en A2. Por defecto:
- no crear una oportunidad sin los campos de calificación;
- no pasar a "Propuesta enviada" sin monto ni enlace;
- no cerrar como perdida sin motivo;
- no cerrar como ganada sin valor ni tipo de ingreso.
- **Historia:** Como founder quiero que el CRM me pida el motivo de pérdida para saber por qué no cerramos y corregirlo.
- **Por qué vende:** sin estos datos los reportes (K2) no tienen con qué calcularse.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** A2.

#### E3. Propuesta como dato del deal
Campos en el deal: monto, enlace al documento en Drive, fecha de envío y fecha de vencimiento. Si una propuesta lleva más días sin respuesta que el umbral del proyecto, el deal entra a la bandeja "Hoy". No es un generador de documentos.
- **Historia:** Como founder de LIIOT CUSTOM quiero que el CRM me avise cuando una propuesta lleva días sin respuesta para hacer seguimiento antes de que el cliente se enfríe.
- **Por qué vende:** una propuesta enviada sin seguimiento es la fuga típica de la venta consultiva. El generador de propuestas de Pipedrive (Smart Docs) es un add-on pago sin reseñas que muestren uso ([Pipedrive KB](https://support.pipedrive.com/en/article/how-does-pricing-work-in-pipedrive)), así que lo que vale es la alerta, no el documento.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

#### E4. Plantilla de descubrimiento
En la etapa de descubrimiento, la nota de la reunión trae los apartados que el proyecto configure. Por defecto son cuatro: situación actual, problema, impacto del problema (qué le cuesta al cliente no resolverlo) y beneficio esperado. Lo que se escribe ahí alimenta la calificación (D4) y la propuesta.
- **Historia:** Como founder de LIIOT CUSTOM quiero una guía en la nota de descubrimiento para no salir de la reunión sin saber cuánto le cuesta al cliente su problema.
- **Por qué vende:** la propuesta se justifica con el impacto que el cliente reconoce, no con la lista de funciones. Es la estructura del método SPIN, que surgió del análisis de más de 35.000 llamadas de venta en ventas de alto valor ([Salesforce](https://www.salesforce.com/blog/spin-selling/), [Pipedrive](https://pipedrive.com/en/blog/spin-selling)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** A2.

### F. Clientes: retención y expansión

#### F1. Sub-etapa del cliente
Dentro de Cliente: **Onboarding** (recién ganado), **Activo**, **En renovación** (faltan X días para renovar) y **Ex-cliente** (no renovó, con motivo). Onboarding pasa a Activo con una fecha o un check-in hecho.
- **Historia:** Como founder quiero ver qué clientes están por renovar o recién empezaron para cuidarlos en el momento en que más se pueden perder.
- **Por qué vende:** el Bowtie de Winning by Design muestra que en ingresos recurrentes la venta no termina al firmar, y que el onboarding y el impacto son los que llevan a la renovación y la expansión ([Winning by Design](https://winningbydesign.com/bowtie)). Para BLEEPY, que vive de la renovación mensual, es la parte del embudo que más pesa.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

#### F2. Renovaciones y check-ins
Cada deal ganado tiene tipo de valor (único o mensual) y fecha de renovación. El CRM avisa antes de la renovación y programa un check-in después de ganar un proyecto de pago único, según los umbrales del proyecto.
- **Historia:** Como founder de BLEEPY quiero que el CRM me avise antes de cada renovación para retener al cliente y ofrecerle más.
- **Por qué vende:** es lo que ataca la recompra. Close separa valor único y mensual por oportunidad ([Close](https://www.close.com/pricing)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** A2.

#### F3. Tipo de oportunidad: nueva, renovación, venta cruzada o ampliación
Cada oportunidad lleva su tipo. Desde la ficha de un cliente se crea con 1 clic una oportunidad de venta cruzada en otro proyecto (un cliente de CUSTOM que podría usar BLEEPY) o de ampliación en el mismo.
- **Historia:** Como founder quiero registrar como oportunidad que un cliente de CUSTOM podría usar BLEEPY para no dejar esa venta en mi cabeza.
- **Por qué vende:** Forrester agregó la renovación, la venta cruzada y la ampliación como tipos de oportunidad en su modelo del embudo ([Forrester](https://www.forrester.com/press-newsroom/forrester-debuts-next-generation-b2b-revenue-waterfall-to-help-firms-accelerate-revenue-growth)). Con el tipo guardado, el reporte separa cuánto viene de clientes nuevos y cuánto de clientes actuales.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

### G. Seguimiento y alertas

Todos los umbrales de este bloque se configuran por proyecto (A2).

#### G1. Siguiente paso obligatorio
Todo deal abierto y todo prospecto tienen una próxima acción con fecha. Si no la tienen, se marcan.
- **Historia:** Como founder quiero que cada negocio abierto tenga un siguiente paso con fecha para que ninguno se quede quieto por olvido.
- **Por qué vende:** es lo más elogiado en Pipedrive y en Bigin ([Capterra Pipedrive](https://www.capterra.com/p/132666/Pipedrive/reviews?page=2); [G2 Bigin](https://g2.com/products/bigin-by-zoho-crm/reviews?page=2), reseña del gerente de una agencia de desarrollo web, un perfil parecido a LIIOT).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

#### G2. "Te escribió y no le has respondido"
Si el último mensaje de una conversación es del contacto, por WhatsApp o por correo, y el founder responsable no ha contestado en el tiempo del umbral, se avisa. Incluye el caso del lead nuevo sin atender (umbral por defecto: 1 hora hábil). El aviso muestra el canal y cuánto tiempo lleva esperando.
- **Historia:** Como founder quiero saber qué lead me escribió y lleva horas sin respuesta para contestarle mientras todavía está interesado.
- **Por qué vende:** el estudio de Harvard Business Review sobre leads en línea encontró que contactar en la primera hora multiplica la probabilidad de calificar el lead frente a esperar más ([HBR, 2011](https://scholarsarchive.byu.edu/facpub/9711)). Ninguno de los planes de entrada de HubSpot, Pipedrive, folk o Lightfield trae esta alerta.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** H1 y H3.

#### G3. Deal estancado
Cada etapa del pipeline tiene un umbral de días sin actividad. Cuando un deal lo pasa, se marca y entra a la bandeja "Hoy".
- **Historia:** Como founder quiero ver qué negocios llevan demasiado tiempo quietos en una etapa para reactivarlos antes de perderlos.
- **Por qué vende:** detecta oportunidades frías sin que nadie tenga que revisar el tablero ([Pipedrive: rotting](https://support.pipedrive.com/en/article/the-rotting-feature); [Close Inbox](https://help.close.com/docs/inbox)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** A2.

#### G4. "No respondió"
Detecta las conversaciones de WhatsApp o correo donde el último mensaje es del founder y el contacto no ha contestado en los días del umbral.
- **Historia:** Como founder quiero saber qué prospectos llevan una semana sin responderme para insistir a tiempo.
- **Por qué vende:** es de lo más útil en Close y en el Follow-up Assistant de folk ([Close Inbox](https://help.close.com/docs/inbox); [folk AI follow-ups](https://help.folk.app/en/articles/10304768-ai-follow-ups)).
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** H1 y H3.

#### G5. Bandeja "Hoy" y resumen diario por correo
Una sola lista por founder, ordenada por etapa, con:
- contactos que escribieron y esperan respuesta (G2);
- contactos potenciales y leads sin contactar;
- prospectos sin siguiente paso;
- deals estancados (G3) y propuestas sin respuesta (E3);
- conversaciones sin respuesta (G4);
- recontactos de Nutrir del día (D5);
- renovaciones y check-ins próximos (F2);
- búsquedas del buscador terminadas (C1).

Cada mañana llega por correo un resumen con la lista y las reuniones del día.
- **Historia:** Como founder quiero abrir una sola pantalla en la mañana y saber a quién contactar hoy para no depender de mi memoria.
- **Por qué vende:** en las reseñas de Close es la función que más se repite: el equipo sabe "a quién contactar cada día" ([Capterra Close](https://www.capterra.com/p/132667/Close-io/reviews?page=2)).
- **Prioridad:** MVP
- **Complejidad:** media. **Dependencias:** ninguna.

#### G6. Vistas guardadas
Vistas fijas por proyecto: contactos potenciales por tier, leads nuevos de la semana, leads en Nutrir, prospectos sin calificar, sin respuesta hace más de 7 días, propuestas enviadas y renovaciones del mes. Además, filtros que se pueden guardar.
- **Historia:** Como founder quiero filtrar los contactos por etapa y por último contacto para planear mi semana de seguimientos.
- **Por qué vende:** las Smart Views de Close son muy usadas para filtrar por último contacto, aunque su lógica cuesta al principio ([Capterra Close](https://www.capterra.com/p/132667/Close-io/reviews/)). Las vistas fijas dan el mismo resultado sin esa curva.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

### H. Comunicación

#### H1. Captura automática de Gmail (cuentas personales)
Cada founder conecta su cuenta de Google. Los correos con contactos del CRM entran solos al timeline, actualizan la última actividad, cambian el estado (D2) y alimentan G2 y G4. Los correos de desconocidos van a B4. Solo se guardan los hilos con contactos del CRM o los que el founder promueve desde B4.
- **Historia:** Como founder quiero que mis correos con clientes queden registrados solos para no perder tiempo cargándolos y que las alertas sean confiables.
- **Por qué vende:** sin captura no hay una última actividad confiable, y entonces las alertas no funcionan. Registrar a mano es lo primero que se abandona. HubSpot, Pipedrive, Bigin, Attio, folk y Twenty tienen reseñas que valoran esta sincronización ([HubSpot KB](https://knowledge.hubspot.com/connected-email/connect-your-inbox-to-hubspot)).
- **Prioridad:** MVP
- **Complejidad:** media.
- **Dependencias:**
  - API de Gmail (`users.watch` + `history`) con el permiso `gmail.readonly`, que Google clasifica como restringido.
  - Sin Google Workspace, la app de Google del CRM debe ser de tipo "External". Publicada en producción sin verificar, muestra una pantalla de "app no verificada" al conectar y admite hasta 100 usuarios nuevos ([Google](https://support.google.com/cloud/answer/7454865)). Para 3 founders alcanza.
  - No dejarla en modo "Testing": ahí los permisos vencen cada 7 días ([Google OAuth](https://developers.google.com/identity/protocols/oauth2)).
  - Si algún día se conectan más de 100 cuentas o se ofrece el CRM a terceros, hay que pasar la verificación de Google para permisos restringidos.

#### H2. Enviar y programar correos desde la cuenta del founder
Desde la ficha se escribe, responde o programa un correo. Sale desde el Gmail del founder, queda en sus Enviados y en el timeline, y cuenta como actividad. Los correos programados se ven en la ficha y se pueden cancelar antes de salir. Incluye plantillas por proyecto con variables (nombre, empresa).
- **Historia:** Como founder quiero programar el correo de seguimiento de una propuesta para el martes a las 8 a. m. desde mi cuenta, sin tener que acordarme de enviarlo.
- **Por qué vende:** el seguimiento que se programa en el momento no depende de la memoria. Enviar desde el CRM es una comodidad que se valora en Close y HubSpot ([G2 HubSpot](https://www.g2.com/products/hubspot-sales-hub/reviews)).
- **Prioridad:** MVP
- **Complejidad:** media.
- **Dependencias:** API de Gmail (`gmail.send`). La API no expone el envío programado de Gmail, así que el CRM guarda el correo y lo envía a la hora indicada. Mismas condiciones de app no verificada que H1.

#### H3. WhatsApp automático con el número de cada founder
Cada founder conecta su propio número. Los mensajes que recibe y los que envía desde su celular entran solos al CRM, ligados al contacto y al founder. Con eso funcionan G2 ("te escribió y no le has respondido") y G4 ("no respondió") sin que nadie registre nada. Los números desconocidos van a B4.

Cómo funciona: la API oficial de WhatsApp (Cloud API) en modo **coexistencia**. El founder sigue usando la app WhatsApp Business en su celular como siempre, y el CRM recibe una copia de cada mensaje.
- **Historia:** Como founder quiero que el CRM sepa solo cuándo un lead me escribió y cuándo yo le respondí por WhatsApp para que me avise si alguien lleva horas esperando.
- **Por qué vende:** WhatsApp es el canal principal de LIIOT, y es donde más se pierden las respuestas. Kommo, que vive de esto, tiene la bandeja de WhatsApp como su función más citada en reseñas ([Capterra Kommo](https://www.capterra.com/p/120048/Kommo/reviews/)).
- **Prioridad:** MVP
- **Complejidad:** alta.
- **Dependencias:**
  - Cada founder debe usar la **app WhatsApp Business** (no WhatsApp personal), versión 2.24.17 o superior. El número se conecta a la API sin dejar la app ([Meta](https://developers.facebook.com/documentation/business-messaging/whatsapp/embedded-signup/onboarding-business-app-users)).
  - La conexión en coexistencia solo la puede hacer un Solution Partner o Tech Provider de Meta. Lo práctico es pasar por un proveedor (BSP) que la ofrezca, como 360dialog o Telnyx ([360dialog](https://docs.360dialog.com/docs/waba-basics/phone-numbers/coexistence/coexistence-webhooks), [Telnyx](https://developers.telnyx.com/docs/messaging/whatsapp/coexistence/webhooks)). Su tarifa mensual hay que cotizarla.
  - Los mensajes que el founder envía desde la app siguen siendo gratis y llegan al CRM como "eco" (`smb_message_echoes`), que no se cobra ([Meta](https://developers.facebook.com/documentation/business-messaging/whatsapp/webhooks/reference/smb_message_echoes), [Telnyx](https://developers.telnyx.com/api-reference/callbacks/whatsapp-business-app-message-echo)).
  - Los grupos no se sincronizan.
  - Mientras la conexión no esté lista, hay un respaldo manual: un botón para abrir el chat (`wa.me`) y un registro de "hablé por WhatsApp" en 1 clic.

#### H4. Responder WhatsApp desde el CRM
Escribir por WhatsApp desde la ficha, usando la misma conexión de H3.
- **Historia:** Como founder quiero responder un WhatsApp desde la ficha del lead cuando estoy en el computador para no cambiar de dispositivo.
- **Por qué vende:** comodidad. El founder ya puede responder desde su celular y el CRM lo registra igual.
- **Prioridad:** Fase 2
- **Complejidad:** media.
- **Dependencias:** H3. Los mensajes enviados por la API sí se cobran. Desde el 1-oct-2026 se cobran los mensajes de servicio después de 1.000 gratis al mes por número, y las plantillas de utilidad dentro de la ventana de 24 h ([Meta](https://developers.facebook.com/documentation/business-messaging/whatsapp/pricing/non-template-messages/)). Fuera de la ventana solo se pueden enviar plantillas aprobadas.

### I. Agenda y reuniones

#### I1. Captura automática de Google Calendar
Las reuniones con contactos del CRM entran solas al timeline y cuentan como actividad. Una reunión con un lead lo pasa a Conectado. Google Calendar sigue siendo la fuente de verdad: el CRM solo lee el calendario, no sincroniza en ambos sentidos.
- **Historia:** Como founder quiero que las reuniones que agendo en mi calendario queden en el deal para que el CRM no lo marque como estancado cuando sí está avanzando.
- **Por qué vende:** una reunión agendada es el siguiente paso más fuerte. Los usuarios de Attio valoran que se registre sola ([G2 Attio](https://g2.com/products/attio/reviews?page=2)). En Bigin la sincronización bidireccional duplica calendarios y genera quejas.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** API de Calendar, solo lectura con `watch`, con la misma app de Google de H1.

#### I2. Agendar reunión con Meet desde la ficha
Desde la ficha se crea un evento en el calendario del founder, con enlace de Meet e invitación al contacto. El evento queda ligado al contacto o al deal y cuenta como siguiente paso.
- **Historia:** Como founder quiero agendar una reunión con un lead desde su ficha para que se cree en mi calendario con enlace de Meet y quede ligada al negocio.
- **Por qué vende:** al quedar ligada, la reunión cumple el siguiente paso (G1). Close la incluye por defecto ("Book a Meeting") y HubSpot desde el plan gratis.
- **Prioridad:** MVP
- **Complejidad:** baja.
- **Dependencias:** una llamada a `events.insert` con `conferenceData.createRequest` (`hangoutsMeet`), `conferenceDataVersion=1` y `sendUpdates=all` ([Google Calendar API](https://developers.google.com/workspace/calendar/api/guides/create-events)). Sin costo.

#### I3. Reuniones del día en el resumen diario
El resumen diario (G5) lista las reuniones del día con la etapa del contacto, la última nota y el siguiente paso.
- **Historia:** Como founder quiero llegar a cada reunión sabiendo en qué quedamos la última vez para no repetir preguntas y avanzar al cierre.
- **Por qué vende:** el "brief previo" que venden Lightfield y Pipedrive Nova se apoya en anuncios más que en reseñas. La ficha con timeline (B3) ya es el brief, y esto solo lo pone a mano.
- **Prioridad:** Fase 2
- **Complejidad:** baja. **Dependencias:** ninguna.

#### I4. Transcripción de reuniones importada al deal
Importar la transcripción nativa de Meet al deal y resumirla con un LLM siguiendo la plantilla de descubrimiento (E4). El resumen propone los campos de calificación para que el founder los confirme.
- **Historia:** Como founder de LIIOT CUSTOM quiero que lo dicho en la reunión de descubrimiento quede resumido en el deal para armar la propuesta sin perder requisitos.
- **Por qué vende:** ayuda en la venta consultiva, aunque el efecto es indirecto. Los usuarios de Attio valoran los resúmenes con acciones, pero en Close advierten que "hay que revisarlos". Por eso nunca escriben en el CRM sin confirmación.
- **Prioridad:** Después
- **Complejidad:** media.
- **Dependencias:** las transcripciones de Meet existen en Google Workspace Business Standard o superior y en Workspace Individual. Las cuentas personales de Google que usan hoy los founders no las tienen ([Google Meet](https://support.google.com/meet/answer/12849897?hl=en)).

### J. Asistente IA

#### J1. Asistente que consulta y configura el CRM (servidor MCP)
Un servidor MCP del CRM para usarlo desde Claude, que el equipo ya usa. Expone las mismas acciones que la pantalla:
- **Consultar:** "¿en qué etapa está el lead X?", "¿qué prospectos de BLEEPY llevan una semana sin responder?", "¿qué renovaciones vienen este mes?".
- **Configurar:** crear un proyecto, agregar o renombrar etapas, cambiar umbrales, editar la ficha de encaje, crear un formulario.
- **Buscar leads:** lanzar una búsqueda del buscador con ciudad, nicho y tamaño (C1). Se apoya en el servidor MCP que `leads-scrapper` ya tiene.
- **Registrar:** crear contactos, mover etapas, agregar notas.

Toda acción que cambia algo muestra un resumen de lo que va a hacer y espera confirmación. No incluye una interfaz de chat propia.
- **Historia:** Como founder quiero decirle al asistente "crea el proyecto de un producto nuevo con estas etapas y avísame si un lead pasa 2 horas sin respuesta" para configurar el CRM sin entrar a cada pantalla.
- **Por qué vende:** baja el costo de mantener el CRM al día, que es lo que más hace que se abandone. La evidencia apunta a MCP y no a un chat embebido: un founder en Product Hunt dice que operar Twenty desde Claude le cambió la forma de trabajar, y usuarios de folk leen y escriben su CRM desde Claude o ChatGPT. Los asistentes nativos, en cambio, fallan con campos personalizados (Attio) o siguen en beta (Pipedrive).
- **Prioridad:** MVP
- **Complejidad:** media. **Dependencias:** la API interna del CRM (la misma de la pantalla) y el servidor MCP de `leads-scrapper`. El costo del LLM corre del lado del usuario.

### K. Reportes

#### K1. Historial de etapas y datos del embudo
Guardar cada cambio de etapa (D1), de estado (D2) y de etapa del pipeline, con su fecha. Además: proyecto, fuente (buscador, formulario, WhatsApp, referido, contacto personal), búsqueda de origen, motivo de descarte, motivo de pérdida y tipo de oportunidad.
- **Historia:** Como founder quiero que el CRM guarde cuándo avanzó cada contacto y cada negocio para medir después cuánto dura nuestro ciclo y dónde se nos caen las ventas.
- **Por qué vende:** no se ve, pero sin esto no hay reportes ni retroalimentación al buscador (C3). Close no guarda el historial de etapas y sus usuarios se quejan.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

#### K2. Reporte del embudo
Una sola página, filtrable por proyecto, fuente, búsqueda y periodo:
- **Volumen** en cada etapa: contactos potenciales, leads, prospectos, oportunidades abiertas y clientes.
- **Conversión** entre etapas, de contacto potencial a cliente.
- **Velocidad:** tiempo a la primera respuesta, días promedio en cada etapa y ciclo de venta completo.
- **Valor:** pipeline abierto por etapa, ganado del periodo, ingreso recurrente mensual (MRR) e ingreso de clientes actuales frente a nuevos.
- **Velocidad de ventas:** oportunidades × ticket promedio × tasa de cierre ÷ días de ciclo ([Salesforce](https://www.salesforce.com/blog/sales/sales-velocity), [HubSpot](https://blog.hubspot.com/sales/sales-velocity)).
- **Prospección:** de cada búsqueda y cada fuente, cuántos respondieron, cuántos pasaron a Lead y cuántos se ganaron.
- **Motivos** de descarte y de pérdida.
- **Historia:** Como founder quiero ver cada mes la conversión y el tiempo en cada etapa por proyecto para saber exactamente dónde mejorar.
- **Por qué vende:** volumen, conversión, velocidad y valor son las cuatro métricas con las que Forrester propone leer el embudo ([Forrester](https://www.forrester.com/report/visualizing-a-waterfall/RES176638)). Los reportes son la queja número uno en Pipedrive, Bigin, Attio, Close y Kommo ([G2 Pipedrive](https://www.g2.com/products/pipedrive/reviews)), pero por falta de flexibilidad en equipos grandes; a 3 founders les basta esta página.
- **Sobre los motivos de pérdida:** los que escribe el vendedor suelen no coincidir con la razón real del comprador, y Forrester señala que etiquetas como "presupuesto" o "precio" explican poco ([Forrester](https://www.forrester.com/blogs/your-secret-weapon-for-your-win-loss-program-three-ways-to-get-buyer-feedback-and-make-it-actionable)). Cuando se pierde una oportunidad grande, conviene preguntarle al cliente y anotar su respuesta textual en el deal.
- **Prioridad:** Fase 2
- **Complejidad:** baja a media. **Dependencias:** K1.

### L. Acceso

#### L1. Web responsive para el celular
La bandeja "Hoy", la ficha, "agregar contacto potencial" y "crear lead" funcionan bien desde el celular. No se construye una app nativa.
- **Historia:** Como founder quiero guardar a alguien que acabo de conocer desde el celular para no olvidarlo.
- **Por qué vende:** en Bigin se valora poder registrar desde la calle ([Capterra Bigin](https://www.capterra.com/p/204998/Bigin-by-Zoho-CRM/reviews?page=2)). Las apps nativas de Pipedrive y Attio reciben quejas por ser limitadas.
- **Prioridad:** MVP
- **Complejidad:** baja. **Dependencias:** ninguna.

---

## 5. Descartadas

| Funcionalidad | Por qué no |
|---|---|
| Etapas MQL y SQL separadas | Sirven para pasar leads de marketing a ventas. En LIIOT califican los mismos founders, así que Lead → Prospecto ya cubre ese paso ([Blend](https://www.blendb2b.com/blog/hubspots-lifecycle-stages-explained)). |
| Lead scoring por comportamiento (puntos por aperturas, visitas o descargas) | Con pocos leads no hay datos para calibrarlo, y la interacción sola no indica intención de compra. El puntaje de encaje y dolor del buscador (C1) y la ficha de encaje (D3) dan el criterio útil. |
| MEDDIC o MEDDPICC completo | Pensado para ventas empresariales con varios decisores y ciclos largos de compras. Si un proyecto lo necesita, puede agregar campos de calificación en A2. |
| WhatsApp no oficial por QR (whatsapp-web.js, Baileys) | Viola los términos de WhatsApp y arriesga el número de cada founder, que es su canal de venta principal ([términos](https://www.whatsapp.com/legal/terms-of-service)). La coexistencia (H3) da lo mismo por la vía oficial. |
| Constructor genérico de automatizaciones ("si pasa X, haz Y") | Es lo que se vuelve inmantenible en HubSpot y cuesta aprender en Pipedrive. Lo que LIIOT necesita configurar (etapas, campos obligatorios, criterios, umbrales, formularios) ya se configura por proyecto en A2, también desde el asistente. |
| Envío de prospección en frío desde los Gmail personales | Pone en riesgo la reputación y la cuenta de cada founder. La prospección en frío sale por la infraestructura del buscador (C4). |
| Tracking de aperturas y clics | Aporta poco con pocos deals. Apple Mail infla las aperturas, no funciona bien con Gmail (Attio) y en HubSpot satura de notificaciones. |
| Campañas y envíos masivos | No es venta 1 a 1 y pone en riesgo la reputación del dominio. |
| Chatbots o agentes de IA respondiendo en WhatsApp | No encaja con una venta hecha por los founders y consume créditos. |
| IA que actualiza el CRM sola desde correos o reuniones | La evidencia son anuncios de 2026 (HubSpot, Nova, Lightfield), no uso sostenido. El asistente (J1) cambia datos solo con confirmación. |
| Enriquecimiento con proveedores pagos | Pocos datos útiles para pymes colombianas, cobro por crédito y quejas de datos errados (Attio, folk). El buscador ya enriquece con fuentes abiertas y evidencia por dato. |
| Forecast ponderado por probabilidad de etapa | Con un puñado de deals no aporta. Basta el valor abierto por etapa del reporte K2. |
| Agendador público (link de reserva) | Google Calendar ya trae páginas de reserva, y esas citas entran solas con I1. |
| Telefonía, dialer y SMS | En el B2B colombiano el canal es WhatsApp. La evidencia de Close viene de equipos de EE. UU. con muchas llamadas. |
| Extensión para capturar desde LinkedIn | La prospección se hace con el buscador; una extensión solo aportaría si hubiera prospección manual en LinkedIn con volumen. |
| Gestión de proyectos y entrega posventa | Queda fuera de vender más. Basta un campo de traspaso a proyecto y un enlace a la herramienta de proyectos. |

---

## 6. Fuentes

Cada informe por CRM tiene entre 20 y 31 fuentes. Aquí están las principales, las verificaciones de la revisión y la investigación del embudo. Reddit no pudo consultarse, porque bloqueó el acceso automatizado.

**Buscador de leads**
- Repositorio `Liiot-Co/leads-scrapper`: https://github.com/Liiot-Co/leads-scrapper (README, `projects/*/campaign.yaml`, `rubric.yaml`, `leads/discover_maps.py`, `leads/mcp_server.py`, `app/src/modules`)

**Definiciones de etapas aportadas por LIIOT**
- https://resources.rework.com/es/libraries/lead-management/lead-vs-prospect-vs-opportunity
- https://thepower.education/blog/business/clientes-potenciales-o-leads-principales-diferencias-y-que-lugar-ocupa-cada-uno-dentro-del-funnel-de-ventas
- https://www.sage.com/es-es/blog/diferencias-lead-prospecto-oportunidad/
- https://sponasales.com/es/blog/sales-leads

**Embudo, calificación y métricas**
- HubSpot, etapas del ciclo de vida: https://knowledge.hubspot.com/records/use-lifecycle-stages
- HubSpot, estado del lead: https://blog.hubspot.com/sales/automatically-tracking-reporting-sales-leads
- Blend, cuáles etapas usar: https://www.blendb2b.com/blog/hubspots-lifecycle-stages-explained
- Salesforce, calificar y convertir leads: https://trailhead.salesforce.com/content/learn/modules/leads_opportunities_lightning_experience/create-and-convert-leads-lightning
- Microsoft Dynamics, de lead a oportunidad: https://learn.microsoft.com/en-us/training/modules/explore-lead-qualification-dynamics-365/3-describe-lead-opportunity-process
- Forrester, B2B Revenue Waterfall: https://www.forrester.com/press-newsroom/forrester-debuts-next-generation-b2b-revenue-waterfall-to-help-firms-accelerate-revenue-growth
- Forrester, métricas del embudo: https://www.forrester.com/report/visualizing-a-waterfall/RES176638
- Forrester, oportunidades que se desvían: https://www.forrester.com/report/deals-that-detour/RES176993
- Forrester, motivos de pérdida: https://www.forrester.com/blogs/your-secret-weapon-for-your-win-loss-program-three-ways-to-get-buyer-feedback-and-make-it-actionable
- Winning by Design, Bowtie: https://winningbydesign.com/bowtie · resumen: https://resources.rework.com/libraries/revenue-operations/bowtie-model
- Calificación BANT, CHAMP y MEDDIC: https://spotio.com/blog/lead-qualification/ · https://qwilr.com/blog/bant-vs-meddic · https://www.copper.com/blog/lead-qualification-frameworks
- Encaje frente a interés: https://www.pedowitzgroup.com/how-do-you-define-fit-vs.-engagement-scoring · https://clearbit.com/blog/2d-lead-scoring
- SPIN Selling: https://www.salesforce.com/blog/spin-selling/ · https://pipedrive.com/en/blog/spin-selling
- Criterios de salida por etapa: https://help.close.com/best-practices/build-a-sales-process/designing-your-sales-pipeline · https://monday.com/blog/crm-and-sales/sales-pipeline-stages/
- Velocidad de respuesta (HBR, 2011): https://scholarsarchive.byu.edu/facpub/9711 · https://vendasta.com/blog/lead-response-time
- Velocidad de ventas: https://www.salesforce.com/blog/sales/sales-velocity · https://blog.hubspot.com/sales/sales-velocity

**WhatsApp**
- Coexistencia con la app Business: https://developers.facebook.com/documentation/business-messaging/whatsapp/embedded-signup/onboarding-business-app-users
- Webhook de ecos (`smb_message_echoes`): https://developers.facebook.com/documentation/business-messaging/whatsapp/webhooks/reference/smb_message_echoes
- 360dialog, webhooks de coexistencia: https://docs.360dialog.com/docs/waba-basics/phone-numbers/coexistence/coexistence-webhooks
- Telnyx, coexistencia y ecos: https://developers.telnyx.com/docs/messaging/whatsapp/coexistence/webhooks · https://developers.telnyx.com/api-reference/callbacks/whatsapp-business-app-message-echo
- Modelo de precios de Meta: https://developers.facebook.com/documentation/business-messaging/whatsapp/pricing.md
- Cambio del 1-oct-2026 (mensajes no plantilla): https://developers.facebook.com/documentation/business-messaging/whatsapp/pricing/non-template-messages/
- Términos de WhatsApp: https://www.whatsapp.com/legal/terms-of-service

**Google**
- Apps no verificadas y tope de 100 usuarios: https://support.google.com/cloud/answer/7454865
- OAuth y vencimiento de tokens en modo Testing: https://developers.google.com/identity/protocols/oauth2
- Crear eventos con Meet: https://developers.google.com/workspace/calendar/api/guides/create-events
- Transcripciones de Meet por edición: https://support.google.com/meet/answer/12849897?hl=en

**Precios oficiales de los CRMs**
- HubSpot: https://www.hubspot.com/pricing/sales
- Pipedrive: https://www.pipedrive.com/en/pricing
- Bigin: https://www.bigin.com/pricing.html
- Attio: https://attio.com/pricing
- Lightfield: https://lightfield.com/pricing
- Kommo: https://www.kommo.com/pricing/
- folk: https://www.folk.app/pricing
- Close: https://www.close.com/pricing
- Twenty: https://twenty.com/pricing

**Reseñas de usuarios**
- G2: https://www.g2.com/products/hubspot-sales-hub/reviews · https://www.g2.com/products/pipedrive/reviews · https://g2.com/products/bigin-by-zoho-crm/reviews · https://g2.com/products/attio/reviews?page=2
- Capterra: https://www.capterra.com/p/132666/Pipedrive/reviews/ · https://www.capterra.com/p/132667/Close-io/reviews/ · https://www.capterra.com/p/120048/Kommo/reviews/ · https://capterra.com/p/251534/folk/reviews/ · https://www.capterra.com/p/204998/Bigin-by-Zoho-CRM/reviews?page=2

**Documentación de funciones**
- Pipedrive, deal rotting: https://support.pipedrive.com/en/article/the-rotting-feature
- Pipedrive, precios y add-ons: https://support.pipedrive.com/en/article/how-does-pricing-work-in-pipedrive
- Close, Inbox: https://help.close.com/docs/inbox
- folk, AI follow-ups: https://help.folk.app/en/articles/10304768-ai-follow-ups
- HubSpot, conectar bandeja de correo: https://knowledge.hubspot.com/connected-email/connect-your-inbox-to-hubspot
- Twenty, multi-pipeline: https://github.com/twentyhq/twenty/discussions/10631