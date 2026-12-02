## Qué es este proyecto
CRM interno de una empresa de software para gestionar todas sus ventas.
Objetivo principal: **ayudar a vender más**. Que ningún seguimiento se pierda, que siempre
esté clara la siguiente acción con cada cliente y que se aprovechen las ventas cruzadas.

### Líneas de negocio actuales
1. **Custom**: desarrollo de software a medida para empresas. Venta consultiva, ciclo largo.
   Pipeline: Lead → Calificado (llamada de diagnóstico) → Levantamiento de requerimientos →
   Propuesta enviada → Negociación → Ganado / Perdido.
   Datos clave: presupuesto del cliente, valor estimado, horas estimadas, fecha deseada,
   tomadores de decisión, documento de propuesta, motivo de ganado/perdido.
2. **Bleepy**: marketing por suscripción. Plataforma donde una empresa gestiona todo su
   marketing: estrategia, parrilla de contenido con cronograma, creador que produce y publicación.
   Pipeline: Lead → Contactado → Demo / Diagnóstico de marketing → Propuesta de plan →
   Ganado (suscrito) / Perdido.
   Datos clave: plan, precio mensual, frecuencia de facturación, redes sociales a gestionar,
   fecha de inicio.
   Después de la venta: suscripción con estado (activa, en riesgo, cancelada), fecha de
   renovación, historial de cambios de plan.

Estamos explorando nuevos productos, así que el sistema debe soportar nuevas líneas de negocio
sin cambiar código.

### Reglas de dominio
- **Líneas de negocio, pipelines y etapas son datos en la base de datos**, configurables desde
  la UI. Nunca enums hardcodeados. Cada etapa tiene orden y probabilidad de cierre (%).
- Una empresa puede tener oportunidades en varias líneas de negocio a la vez.
- Tipos de oportunidad: `project` (valor único) y `subscription` (valor mensual recurrente).
  Las métricas los tratan por separado: no se suma MRR con valor de proyecto.
- Toda oportunidad tiene: línea de negocio, etapa, responsable, valor, fecha estimada de cierre,
  origen del lead y **próxima acción con fecha**. Una oportunidad abierta sin próxima acción
  es una alerta.
- Origen del lead obligatorio (referido, Instagram, LinkedIn, web, evento, prospección, otro),
  para saber qué canal trae ventas.
- Al marcar Perdido se exige motivo (precio, timing, competencia, sin respuesta, otro).
- Moneda: COP
- Usuarios: Founders de LIIOT, todos vemos lo mismo pero si se hace un cambio se añade un leed, debe haber una trazabilidad

### Métricas que importan
- Custom: valor del pipeline (total y ponderado por probabilidad), tasa de cierre,
  ticket promedio, días promedio hasta cerrar.
- Bleepy: MRR total, MRR nuevo del mes, cancelaciones (churn), conversión demo → cliente.
- General: ventas por origen del lead, oportunidades sin actividad en más de N días,
  clientes de una línea que son candidatos a la otra.

