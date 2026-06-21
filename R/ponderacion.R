#' Cuantil ponderado por factor de expansion
#'
#' Calcula el cuantil \code{q} (entre 0 y 1) de \code{values} ponderando cada
#' observacion por su peso en \code{weights}, por acumulacion de pesos. Es el
#' metodo estandar para estimar percentiles en muestras con factor de
#' expansion (FEX) del DANE.
#'
#' @param values Vector numerico de valores (p. ej., ingresos).
#' @param weights Vector numerico de pesos muestrales (FEX). Misma longitud que \code{values}.
#' @param q Cuantil deseado en \[0, 1] (0.5 = mediana).
#'
#' @return El cuantil ponderado, o \code{NA_real_} si no hay observaciones validas.
#' @export
#'
#' @examples
#' cuantil_ponderado(c(1, 2, 3, 4, 5), c(1, 1, 1, 1, 1), 0.5)  # 3
cuantil_ponderado <- function(values, weights, q) {
  if (length(values) != length(weights)) {
    stop("`values` y `weights` deben tener la misma longitud.")
  }
  if (q < 0 || q > 1) {
    stop("`q` debe estar entre 0 y 1.")
  }
  ok <- is.finite(values) & is.finite(weights) & weights > 0
  v <- values[ok]
  w <- weights[ok]
  if (length(v) == 0) {
    return(NA_real_)
  }
  ord <- order(v)
  w_cum <- cumsum(w[ord])
  as.numeric(v[ord][w_cum >= w_cum[length(w_cum)] * q][1])
}

#' Mediana ponderada
#'
#' Mediana ponderada por factor de expansion (cuantil 0.5).
#'
#' @inheritParams cuantil_ponderado
#' @return La mediana ponderada, o \code{NA_real_} si no hay datos validos.
#' @export
#'
#' @examples
#' mediana_ponderada(c(1, 10), c(1, 1000))  # 10
mediana_ponderada <- function(values, weights) {
  cuantil_ponderado(values, weights, 0.5)
}

#' Media (promedio) ponderada
#'
#' Promedio ponderado: \code{sum(v * w) / sum(w)}, descartando valores no
#' finitos y pesos menores o iguales a cero.
#'
#' @inheritParams cuantil_ponderado
#' @return El promedio ponderado, o \code{NA_real_} si no hay datos validos.
#' @export
#'
#' @examples
#' media_ponderada(c(10, 20), c(1, 3))  # 17.5
media_ponderada <- function(values, weights) {
  if (length(values) != length(weights)) {
    stop("`values` y `weights` deben tener la misma longitud.")
  }
  ok <- is.finite(values) & is.finite(weights) & weights > 0
  v <- values[ok]
  w <- weights[ok]
  if (length(v) == 0) {
    return(NA_real_)
  }
  sum(v * w) / sum(w)
}
