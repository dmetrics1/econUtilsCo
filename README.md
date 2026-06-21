# econUtilsCo

### Utilidades de econometría aplicada para microdatos del DANE — estadística ponderada e indicadores del mercado laboral, en R.

[![R](https://img.shields.io/badge/R-4.0+-276DC3?style=flat-square&logo=r&logoColor=white)](https://www.r-project.org/)
[![R-CMD-check](https://img.shields.io/github/actions/workflow/status/dmetrics1/econUtilsCo/R-CMD-check.yaml?style=flat-square&label=R-CMD-check&color=10B981)](https://github.com/dmetrics1/econUtilsCo/actions)
[![License](https://img.shields.io/github/license/dmetrics1/econUtilsCo?style=flat-square&color=06B6D4)](LICENSE.md)

Versión en **R** del paquete [`econ-utils-co`](https://github.com/dmetrics1/econ-utils-co) (Python). Reúne la lógica que se repite en todo análisis de microdatos de encuestas colombianas: **estimaciones ponderadas por el factor de expansión (FEX)** e **indicadores del mercado laboral** según la metodología oficial DANE / OIT.

Pensado para usarse directamente en proyectos de R/Shiny/Quarto (como la app GEIH) sin reescribir las mismas funciones en cada uno.

## 📦 Instalación

```r
# install.packages("remotes")
remotes::install_github("dmetrics1/econUtilsCo")
```

## 🚀 Uso

```r
library(econUtilsCo)

# --- Estadística ponderada por factor de expansión ---
ingresos <- c(800000, 1200000, 2500000, 900000)
fex      <- c(120,     340,     15,      500)

mediana_ponderada(ingresos, fex)        # mediana de ingresos expandida
media_ponderada(ingresos, fex)          # promedio ponderado
cuantil_ponderado(ingresos, fex, 0.9)   # percentil 90

# --- Indicadores del mercado laboral (DANE/OIT) ---
tasa_desempleo(desocupados = 10, pea = 100)       # TD = 10
tasa_ocupacion(ocupados = 90, pet = 200)          # TO = 45
tasa_global_participacion(pea = 100, pet = 200)   # TGP = 50

# Alias cortos
td(10, 100)    # 10
to(90, 200)    # 45
tgp(100, 200)  # 50
```

## 📚 Funciones

**Estadística ponderada** (`R/ponderacion.R`)
| Función | Descripción |
|---|---|
| `cuantil_ponderado(values, weights, q)` | Cuantil `q` (0–1) ponderado por acumulación de pesos |
| `mediana_ponderada(values, weights)` | Mediana ponderada (cuantil 0.5) |
| `media_ponderada(values, weights)` | Promedio ponderado `sum(v*w)/sum(w)` |

**Mercado laboral** (`R/mercado_laboral.R`)
| Función | Alias | Fórmula |
|---|---|---|
| `tasa_desempleo(desocupados, pea)` | `td` | Desocupados / PEA × 100 |
| `tasa_ocupacion(ocupados, pet)` | `to` | Ocupados / PET × 100 |
| `tasa_global_participacion(pea, pet)` | `tgp` | PEA / PET × 100 |

> **PET** = Población en Edad de Trabajar · **PEA** = Población Económicamente Activa (ocupados + desocupados).

## 🧪 Desarrollo

```r
# install.packages(c("devtools", "testthat"))
devtools::load_all()    # carga el paquete
devtools::test()        # corre los 15 tests
devtools::check()       # R CMD check completo
```

## 📄 Licencia

MIT — ver [`LICENSE.md`](LICENSE.md).

## 👤 Autor

**Daniel Molina Barrios** — Economista & Data Scientist · Santa Marta, Colombia

[![GitHub](https://img.shields.io/badge/GitHub-2563EB?style=flat-square&logo=github&logoColor=white)](https://github.com/dmetrics1)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-7C3AED?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/daniel-molina-b76a4323b/)
