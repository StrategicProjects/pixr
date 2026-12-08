#' @title Utility Functions for pixr
#' @description Helper functions for data transformation and validation
#' @name utils
#' @keywords internal
NULL

#' Get Available PIX API Endpoints
#'
#' @description
#' Returns information about all available endpoints in the BCB PIX Open Data API.
#'
#' @return A [tibble::tibble] with endpoint names, descriptions, parameters,
#'   and associated functions.
#'
#' @export
#'
#' @examples
#' pix_endpoints()
pix_endpoints <- function() {
  tibble::tribble(
    ~endpoint, ~parameter, ~param_format, ~function_name, ~description,
    "ChavesPix", "Data", "YYYY-MM-DD", "get_pix_keys()",
    "PIX keys stock by participant",
    
    "TransacoesPixPorMunicipio", "DataBase", "YYYYMM", "get_pix_transactions_by_municipality()",
    "PIX transactions by municipality",
    
    "EstatisticasTransacoesPix", "Database", "YYYYMM", "get_pix_transaction_stats()",
    "Transaction statistics with breakdowns",
    
    "EstatisticasFraudesPix", "Database", "YYYYMM", "get_pix_fraud_stats()",
    "Fraud statistics (MED)",

    "CnaePorteRecebedor", "Database", "YYYYMM", "get_pix_cnae_stats()",
    "Statistics by receiver CNAE section and company size",

    "PixUsuariosCadastradosDICT", NA_character_, NA_character_, "get_pix_dict_users()",
    "Monthly series of users registered in DICT"
  )
}

