Proyecto final Fundamentos de programación

## Pregunta

¿Cómo varía el peso bruto de las exportaciones chilenas según la vía de transporte
y el país de destino, considerando el tipo de carga exportada, entre enero y 
octubre de 2026?

## Datos

FUENTE:                Servicio Nacional de aduanas, Chile.

POBLACIÓN:             Totalidad de los registros de exportación realizados desde 
                       Chile con información en peso bruto, vía de transporte, 
                       país de destino y tipo de carga.

PERÍODO:               De enero a octubre de 2026.

ARCHIVO:               salida_da_10_2026.csv

ENLACE:                https://www.aduana.cl/aduana/site/docs/20241112/20241112153724/salida_da_10_2026.csv

FECHA DE DESCARGA:     Noviembre 2026.

UNIDAD DE OBSERVACIÓN: Cada registro individual de exportación por ítem arancelario. 

## Cómo correrlo

Abrir `proyecto_final.Rproj`, ejecutar `scripts/01_limpiar.R`, 
luego `scripts/02_describir.R` y por último, desde la carpeta scripts, abrir
`scripts/03_modelar.do`.

Elegimos usar R para limpiar la base de datos porque lo consideramos más intuitivo
y tenemos más práctica, también para la creación de figuras por su nivel de 
personalización. Usamos STATA para la modelación y la creación de la tabla, ya que
el software está especializado en el análisis de datos.

## Estructura del proyecto

```
proyecto_final/
├── data/
│    ├── raw/ 
│    └── processed/
├── scripts/
│    ├── 01_limpiar.R 
│    ├── 02_describir.R
│    └── 03_modelar.do
├── output/
│    ├── figuras/
│    └── tablas/
├── informe.zip
├── informe.pdf
├── proyecto_final.Rproj
├── presentacion.qmd 
└── README.md
```
# Autores

Renato Cortez & Constanza Pinilla — Diciembre 2026

## Declaración de autoría y uso de IA
- Herramienta utilizada: Gemini Plus y Chat GPT
- Para qué la usamos:
Ordenar el código para mejor comprensión
Consultas sobre el código de STATA
Embellecer el informe en Latex
Ayuda para hacer el css
Asesoría en la creación de tabla en Quarto
- Qué hicmos: Probamos las sugerencias entendiendo lo que nos daba, sin depender
exclusivamente de las respuestas de la IA. 
- Verificación: Confirmo que entiendo y puedo explicar todo lo que entrego.
