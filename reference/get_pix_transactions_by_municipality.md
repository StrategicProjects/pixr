# Get PIX Transactions by Municipality

Retrieves PIX transaction statistics aggregated by municipality, showing
the number and value of transactions from the perspective of both payers
and receivers.

## Usage

``` r
get_pix_transactions_by_municipality(
  database,
  filter = NULL,
  columns = NULL,
  top = NULL,
  skip = NULL,
  orderby = NULL,
  verbose = TRUE,
  single_month = TRUE
)
```

## Arguments

- database:

  Character string in "YYYYMM" format specifying which month's data to
  retrieve. This parameter is **required**.

- filter:

  OData filter expression as a character string. Examples:

  - `"Estado eq 'SÃO PAULO'"` - Filter by state name

  - `"Sigla_Regiao eq 'SE'"` - Filter by region

  - `"Municipio eq 'RECIFE'"` - Filter by municipality name

- columns:

  Character vector of columns to return. If NULL, returns all columns.
  See "Available Columns" section.

- top:

  Integer; maximum number of records to return.

- skip:

  Integer; number of records to skip (for pagination).

- orderby:

  Character string specifying the column to sort by. Use `"Column"` for
  ascending or `"Column desc"` for descending order.

- verbose:

  Logical; if TRUE (default), prints progress messages.

- single_month:

  Logical; if TRUE (default), returns only the month given in
  `database`. The API itself treats `database` as a lower bound and
  returns that month and every later one; set to FALSE to get that whole
  range in a single request. Ignored when `filter` already refers to
  `AnoMes`.

## Value

A [tibble::tibble](https://tibble.tidyverse.org/reference/tibble.html)
with PIX transaction data by municipality.

## Details

The BCB PIX API requires a `database` parameter (YYYYMM format)
specifying which month's data to retrieve. The data is broken down by
municipality, person type (PF/PJ), and transaction direction
(payer/receiver).

## Available Columns

- AnoMes:

  Reference year-month in YYYYMM format

- Municipio_Ibge:

  IBGE municipality code

- Municipio:

  Municipality name

- Estado_Ibge:

  IBGE state code

- Estado:

  State name

- Sigla_Regiao:

  Region abbreviation (NE, SE, S, CO, N)

- Regiao:

  Region name (NORDESTE, SUDESTE, SUL, CENTRO-OESTE, NORTE)

- VL_PagadorPF:

  Total value paid by individuals (BRL)

- QT_PagadorPF:

  Number of transactions where individuals were payers

- VL_PagadorPJ:

  Total value paid by legal entities (BRL)

- QT_PagadorPJ:

  Number of transactions where legal entities were payers

- VL_RecebedorPF:

  Total value received by individuals (BRL)

- QT_RecebedorPF:

  Number of transactions where individuals were receivers

- VL_RecebedorPJ:

  Total value received by legal entities (BRL)

- QT_RecebedorPJ:

  Number of transactions where legal entities were receivers

- QT_PES_PagadorPF:

  Number of distinct individual payers

- QT_PES_PagadorPJ:

  Number of distinct legal entity payers

- QT_PES_RecebedorPF:

  Number of distinct individual receivers

- QT_PES_RecebedorPJ:

  Number of distinct legal entity receivers

## Examples

``` r
# It usually takes much longer than 5 seconds.
# Get municipality transaction data for December 2025
muni <- get_pix_transactions_by_municipality(database = "202512")
#> 
#> ── Fetching PIX Transactions by Municipality ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/TransacoesPixPorMunicipio(DataBase=@DataBase)?$format=json&@DataBase='202512'&$filter=AnoMes%20eq%20202512
#> ✔ Retrieved 5572 records

# Filter by state
maranhao <- get_pix_transactions_by_municipality(
  database = "202512",
  filter = "Estado eq 'MARANHÃO'",
  orderby = "Municipio desc",
  top = 10
)
#> 
#> ── Fetching PIX Transactions by Municipality ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/TransacoesPixPorMunicipio(DataBase=@DataBase)?$format=json&@DataBase='202512'&$filter=(Estado%20eq%20'MARANHÃO')%20and%20AnoMes%20eq%20202512&$orderby=Municipio%20desc&$top=10
#> ✔ Retrieved 10 records

# Filter by region
nordeste <- get_pix_transactions_by_municipality(
  database = "202512",
  filter = "Sigla_Regiao eq 'NE'"
)
#> 
#> ── Fetching PIX Transactions by Municipality ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/TransacoesPixPorMunicipio(DataBase=@DataBase)?$format=json&@DataBase='202512'&$filter=(Sigla_Regiao%20eq%20'NE')%20and%20AnoMes%20eq%20202512
#> ✔ Retrieved 1794 records

# Order by value
top_value <- get_pix_transactions_by_municipality(
  database = "202512",
  orderby = "VL_PagadorPF desc",
  top = 100
)
#> 
#> ── Fetching PIX Transactions by Municipality ──
#> 
#> ℹ URL: https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/TransacoesPixPorMunicipio(DataBase=@DataBase)?$format=json&@DataBase='202512'&$filter=AnoMes%20eq%20202512&$orderby=VL_PagadorPF%20desc&$top=100
#> ✔ Retrieved 100 records
```