#' Get Column Information for a PIX Endpoint
#'
#' @description
#' Returns detailed information about the columns available for a specific endpoint.
#'
#' @param endpoint Character string specifying the endpoint. One of:
#'   "keys", "municipality", "stats", "fraud", "cnae", or "dict_users".
#'
#' @return A [tibble::tibble] with column names, types, and descriptions.
#'
#' @export
#'
#' @examples
#' pix_columns("keys")
#' pix_columns("municipality")
#' pix_columns("stats")
#' pix_columns("fraud")
#' pix_columns("cnae")
#' pix_columns("dict_users")
pix_columns <- function(endpoint = c("keys", "municipality", "stats", "fraud",
                                     "cnae", "dict_users")) {
  endpoint <- match.arg(endpoint)
  
  switch(endpoint,
    keys = tibble::tribble(
      ~column, ~type, ~description,
      "Data", "character", "Reference date (YYYY-MM-DD, last day of month)",
      "ISPB", "character", "8-digit code identifying the financial institution",
      "Nome", "character", "Name of the PIX participant (financial institution)",
      "NaturezaUsuario", "character", "User type: PF (Individual) or PJ (Legal Entity)",
      "TipoChave", "character", "Key type: CPF, CNPJ, Celular, e-mail, or Aleat\u00f3ria",
      "qtdChaves", "numeric", "Number of registered keys",
      "Segmento", "character", "Segment of the participant (financial institution type)"
    ),
    
    municipality = tibble::tribble(
      ~column, ~type, ~description,
      "AnoMes", "integer", "Reference year-month (YYYYMM format)",
      "Municipio_Ibge", "integer", "IBGE municipality code",
      "Municipio", "character", "Municipality name",
      "Estado_Ibge", "integer", "IBGE state code",
      "Estado", "character", "State name",
      "Sigla_Regiao", "character", "Region abbreviation (NE, SE, S, CO, N)",
      "Regiao", "character", "Region name",
      "VL_PagadorPF", "numeric", "Value paid by individuals (BRL)",
      "QT_PagadorPF", "numeric", "Count of transactions with individual payers",
      "VL_PagadorPJ", "numeric", "Value paid by legal entities (BRL)",
      "QT_PagadorPJ", "numeric", "Count of transactions with legal entity payers",
      "VL_RecebedorPF", "numeric", "Value received by individuals (BRL)",
      "QT_RecebedorPF", "numeric", "Count of transactions with individual receivers",
      "VL_RecebedorPJ", "numeric", "Value received by legal entities (BRL)",
      "QT_RecebedorPJ", "numeric", "Count of transactions with legal entity receivers",
      "QT_PES_PagadorPF", "numeric", "Distinct individual payers",
      "QT_PES_PagadorPJ", "numeric", "Distinct legal entity payers",
      "QT_PES_RecebedorPF", "numeric", "Distinct individual receivers",
      "QT_PES_RecebedorPJ", "numeric", "Distinct legal entity receivers"
    ),
    
    stats = tibble::tribble(
      ~column, ~type, ~description,
      "AnoMes", "integer", "Reference year-month (YYYYMM format)",
      "PAG_PFPJ", "character", "Payer type: PF (Individual) or PJ (Legal Entity)",
      "REC_PFPJ", "character", "Receiver type: PF or PJ",
      "PAG_REGIAO", "character", "Payer region (NORTE, NORDESTE, SUDESTE, SUL, CENTRO-OESTE)",
      "REC_REGIAO", "character", "Receiver region",
      "PAG_IDADE", "character", "Payer age group",
      "REC_IDADE", "character", "Receiver age group",
      "FORMAINICIACAO", "character", "Initiation method (DICT, QRDN, QRES, MANU, INIC)",
      "NATUREZA", "character", "Transaction nature (P2P, P2B, B2P, B2B, P2G, G2P)",
      "FINALIDADE", "character", "Transaction purpose (Pix, Pix Saque, Pix Troco)",
      "VALOR", "numeric", "Total transaction value (BRL)",
      "QUANTIDADE", "numeric", "Number of transactions"
    ),
    
    fraud = tibble::tribble(
      ~column, ~type, ~description,
      "AnoMes", "integer", "Reference year-month (YYYYMM format)",
      "QtdePixcontestados", "numeric", "Contested PIX transactions",
      "Qtdecontestacoesaceitas", "numeric", "Accepted contestations",
      "Qtdecontestacoesrejeitadas", "numeric", "Rejected contestations",
      "Qtdecontestacoesaceitasacada100mil", "numeric", "Accepted contestations per 100k transactions",
      "QtdeUsuarioscommarcacoesdefraude", "numeric", "Users with fraud markings",
      "QtdeChavesPixcommarcacoesdefraude", "numeric", "PIX keys with fraud markings",
      "ValorPixcontestadosaceitos", "numeric", "Value of accepted contested PIX (BRL)",
      "QuantidadedevolvidaintegralmentepormeiodoMED", "numeric", "Fully returned via MED (count)",
      "ValorPixdevolvidosintegralmente", "numeric", "Fully returned via MED (BRL)",
      "QuantidadedevolvidaparcialmentepormeiodoMED", "numeric", "Partially returned via MED (count)",
      "ValorPixdevolvidosparcialmente", "numeric", "Partially returned via MED (BRL)",
      "ValorPixresidualnaodevolvido", "numeric", "Residual value not returned (BRL)",
      "Quantidadedenaodevolvidossaldoinsuficiente", "numeric", "Not returned: insufficient balance (count)",
      "ValorPixnaodevolvidossaldoinsuficiente", "numeric", "Not returned: insufficient balance (BRL)",
      "Quantidadedenaodevolvidoscontaencerrada", "numeric", "Not returned: closed account (count)",
      "Valornaodevolvidoscontaencerrada", "numeric", "Not returned: closed account (BRL)",
      "Quantidadedenaodevolvidosmotivosdiversos", "numeric", "Not returned: other reasons (count)",
      "ValorPixnaodevolvidosmotivosdiversos", "numeric", "Not returned: other reasons (BRL)",
      "PercentualdeDevolucao", "numeric", "Return percentage",
      "QtdePixbloqueadoscautelarmenteeliberados", "numeric", "Precautionarily blocked and released (count)",
      "ValorPixbloqueadoscautelarmenteeliberados", "numeric", "Precautionarily blocked and released (BRL)",
      "QtdePixbloqueadoscautelarmenteedevolvidos", "numeric", "Precautionarily blocked and returned (count)",
      "ValorPixbloqueadoscautelarmenteedevolvidos", "numeric", "Precautionarily blocked and returned (BRL)"
    ),

    cnae = tibble::tribble(
      ~column, ~type, ~description,
      "AnoMes", "integer", "Reference year-month (YYYYMM format)",
      "tipopessoa", "character", "Receiver type: PF (Individual) or PJ (Legal Entity)",
      "formainic", "character", "Initiation method (DICT, QRDN, QRES, MANU, INIC)",
      "finalidade", "character", "Transaction purpose (Pix, Pix Saque, Pix Troco)",
      "porte", "character", "Company size (e.g., Microempresa)",
      "mei", "character", "Individual microentrepreneur flag (S/N)",
      "cnssecao", "character", "CNAE section of the receiver's economic activity",
      "mesmatit", "character", "Payer and receiver are the same person (S/N)",
      "naturezarel", "character", "Transaction nature (P2P, P2B, B2P, B2B, ...)",
      "qtpagador", "numeric", "Distinct payers",
      "qtrecebedor", "numeric", "Distinct receivers",
      "qtlanliq", "numeric", "Number of settled transactions",
      "vllanliq", "numeric", "Value of settled transactions (BRL)",
      "vlcompra", "numeric", "Purchase value (BRL, Pix Troco)",
      "vldinespec", "numeric", "Cash value (BRL, Pix Saque / Pix Troco)"
    ),

    dict_users = tibble::tribble(
      ~column, ~type, ~description,
      "DataGraficosPix", "Date", "Reference date (last day of month)",
      "qtdUsuariosPessoaFisica", "numeric", "Individual users (PF) registered in DICT",
      "qtdUsuariosPessoaJuridica", "numeric", "Legal entity users (PJ) registered in DICT",
      "qtdUsuariosCadastradosDICTTotal", "numeric", "Total users registered in DICT"
    )
  )
}

