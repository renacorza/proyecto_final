Proyecto final Fundamentos de programación

Renato Cortez Zapata y Constanza Pinilla Concha

## Pregunta

¿Cómo varía el peso bruto de las exportaciones chilenas según la vía de transporte
y el país de destino, considerando el tipo de carga exportada, entre enero y 
octubre de 2026?

## Datos

FUENTE:                Servicio Nacional de aduanas, Chile.

Población:             Totalidad de los registros de exportación realizados desde 
                       Chile con información en peso bruto, vía de transporte, 
                       país de destino y tipo de carga.

Período:               De enero a octubre de 2026.

ARCHIVO:               salida_da_10_2026.csv

ENLACE:                https://www.aduana.cl/aduana/site/docs/20241112/20241112153724/salida_da_10_2026.csv

FECHA DE DESCARGA:     Noviembre 2026.

UNIDAD DE OBSERVACIÓN: Cada registro individual de exportación por ítem arancelario. 

## Cómo correrlo

Abrir `proyecto_final.Rproj` ejecutar `scripts/01_limpiar.R`, 
luego `scripts/02_describir.R` y por último `scripts/03_modelar.do`.

## Estructura del proyecto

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

# Autores

Renato Cortez & Constanza Pinilla — Diciembre 2026

## Declaración de autoría y uso de IA
- Herramienta utilizada: Gemini Plus y Chat GPT
- Para qué la usé:
- Qué hice yo: 
- Verificación: Confirmo que entiendo y puedo explicar todo lo que entrego.
