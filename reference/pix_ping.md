# Check API Connection

Tests the connection to all BCB PIX Open Data API endpoints. Each
endpoint is tested with a single record request (top=1).

## Usage

``` r
pix_ping()
```

## Value

A tibble (invisibly) with columns:

- endpoint:

  Name of the endpoint tested

- status:

  Result: "OK" or error message

- time_seconds:

  Time taken for the request in seconds

## Examples

``` r
if (FALSE) # It usually takes much longer than 5 seconds.
# Test all endpoints
pix_ping()

# Capture results
results <- pix_ping()
#> 
#> ── Testing BCB PIX API Endpoints ──
#> 
#> ℹ Testing ChavesPix...
#> ✔ ChavesPix: "OK" (0.21s)
#> ℹ Testing TransacoesPixPorMunicipio...
#> ✔ TransacoesPixPorMunicipio: "OK" (13.66s)
#> ℹ Testing EstatisticasTransacoesPix...
#> ✖ EstatisticasTransacoesPix: Failed to perform HTTP request. Caused by error in `curl::curl_fetch_memory()`: ! Timeout was reached [olinda.bcb.gov.br]: Operation timed out after 120001 milliseconds with 0 bytes received (120.02s)
#> ℹ Testing EstatisticasFraudesPix...
#> ✔ EstatisticasFraudesPix: "OK" (5.28s)
#> ℹ Testing CnaePorteRecebedor...
#> ✔ CnaePorteRecebedor: "OK" (0.71s)
#> ℹ Testing PixUsuariosCadastradosDICT...
#> ✔ PixUsuariosCadastradosDICT: "OK" (0.21s)
#> ────────────────────────────────────────────────────────────────────────────────
#> ℹ Total time: 140.1s
#> ℹ Success: 5/6 endpoints
print(results)
#> # A tibble: 6 × 3
#>   endpoint                   status                                 time_seconds
#>   <chr>                      <chr>                                         <dbl>
#> 1 ChavesPix                  "OK"                                          0.209
#> 2 TransacoesPixPorMunicipio  "OK"                                         13.7  
#> 3 EstatisticasTransacoesPix  "Failed to perform HTTP request.\n\u0…      120.   
#> 4 EstatisticasFraudesPix     "OK"                                          5.28 
#> 5 CnaePorteRecebedor         "OK"                                          0.706
#> 6 PixUsuariosCadastradosDICT "OK"                                          0.209
 # \dontrun{}
```