#' Convert Year-Month String to Date
#'
#' @description
#' Converts a year-month string in "YYYYMM" format to a Date object
#' (first day of the month).
#'
#' @param year_month Character vector of year-month strings in "YYYYMM" format.
#'
#' @return A Date vector.
#'
#' @export
#'
#' @examples
#' year_month_to_date("202312")
#' year_month_to_date(c("202301", "202302", "202303"))
year_month_to_date <- function(year_month) {
  if (is.null(year_month)) {
    return(NULL)
  }
  
  # Validate format
  invalid <- !grepl("^\\d{6}$", year_month)
  if (any(invalid)) {
    cli::cli_abort(c(
      "Invalid year_month format",
      "x" = "Invalid values: {.val {year_month[invalid]}}",
      "i" = "Expected format: YYYYMM (e.g., '202312' for December 2023)"
    ))
  }
  
  as.Date(paste0(year_month, "01"), format = "%Y%m%d")
}

#' Format Currency Value
#'
#' @description
#' Formats a numeric value as Brazilian Real (BRL) currency.
#'
#' @param x Numeric vector.
#' @param prefix Logical; if TRUE (default), includes "R$" prefix.
#' @param decimal_mark Character to use as decimal separator.
#' @param big_mark Character to use as thousands separator.
#'
#' @return A character vector with formatted currency values.
#'
#' @export
#'
#' @examples
#' format_brl(1234567.89)
#' format_brl(c(1000, 2000, 3000))
format_brl <- function(x,
                       prefix = TRUE,
                       decimal_mark = ",",
                       big_mark = ".") {
  formatted <- format(
    round(x, 2),
    big.mark = big_mark,
    decimal.mark = decimal_mark,
    scientific = FALSE,
    nsmall = 2
  )
  
  if (prefix) {
    paste0("R$ ", trimws(formatted))
  } else {
    trimws(formatted)
  }
}


