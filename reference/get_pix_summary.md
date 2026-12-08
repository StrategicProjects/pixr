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
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/EstatisticasTransacoesPix(Database=@Database)?$format=json&@Database='202509'&$filter=AnoMes%20eq%20202509
#> ✔ Retrieved 15386 records
#> ✔ Aggregated into 10 groups
#> # A tibble: 10 × 5
#>    NATUREZA       total_value total_count avg_value n_records
#>    <chr>                <dbl>       <dbl>     <dbl>     <int>
#>  1 B2B                1.29e12   223985549    5744.        258
#>  2 P2P                7.02e11  2659575710     264.       9993
#>  3 B2P                3.21e11   565701138     568.       1330
#>  4 P2B                3.08e11  2660253213     116.       2183
#>  5 B2G                1.37e10     6666370    2054.        133
#>  6 G2B                7.49e 9      337067   22219.        114
#>  7 P2G                5.31e 9    14838543     358.        807
#>  8 G2G                4.65e 9       41686  111442.         48
#>  9 G2P                2.20e 9     1151017    1908.        519
#> 10 Nao disponivel     5.83e 7      726163      80.3         1

# Summary by payer region
get_pix_summary(database = "202509", group_by = "PAG_REGIAO")
#> 
#> ── Fetching PIX Transaction Summary ──
#> 
#> ── Fetching PIX Transaction Statistics ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/EstatisticasTransacoesPix(Database=@Database)?$format=json&@Database='202509'&$filter=AnoMes%20eq%20202509
#> ✔ Retrieved 15386 records
#> ✔ Aggregated into 6 groups
#> # A tibble: 6 × 5
#>   PAG_REGIAO    total_value total_count avg_value n_records
#>   <chr>               <dbl>       <dbl>     <dbl>     <int>
#> 1 SUDESTE           1.45e12  2616504971      554.      2777
#> 2 SUL               4.17e11   718914855      581.      2567
#> 3 NORDESTE          3.97e11  1697172941      234.      2718
#> 4 CENTRO-OESTE      2.43e11   500227654      487.      2611
#> 5 NORTE             1.39e11   595606730      234.      2605
#> 6 Nao informado     4.00e 9     4849305      824.      2108

# Summary by nature and initiation method
get_pix_summary(database = "202509", group_by = c("NATUREZA", "FORMAINICIACAO"))
#> 
#> ── Fetching PIX Transaction Summary ──
#> 
#> ── Fetching PIX Transaction Statistics ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/EstatisticasTransacoesPix(Database=@Database)?$format=json&@Database='202509'&$filter=AnoMes%20eq%20202509
#> ✔ Retrieved 15386 records
#> ✔ Aggregated into 57 groups
#> # A tibble: 57 × 6
#>    NATUREZA FORMAINICIACAO   total_value total_count avg_value n_records
#>    <chr>    <chr>                  <dbl>       <dbl>     <dbl>     <int>
#>  1 B2B      MANU           796725776865.    69594313   11448.         38
#>  2 P2P      DICT           534065003953.  1717122987     311.       1903
#>  3 B2B      DICT           429636494833.    61830375    6949.         36
#>  4 B2P      DICT           231518111548.   456334513     507.        266
#>  5 P2P      MANU           146010191712.   538420492     271.       1829
#>  6 P2B      QRDN           140102584441.  2199392613      63.7       586
#>  7 P2B      DICT           116090263845.   179017566     648.        262
#>  8 B2P      MANU            85538752698.    76397798    1120.        256
#>  9 B2B      QRDN            48442807444.    73033649     663.         68
#> 10 P2B      QRES            32776305924.   244448840     134.        370
#> # ℹ 47 more rows
```
