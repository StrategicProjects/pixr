# pixr 0.1.2

## R CMD check results

0 errors | 0 warnings | 0 notes

## Changes in this release

This is a minor update to the package:

* The data functions now return only the requested month by default. The
  upstream API treats its date parameter as a lower bound and returns the
  requested month and every later one, which made the summary helpers add
  up several months. A new argument `single_month` (default `TRUE`)
  controls this; `single_month = FALSE` restores the previous result.
* `get_pix_keys()` accepts the new `Segmento` column added upstream.
* Documentation and vignettes updated accordingly; new unit tests for the
  period filter (no tests hit the API).

## URLs

The BCB API URLs (olinda.bcb.gov.br) may return 403 to automated URL
checkers; they load normally in a browser. These are the same URLs
accepted in the 0.1.0 submission.

## Test environments

* Local: macOS, R 4.6.0
* All examples that call the web API are wrapped in \donttest{} or
  \dontrun{}, as in the previous release, since they depend on external
  API availability and may take longer than 5 seconds.
