test_that("mediana ponderada con pesos iguales", {
  expect_equal(mediana_ponderada(c(1, 2, 3, 4, 5), c(1, 1, 1, 1, 1)), 3)
})

test_that("mediana ponderada con peso concentrado se arrastra", {
  expect_equal(mediana_ponderada(c(1, 10), c(1, 1000)), 10)
})

test_that("mediana ponderada con todo NA devuelve NA", {
  expect_true(is.na(mediana_ponderada(c(NA, NA), c(1, 1))))
})

test_that("media ponderada", {
  expect_equal(media_ponderada(c(10, 20), c(1, 3)), 17.5)
})

test_that("media ponderada ignora pesos cero y NA", {
  expect_equal(media_ponderada(c(10, 20, 999), c(1, 3, 0)), 17.5)
  expect_equal(media_ponderada(c(10, 20, NA), c(1, 3, 5)), 17.5)
})

test_that("media ponderada vacia es NA", {
  expect_true(is.na(media_ponderada(numeric(0), numeric(0))))
})

test_that("cuantil en los extremos", {
  v <- c(1, 2, 3, 4, 5)
  w <- c(1, 1, 1, 1, 1)
  expect_equal(cuantil_ponderado(v, w, 0), 1)
  expect_equal(cuantil_ponderado(v, w, 1), 5)
})

test_that("cuantil 0.5 equivale a la mediana", {
  v <- c(3, 1, 4, 1, 5, 9, 2)
  w <- rep(1, length(v))
  expect_equal(cuantil_ponderado(v, w, 0.5), mediana_ponderada(v, w))
})

test_that("errores de validacion", {
  expect_error(cuantil_ponderado(c(1, 2), c(1, 1), 1.5))
  expect_error(mediana_ponderada(c(1, 2, 3), c(1, 1)))
})
