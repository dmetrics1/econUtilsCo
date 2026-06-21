# Indicadores del mercado laboral segun la metodologia del DANE / OIT.
#
# Las funciones reciben agregados (conteos, idealmente ya expandidos por el
# factor de expansion) y devuelven las tasas en porcentaje.
#
# PET = Poblacion en Edad de Trabajar; PEA = Poblacion Economicamente Activa
# (ocupados + desocupados).

.tasa <- function(numerador, denominador) {
  if (denominador == 0) {
    return(NA_real_)
  }
  numerador / denominador * 100
}

#' Tasa de Desempleo (TD)
#'
#' TD = Desocupados / PEA * 100.
#'
#' @param desocupados Numero de personas desocupadas.
#' @param pea Poblacion Economicamente Activa (ocupados + desocupados).
#' @return La tasa en porcentaje, o \code{NA_real_} si la PEA es 0.
#' @export
#'
#' @examples
#' tasa_desempleo(desocupados = 10, pea = 100)  # 10
tasa_desempleo <- function(desocupados, pea) {
  .tasa(desocupados, pea)
}

#' Tasa de Ocupacion (TO)
#'
#' TO = Ocupados / PET * 100.
#'
#' @param ocupados Numero de personas ocupadas.
#' @param pet Poblacion en Edad de Trabajar.
#' @return La tasa en porcentaje, o \code{NA_real_} si la PET es 0.
#' @export
#'
#' @examples
#' tasa_ocupacion(ocupados = 90, pet = 200)  # 45
tasa_ocupacion <- function(ocupados, pet) {
  .tasa(ocupados, pet)
}

#' Tasa Global de Participacion (TGP)
#'
#' TGP = PEA / PET * 100.
#'
#' @param pea Poblacion Economicamente Activa.
#' @param pet Poblacion en Edad de Trabajar.
#' @return La tasa en porcentaje, o \code{NA_real_} si la PET es 0.
#' @export
#'
#' @examples
#' tasa_global_participacion(pea = 100, pet = 200)  # 50
tasa_global_participacion <- function(pea, pet) {
  .tasa(pea, pet)
}

#' @rdname tasa_desempleo
#' @export
td <- tasa_desempleo

#' @rdname tasa_ocupacion
#' @export
to <- tasa_ocupacion

#' @rdname tasa_global_participacion
#' @export
tgp <- tasa_global_participacion
