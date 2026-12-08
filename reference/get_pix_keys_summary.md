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
  This parameter is **required**. Data is returned for the last day of
  the month containing it.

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
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/ChavesPix(Data=@Data)?$format=json&@Data='2025-12-01'&$filter=Data%20eq%202025-12-31
#> ✔ Retrieved 6250 records
#> ✔ Returning top 20 institutions
#> # A tibble: 20 × 6
#>    Nome                             ISPB  total_keys pf_keys pj_keys n_key_types
#>    <chr>                            <chr>      <dbl>   <dbl>   <dbl>       <int>
#>  1 NU PAGAMENTOS - IP               1823…  177890202  1.68e8 9847472           5
#>  2 CAIXA ECONOMICA FEDERAL          0036…  125018141  1.23e8 1609487           5
#>  3 PICPAY                           2289…   92433894  9.21e7  295677           5
#>  4 MERCADO PAGO IP LTDA.            1057…   61700653  6.04e7 1340589           5
#>  5 BCO BRADESCO S.A.                6074…   56439659  5.41e7 2346052           5
#>  6 BANCO INTER                      0041…   51348818  4.89e7 2442852           5
#>  7 ITAÚ UNIBANCO S.A.               6070…   47592176  4.48e7 2778719           5
#>  8 PAGSEGURO INTERNET IP S.A.       0856…   39769897  3.67e7 3111699           5
#>  9 BCO SANTANDER (BRASIL) S.A.      9040…   39185726  3.69e7 2320596           5
#> 10 BCO DO BRASIL S.A.               0000…   34136393  3.23e7 1844520           5
#> 11 BCO C6 S.A.                      3187…   24126623  2.14e7 2691667           5
#> 12 NEON PAGAMENTOS S.A. IP          2085…   20898097  2.05e7  423566           5
#> 13 99PAY IP S.A.                    2431…   18526646  1.85e7      12           5
#> 14 BANCO PAN                        5928…   12311865  1.23e7      13           5
#> 15 CLOUDWALK IP S.A.                1818…   12050107  1.04e7 1656875           5
#> 16 WILL FINANCEIRA S.A.CFI - EM LI… 2386…   10962450  1.10e7       1           4
#> 17 STONE IP S.A.                    1650…    8012748  5.97e6 2038064           5
#> 18 RECARGAPAY IP LTDA.              1127…    7348572  7.18e6  164451           5
#> 19 BCO DO NORDESTE DO BRASIL S.A.   0723…    4472358  4.37e6  102369           5
#> 20 BCO XP S.A.                      3326…    3469142  3.44e6   28874           5

# Get top 10 institutions
get_pix_keys_summary(date = "2025-12-01", n_top = 10)
#> 
#> ── Fetching PIX Keys Summary ──
#> 
#> ── Fetching PIX Keys Stock Data ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/ChavesPix(Data=@Data)?$format=json&@Data='2025-12-01'&$filter=Data%20eq%202025-12-31
#> ✔ Retrieved 6250 records
#> ✔ Returning top 10 institutions
#> # A tibble: 10 × 6
#>    Nome                        ISPB     total_keys   pf_keys pj_keys n_key_types
#>    <chr>                       <chr>         <dbl>     <dbl>   <dbl>       <int>
#>  1 NU PAGAMENTOS - IP          18236120  177890202 168042730 9847472           5
#>  2 CAIXA ECONOMICA FEDERAL     00360305  125018141 123408654 1609487           5
#>  3 PICPAY                      22896431   92433894  92138217  295677           5
#>  4 MERCADO PAGO IP LTDA.       10573521   61700653  60360064 1340589           5
#>  5 BCO BRADESCO S.A.           60746948   56439659  54093607 2346052           5
#>  6 BANCO INTER                 00416968   51348818  48905966 2442852           5
#>  7 ITAÚ UNIBANCO S.A.          60701190   47592176  44813457 2778719           5
#>  8 PAGSEGURO INTERNET IP S.A.  08561701   39769897  36658198 3111699           5
#>  9 BCO SANTANDER (BRASIL) S.A. 90400888   39185726  36865130 2320596           5
#> 10 BCO DO BRASIL S.A.          00000000   34136393  32291873 1844520           5
```
