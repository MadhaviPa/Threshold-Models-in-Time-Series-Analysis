# Threshold Models in Time Series Analysis

Independent seminar paper, TU Dortmund University (January 2025).

**Status:** Research report available. Reproduction code and data setup are not yet included.

[Read the research report (PDF)](report/threshold-time-series-models.pdf)

## Research question

How can threshold and regime-dependent models represent nonlinear time-series dynamics and asymmetric financial volatility?

## Data

Simulated linear AR and threshold AR series (1,000 time points), the AirPassengers dataset and Tesla log returns.

## Methodology

- Review of TAR, SETAR, EAR, STAR and threshold GARCH models.
- Simulation of linear and threshold autoregressive processes.
- ADF, RESET and Ljung–Box diagnostic tests.
- TGARCH application to Tesla log returns; Student’s t Q–Q plot of standardized residuals.

## Key findings

The simulated threshold example illustrates regime-dependent behaviour. The AirPassengers analysis found evidence of non-stationarity but did not reject linearity under the reported RESET test. The Tesla application illustrates volatility clustering and asymmetric dynamics; its reported residual diagnostics did not reject the tested null hypotheses.

## Software and tools

R, statistical diagnostics and time-series modelling.

## Contribution and attribution

Authored the seminar paper. Public sharing is subject to applicable course or university rules. Student ID information was removed from this portfolio copy; the analysis is unchanged.

## Reproduction status

- [x] Research question, methodology and results documented
- [x] Research report included
- [ ] Analysis scripts added to `code/`
- [ ] Data access and preprocessing documented in `data/`
- [ ] Software versions and run instructions verified

This repository does not yet provide an executable reproduction. The supplied report is the source of the findings above.
