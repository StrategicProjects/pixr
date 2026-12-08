# Get PIX Keys by Key Type

Retrieves PIX keys data and returns a summary by key type.

## Usage

``` r
get_pix_keys_by_type(date, verbose = TRUE)
```

## Arguments

- date:

  Character string in "YYYY-MM-DD" format specifying the reference date.
  This parameter is **required**. Data is returned for the last day of
  the month containing it.

- verbose:

  Logical; if TRUE (default), prints progress messages.

## Value

A [tibble::tibble](https://tibble.tidyverse.org/reference/tibble.html)
with summary data by key type.

## Examples

``` r
# It usually takes much longer than 5 seconds.
# Get summary by key type
get_pix_keys_by_type(date = "2025-12-01")
#> 
#> ── Fetching PIX Keys by Type ──
#> 
#> ── Fetching PIX Keys Stock Data ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/ChavesPix(Data=@Data)?$format=json&@Data='2025-12-01'&$filter=Data%20eq%202025-12-31
#> ✔ Retrieved 6250 records
#> ✔ Summarized by key type
#> # A tibble: 8 × 4
#>   TipoChave NaturezaUsuario total_keys n_institutions
#>   <chr>     <chr>                <dbl>          <int>
#> 1 Aleatória PF               440630105            818
#> 2 Celular   PF               156160806            780
#> 3 CPF       PF               148383819            748
#> 4 e-mail    PF               130233004            799
#> 5 Aleatória PJ                21205659            836
#> 6 CNPJ      PJ                14823219            785
#> 7 e-mail    PJ                 5216670            778
#> 8 Celular   PJ                 3420046            706
```