#' Check API Connection
#'
#' @description
#' Tests the connection to all BCB PIX Open Data API endpoints.
#' Each endpoint is tested with a single record request (top=1).
#'
#' @return A tibble (invisibly) with columns:
#' \describe{
#'   \item{endpoint}{Name of the endpoint tested}
#'   \item{status}{Result: "OK" or error message}
#'   \item{time_seconds}{Time taken for the request in seconds}
#' }
#'
#' @export
#'
#' @examples
#' \dontrun{# It usually takes much longer than 5 seconds.
#' # Test all endpoints
#' pix_ping()
#'
#' # Capture results
#' results <- pix_ping()
#' print(results)
#' }
pix_ping <- function() {
  cli::cli_h2("Testing BCB PIX API Endpoints")
  
  # Define endpoints to test
  
  endpoints <- list(
    list(
      name = "ChavesPix",
      endpoint = "ChavesPix",
      params = list(Data = "2025-01-01")
    ),
    list(
      name = "TransacoesPixPorMunicipio",
      endpoint = "TransacoesPixPorMunicipio",
      params = list(DataBase = "202501")
    ),
    list(
      name = "EstatisticasTransacoesPix",
      endpoint = "EstatisticasTransacoesPix",
      params = list(Database = "202501")
    ),
    list(
      name = "EstatisticasFraudesPix",
      endpoint = "EstatisticasFraudesPix",
      params = list(Database = "202501")
    ),
    list(
      name = "CnaePorteRecebedor",
      endpoint = "CnaePorteRecebedor",
      params = list(Database = "202501")
    ),
    list(
      name = "PixUsuariosCadastradosDICT",
      endpoint = "PixUsuariosCadastradosDICT",
      params = NULL
    )
  )
  
  results <- list()
  
  for (ep in endpoints) {
    cli::cli_alert_info("Testing {ep$name}...")
    
    start_time <- Sys.time()
    
    status <- tryCatch({
      req <- pix_request(
        endpoint = ep$endpoint,
        params = ep$params,
        top = 1
      )
      resp <- httr2::req_perform(req)
      
      if (httr2::resp_status(resp) == 200) {
        "OK"
      } else {
        paste0("HTTP ", httr2::resp_status(resp))
      }
    }, error = function(e) {
      conditionMessage(e)
    })
    
    end_time <- Sys.time()
    elapsed <- as.numeric(difftime(end_time, start_time, units = "secs"))
    
    # Log result
    if (status == "OK") {
      cli::cli_alert_success("{ep$name}: {.val OK} ({round(elapsed, 2)}s)")
    } else {
      cli::cli_alert_danger("{ep$name}: {status} ({round(elapsed, 2)}s)")
    }
    
    results[[ep$name]] <- list(
      endpoint = ep$name,
      status = status,
      time_seconds = elapsed
    )
  }
  
  # Create summary tibble
  summary_df <- tibble::tibble(
    endpoint = sapply(results, `[[`, "endpoint"),
    status = sapply(results, `[[`, "status"),
    time_seconds = sapply(results, `[[`, "time_seconds")
  )
  
  total_time <- sum(summary_df$time_seconds)
  success_count <- sum(summary_df$status == "OK")
  
  cli::cli_rule()
  cli::cli_alert_info("Total time: {round(total_time, 2)}s")
  cli::cli_alert_info("Success: {success_count}/{nrow(summary_df)} endpoints")
  
  invisible(summary_df)
}

#' Get or Set API Request Timeout
#'
#' @description
#' Get or set the timeout for API requests. The default timeout is 120 seconds.
#' The BCB API can be slow for large queries, so a generous timeout is recommended.
#'
#' @param seconds Integer; timeout in seconds. If NULL, returns the current timeout.
#'
#' @return
#' - `pix_timeout()`: Returns the current timeout in seconds (invisibly when setting).
#' - When called with `seconds`, sets the timeout and returns the new value invisibly.
#'
#' @export
#'
#' @examples
#' # Get current timeout
#' pix_timeout()
#'
#' # Set timeout to 180 seconds (3 minutes)
#' pix_timeout(180)
#'
#' # Set timeout to 60 seconds
#' pix_timeout(60)
#'
#' # Reset to default (120 seconds)
#' pix_timeout(120)
pix_timeout <- function(seconds = NULL) {
  if (is.null(seconds)) {
    # Get current timeout
    timeout <- getOption("pixr.timeout", default = PIX_DEFAULT_TIMEOUT)
    return(timeout)
  }
  
 # Validate input
  if (!is.numeric(seconds) || length(seconds) != 1 || seconds <= 0) {
    cli::cli_abort(c(
      "Invalid timeout value",
      "x" = "Got: {.val {seconds}}",
      "i" = "Expected: a positive number (in seconds)"
    ))
  }
  
  # Set new timeout
  options(pixr.timeout = as.integer(seconds))
  
  cli::cli_alert_success("Timeout set to {seconds} seconds")
  
  invisible(seconds)
}

