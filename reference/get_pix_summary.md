# Get PIX Transaction Summary

Retrieves transaction statistics and aggregates them by specified
grouping variables. This is a convenience function that fetches data and
performs common aggregations.

## Usage

``` r
get_pix_summary(database, group_by = "NATUREZA", verbose = TRUE)
```

## Arguments

- database:

  Character string in "YYYYMM" format specifying which month's data to
  retrieve. This parameter is **required**.

- group_by:

  Character vector of columns to group by. Common choices: "NATUREZA",
  "PAG_REGIAO", "REC_REGIAO", "FORMAINICIACAO".

- verbose:

  Logical; if TRUE (default), prints progress messages.

## Value

A [tibble::tibble](https://tibble.tidyverse.org/reference/tibble.html)
with aggregated transaction statistics.

## Examples

``` r
# It usually takes much longer than 5 seconds.
# Summary by transaction nature
get_pix_summary(database = "202509", group_by = "NATUREZA")
#> 
#> ── Fetching PIX Transaction Summary ──
#> 
#> ── Fetching PIX Transaction Statistics ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/EstatisticasTransacoesPix(Database=@Database)?$format=json&@Database='202509'
#> ✔ Retrieved 217164 records
#> ✔ Aggregated into 10 groups
#> # A tibble: 10 × 5
#>    NATUREZA       total_value total_count avg_value n_records
#>    <chr>                <dbl>       <dbl>     <dbl>     <int>
#>  1 B2B                2.23e13  4186712106    5333.       4255
#>  2 P2P                1.12e13 41662865437     268.     136560
#>  3 P2B                5.19e12 46627525339     111.      33128
#>  4 B2P                5.16e12  9530002387     541.      19393
#>  5 B2G                2.65e11   123557405    2146.       1985
#>  6 G2B                1.55e11     5247229   29585.       1811
#>  7 P2G                9.81e10   253303943     387.      11774
#>  8 G2G                8.98e10     1180296   76044.        830
#>  9 G2P                5.66e10    42246624    1341.       7417
#> 10 Nao disponivel     8.63e 8    11069255      78.0        11

# Summary by payer region
get_pix_summary(database = "202509", group_by = "PAG_REGIAO")
#> 
#> ── Fetching PIX Transaction Summary ──
#> 
#> ── Fetching PIX Transaction Statistics ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/EstatisticasTransacoesPix(Database=@Database)?$format=json&@Database='202509'
#> ✔ Retrieved 217164 records
#> ✔ Aggregated into 6 groups
#> # A tibble: 6 × 5
#>   PAG_REGIAO    total_value total_count avg_value n_records
#>   <chr>               <dbl>       <dbl>     <dbl>     <int>
#> 1 SUDESTE           2.48e13 43652525272      569.     39876
#> 2 SUL               7.05e12 12736015680      554.     36045
#> 3 NORDESTE          6.33e12 27225380664      232.     38569
#> 4 CENTRO-OESTE      3.88e12  8647022111      448.     36837
#> 5 NORTE             2.33e12 10091808551      231.     36519
#> 6 Nao informado     9.53e10    90957743     1047.     29318

# Summary by nature and initiation method
get_pix_summary(database = "202509", group_by = c("NATUREZA", "FORMAINICIACAO"))
#> 
#> ── Fetching PIX Transaction Summary ──
#> 
#> ── Fetching PIX Transaction Statistics ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/EstatisticasTransacoesPix(Database=@Database)?$format=json&@Database='202509'
#> ✔ Retrieved 217164 records
#> ✔ Aggregated into 68 groups
#> # A tibble: 68 × 6
#>    NATUREZA FORMAINICIACAO total_value total_count avg_value n_records
#>    <chr>    <chr>                <dbl>       <dbl>     <dbl>     <int>
#>  1 B2B      MANU               1.38e13  1365589578   10081.        676
#>  2 P2P      DICT               8.62e12 27311775685     316.      25111
#>  3 B2B      DICT               7.36e12  1023860595    7188.        540
#>  4 B2P      DICT               3.77e12  7532801695     500.       3698
#>  5 P2B      QRDN               2.51e12 38950166331      64.6      7945
#>  6 P2P      MANU               2.17e12  7637652757     284.      23434
#>  7 P2B      DICT               1.80e12  2927518545     614.       3770
#>  8 B2P      MANU               1.31e12  1264592971    1036.       4109
#>  9 B2B      QRDN               9.39e11  1428729183     657.       1016
#> 10 P2B      QRES               6.21e11  4194526614     148.       5365
#> # ℹ 58 more rows
```
