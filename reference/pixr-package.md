# pixr: Access Brazilian Central Bank PIX Open Data API

The pixr package provides a tidyverse-style interface to the Brazilian
Central Bank (BCB) PIX Open Data API. It allows you to retrieve
statistics on PIX keys, transactions by municipality, transaction
breakdowns, and fraud statistics.

## Main Functions

- [`get_pix_keys()`](https://strategicprojects.github.io/pixr/reference/get_pix_keys.md):
  Retrieve PIX keys stock by participant

- [`get_pix_transactions_by_municipality()`](https://strategicprojects.github.io/pixr/reference/get_pix_transactions_by_municipality.md):
  Get PIX transactions by municipality

- [`get_pix_transaction_stats()`](https://strategicprojects.github.io/pixr/reference/get_pix_transaction_stats.md):
  Get detailed PIX transaction statistics

- [`get_pix_fraud_stats()`](https://strategicprojects.github.io/pixr/reference/get_pix_fraud_stats.md):
  Get fraud statistics (MED)

- [`get_pix_cnae_stats()`](https://strategicprojects.github.io/pixr/reference/get_pix_cnae_stats.md):
  Get statistics by receiver CNAE section and size

- [`get_pix_dict_users()`](https://strategicprojects.github.io/pixr/reference/get_pix_dict_users.md):
  Get the monthly series of users registered in DICT

## API Endpoints

The package provides access to 6 endpoints, each with different
parameters:

|                            |           |            |
|----------------------------|-----------|------------|
| Endpoint                   | Parameter | Format     |
| ChavesPix                  | Data      | YYYY-MM-DD |
| TransacoesPixPorMunicipio  | DataBase  | YYYYMM     |
| EstatisticasTransacoesPix  | Database  | YYYYMM     |
| EstatisticasFraudesPix     | Database  | YYYYMM     |
| CnaePorteRecebedor         | Database  | YYYYMM     |
| PixUsuariosCadastradosDICT | (none)    | \-         |

## API Information

The PIX Open Data API is provided by the Brazilian Central Bank (Banco
Central do Brasil - BCB) through the Olinda platform. The API follows
the OData protocol and provides data in JSON, XML, CSV, or HTML formats.

Base URL:
`https://olinda.bcb.gov.br/olinda/servico/Pix_DadosAbertos/versao/v1/odata/`

## Package Options

The following options can be set to customize package behavior:

- pixr.timeout:

  Request timeout in seconds. Default is 120 seconds. The BCB API can be
  slow for large queries, so a generous timeout is recommended. Example:
  `options(pixr.timeout = 180)` for 3 minutes.

## Timeout Configuration

The default timeout for API requests is 120 seconds. This can be changed
using:

    # Using the helper function
    pix_timeout(180)  # Set timeout to 3 minutes

    # Or via options
    options(pixr.timeout = 180)

    # Check current timeout
    pix_timeout()

## See also

Useful links:

- <https://github.com/StrategicProjects/pixr>

- <https://strategicprojects.github.io/pixr/>

- Report bugs at <https://github.com/StrategicProjects/pixr/issues>

## Author

**Maintainer**: André Leite <leite@castlab.org>
([ORCID](https://orcid.org/0000-0002-4718-9766))

Authors:

- André Leite <leite@castlab.org>
  ([ORCID](https://orcid.org/0000-0002-4718-9766))

- Marcos Wasiliew <marcos.wasiliew@gmail.com>
  ([ORCID](https://orcid.org/0009-0004-4694-3159))

- Hugo Vasconcelos <hugo.vasconcelos@ufpe.br>
  ([ORCID](https://orcid.org/0000-0001-6249-0920))

- Carlos Amorim <carlos.agaf@ufpe.br>
  ([ORCID](https://orcid.org/0000-0001-6315-8305))

- Diogo Bezerra <diogo.bezerra@ufpe.br>
  ([ORCID](https://orcid.org/0000-0002-1216-8674))

- Júlia Nascimento Barreto <juliabarreto@gd.seplag.pe.gov.br>
  ([ORCID](https://orcid.org/0009-0004-2851-7770))

- Hortênsia Nunes Braz de Oliveira
  <hortensia.nunes@condepefidem.pe.gov.br>
  ([ORCID](https://orcid.org/0009-0002-3638-7211))