#' Get Raw Data from PIX API
#'
#' @description
#' Low-level function to fetch data from any PIX API endpoint with custom
#' parameters.
#'
#' @details
#' The query is sent as is. The API treats the date parameter of each
#' endpoint as a lower bound and returns the requested month and every later
#' one; add a filter such as `"AnoMes eq 202509"` to get a single month. The
#' `get_pix_*()` functions do this by default.
#'
#' @param endpoint Character string specifying the endpoint name.
#' @param params Named list of endpoint parameters. Each endpoint requires
#'   different parameters:
#'   - ChavesPix: `list(Data = "YYYY-MM-DD")`
#'   - TransacoesPixPorMunicipio: `list(DataBase = "YYYYMM")`
#'   - EstatisticasTransacoesPix: `list(Database = "YYYYMM")`
#'   - EstatisticasFraudesPix: `list(Database = "YYYYMM")`
#'   - CnaePorteRecebedor: `list(Database = "YYYYMM")`
#'   - PixUsuariosCadastradosDICT: no parameters (pass `NULL`)
#' @param filter OData filter expression as a character string.
#' @param select Character vector of columns to select.
#' @param orderby OData orderby expression as a character string.
#' @param top Integer; maximum number of records to return.
#' @param skip Integer; number of records to skip.
#' @param format Response format: "json" (default), "xml", "csv", or "html".
#' @param verbose Logical; if TRUE, prints progress messages.
#'
#' @return A [tibble::tibble] with the raw API response data.
#'
#' @export
#'
#' @examples
#' \dontrun{# It usually takes much longer than 5 seconds.
#' # Custom query for keys
#' pix_query(
#'   endpoint = "ChavesPix",
#'   params = list(Data = "2025-12-01"),
#'   top = 10
#' )
#'
#' # Custom query for transaction stats
#' pix_query(
#'   endpoint = "EstatisticasTransacoesPix",
#'   params = list(Database = "202509"),
#'   top = 10
#' )
#' }
pix_query <- function(endpoint,
                      params = NULL,
                      filter = NULL,
                      select = NULL,
                      orderby = NULL,
                      top = NULL,
                      skip = NULL,
                      format = "json",
                      verbose = TRUE) {
  
  if (verbose) {
    cli::cli_h2("Custom PIX API Query")
    cli::cli_alert_info("Endpoint: {endpoint}")
  }
  
  req <- pix_request(
    endpoint = endpoint,
    params = params,
    format = format,
    filter = filter,
    select = select,
    orderby = orderby,
    top = top,
    skip = skip
  )
  
  pix_perform(req, verbose = verbose)
}

#' Build PIX API URL (for debugging)
#'
#' @description
#' Builds and returns the URL that would be called by a PIX API function.
#' Useful for debugging and testing.
#'
#' @param endpoint Character string specifying the endpoint name.
#' @param params Named list of endpoint parameters. Each endpoint requires
#'   different parameters:
#'   - ChavesPix: `list(Data = "YYYY-MM-DD")`
#'   - TransacoesPixPorMunicipio: `list(DataBase = "YYYYMM")`
#'   - EstatisticasTransacoesPix: `list(Database = "YYYYMM")`
#'   - EstatisticasFraudesPix: `list(Database = "YYYYMM")`
#'   - CnaePorteRecebedor: `list(Database = "YYYYMM")`
#'   - PixUsuariosCadastradosDICT: no parameters (pass `NULL`)
#' @param filter OData filter expression as a character string.
#' @param select Character vector of columns to select.
#' @param orderby OData orderby expression (e.g., "Column asc" or "Column desc").
#' @param top Integer; maximum number of records to return.
#' @param skip Integer; number of records to skip.
#' @param format Response format: "json" (default), "xml", "csv", or "html".
#'
#' @return Character string with the full API URL.
#'
#' @export
#'
#' @examples
#' # See what URL would be called for each endpoint
#' pix_url("ChavesPix", params = list(Data = "2025-12-01"), top = 10)
#' pix_url("EstatisticasTransacoesPix", params = list(Database = "202509"), top = 10)
#' pix_url("TransacoesPixPorMunicipio", params = list(DataBase = "202512"), top = 10)
pix_url <- function(endpoint,
                    params = NULL,
                    filter = NULL,
                    select = NULL,
                    orderby = NULL,
                    top = NULL,
                    skip = NULL,
                    format = "json") {
  
  req <- pix_request(
    endpoint = endpoint,
    params = params,
    format = format,
    filter = filter,
    select = select,
    orderby = orderby,
    top = top,
    skip = skip
  )
  
  req$url
}
