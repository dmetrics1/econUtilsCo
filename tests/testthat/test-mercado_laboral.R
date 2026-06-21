test_that("tasa de desempleo", {
  expect_equal(tasa_desempleo(desocupados = 10, pea = 100), 10)
})

test_that("tasa de ocupacion", {
  expect_equal(tasa_ocupacion(ocupados = 90, pet = 200), 45)
})

test_that("tasa global de participacion", {
  expect_equal(tasa_global_participacion(pea = 100, pet = 200), 50)
})

test_that("los alias cortos equivalen", {
  expect_equal(td(10, 100), tasa_desempleo(10, 100))
  expect_equal(to(90, 200), tasa_ocupacion(90, 200))
  expect_equal(tgp(100, 200), tasa_global_participacion(100, 200))
})

test_that("denominador cero devuelve NA", {
  expect_true(is.na(tasa_desempleo(10, 0)))
  expect_true(is.na(tasa_ocupacion(90, 0)))
  expect_true(is.na(tasa_global_participacion(100, 0)))
})

test_that("relacion coherente TGP >= TO", {
  ocupados <- 90
  desocupados <- 10
  pet <- 200
  pea <- ocupados + desocupados
  expect_gte(tgp(pea, pet), to(ocupados, pet))
})
