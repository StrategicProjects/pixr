test_that("add_period_filter adds the period clause", {
  expect_equal(
    pixr:::add_period_filter(NULL, "AnoMes", "202509"),
    "AnoMes eq 202509"
  )
  expect_equal(
    pixr:::add_period_filter("", "AnoMes", "202509"),
    "AnoMes eq 202509"
  )
  expect_equal(
    pixr:::add_period_filter("NATUREZA eq 'P2P'", "AnoMes", "202509"),
    "(NATUREZA eq 'P2P') and AnoMes eq 202509"
  )
  expect_equal(
    pixr:::add_period_filter(
      "mei eq 'S' or porte eq 'Microempresa'", "AnoMes", "202506"
    ),
    "(mei eq 'S' or porte eq 'Microempresa') and AnoMes eq 202506"
  )
})

test_that("add_period_filter respects single_month = FALSE", {
  expect_null(pixr:::add_period_filter(NULL, "AnoMes", "202509", FALSE))
  expect_equal(
    pixr:::add_period_filter("mei eq 'S'", "AnoMes", "202509", FALSE),
    "mei eq 'S'"
  )
})

test_that("add_period_filter keeps filters that already use the period column", {
  expect_equal(
    pixr:::add_period_filter("AnoMes ge 202501", "AnoMes", "202509"),
    "AnoMes ge 202501"
  )
  expect_equal(
    pixr:::add_period_filter("Data eq 2025-11-30", "Data", "2025-12-31"),
    "Data eq 2025-11-30"
  )
  # A column that merely contains the name is not a match
  expect_equal(
    pixr:::add_period_filter("DataBase eq 1", "Data", "2025-12-31"),
    "(DataBase eq 1) and Data eq 2025-12-31"
  )
})

test_that("add_period_filter rejects invalid single_month", {
  expect_error(
    pixr:::add_period_filter(NULL, "AnoMes", "202509", "yes"),
    "single_month"
  )
  expect_error(
    pixr:::add_period_filter(NULL, "AnoMes", "202509", NA),
    "single_month"
  )
})

test_that("month_end returns the last day of the month", {
  expect_equal(pixr:::month_end("2025-12-01"), "2025-12-31")
  expect_equal(pixr:::month_end("2025-12-31"), "2025-12-31")
  expect_equal(pixr:::month_end("2024-02-10"), "2024-02-29")
  expect_equal(pixr:::month_end("2025-02-10"), "2025-02-28")
  expect_error(pixr:::month_end("2025-13-01"), "Invalid date")
})

test_that("the period filter is sent in the request URL", {
  url <- pix_url(
    "EstatisticasTransacoesPix",
    params = list(Database = "202509"),
    filter = pixr:::add_period_filter("NATUREZA eq 'P2P'", "AnoMes", "202509")
  )
  expect_match(
    url, "$filter=(NATUREZA%20eq%20'P2P')%20and%20AnoMes%20eq%20202509",
    fixed = TRUE
  )
})

test_that("pix_columns('keys') documents Segmento", {
  expect_true("Segmento" %in% pix_columns("keys")$column)
})
