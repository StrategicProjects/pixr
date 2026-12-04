# Get PIX Keys Summary by Institution

Retrieves PIX keys data and returns a summary showing total keys by
institution, sorted by total keys.

## Usage

``` r
get_pix_keys_summary(date, n_top = 20, verbose = TRUE)
```

## Arguments

- date:

  Character string in "YYYY-MM-DD" format specifying the reference date.
  This parameter is **required**. The API returns data for the last day
  of the specified month.

- n_top:

  Integer; number of top institutions to return. Default is 20.

- verbose:

  Logical; if TRUE (default), prints progress messages.

## Value

A [tibble::tibble](https://tibble.tidyverse.org/reference/tibble.html)
with summary data by institution.

## Examples

``` r
# It usually takes much longer than 5 seconds.
# Get top 20 institutions by total keys
get_pix_keys_summary(date = "2025-12-01")
#> 
#> ── Fetching PIX Keys Summary ──
#> 
#> ── Fetching PIX Keys Stock Data ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/ChavesPix(Data=@Data)?$format=json&@Data='2025-12-01'
#> ✔ Retrieved 73429 records
#> ✔ Returning top 20 institutions
#> # A tibble: 20 × 6
#>    Nome                             ISPB  total_keys pf_keys pj_keys n_key_types
#>    <chr>                            <chr>      <dbl>   <dbl>   <dbl>       <int>
#>  1 NU PAGAMENTOS - IP               1823… 2204214146  2.07e9  1.35e8           5
#>  2 CAIXA ECONOMICA FEDERAL          0036… 1550580460  1.53e9  1.90e7           5
#>  3 PICPAY                           2289… 1177508938  1.17e9  7.59e6           5
#>  4 MERCADO PAGO IP LTDA.            1057…  878654526  8.59e8  1.98e7           5
#>  5 BCO BRADESCO S.A.                6074…  689571816  6.61e8  2.85e7           5
#>  6 BANCO INTER                      0041…  681215139  6.48e8  3.33e7           5
#>  7 ITAÚ UNIBANCO S.A.               6070…  605440523  5.69e8  3.64e7           5
#>  8 BCO SANTANDER (BRASIL) S.A.      9040…  491800302  4.63e8  2.85e7           5
#>  9 PAGSEGURO INTERNET IP S.A.       0856…  478681968  4.39e8  3.93e7           5
#> 10 BCO DO BRASIL S.A.               0000…  433576399  4.11e8  2.26e7           5
#> 11 BCO C6 S.A.                      3187…  313679999  2.76e8  3.78e7           5
#> 12 NEON PAGAMENTOS S.A. IP          2085…  266524206  2.65e8  1.91e6           5
#> 13 99PAY IP S.A.                    2431…  242824322  2.43e8  1.99e2           5
#> 14 CLOUDWALK IP S.A.                1818…  164869994  1.43e8  2.23e7           5
#> 15 BANCO PAN                        5928…  151343794  1.51e8  1.65e2           5
#> 16 STONE IP S.A.                    1650…  104771712  7.64e7  2.84e7           5
#> 17 RECARGAPAY IP LTDA.              1127…   99547972  9.74e7  2.16e6           5
#> 18 WILL FINANCEIRA S.A.CFI - EM LI… 2386…   82435396  8.24e7  1.2 e1           4
#> 19 BCO DO NORDESTE DO BRASIL S.A.   0723…   55161299  5.39e7  1.30e6           5
#> 20 BCO XP S.A.                      3326…   47333336  4.68e7  5.73e5           5

# Get top 10 institutions
get_pix_keys_summary(date = "2025-12-01", n_top = 10)
#> 
#> ── Fetching PIX Keys Summary ──
#> 
#> ── Fetching PIX Keys Stock Data ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/ChavesPix(Data=@Data)?$format=json&@Data='2025-12-01'
#> ✔ Retrieved 73429 records
#> ✔ Returning top 10 institutions
#> # A tibble: 10 × 6
#>    Nome                        ISPB     total_keys   pf_keys pj_keys n_key_types
#>    <chr>                       <chr>         <dbl>     <dbl>   <dbl>       <int>
#>  1 NU PAGAMENTOS - IP          18236120 2204214146    2.07e9  1.35e8           5
#>  2 CAIXA ECONOMICA FEDERAL     00360305 1550580460    1.53e9  1.90e7           5
#>  3 PICPAY                      22896431 1177508938    1.17e9  7.59e6           5
#>  4 MERCADO PAGO IP LTDA.       10573521  878654526    8.59e8  1.98e7           5
#>  5 BCO BRADESCO S.A.           60746948  689571816    6.61e8  2.85e7           5
#>  6 BANCO INTER                 00416968  681215139    6.48e8  3.33e7           5
#>  7 ITAÚ UNIBANCO S.A.          60701190  605440523    5.69e8  3.64e7           5
#>  8 BCO SANTANDER (BRASIL) S.A. 90400888  491800302    4.63e8  2.85e7           5
#>  9 PAGSEGURO INTERNET IP S.A.  08561701  478681968    4.39e8  3.93e7           5
#> 10 BCO DO BRASIL S.A.          00000000  433576399    4.11e8  2.26e7           5
```
