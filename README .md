# Threshold Models in Time Series Analysis

**Regime-dependent dynamics, model diagnostics and asymmetric financial volatility**

Madhavi Panchangum · M.Sc. Econometrics, TU Dortmund University · January 2025

[Research report (PDF)](report/threshold-time-series-models.pdf)

**Status:** Research report available. Original R scripts and a verified replication workflow are pending.

## Overview

Linear autoregressive models impose a common dynamic structure across observations. Threshold models relax this assumption by allowing parameters to vary across regimes, providing a framework for analysing nonlinear economic and financial time series.

This project investigates the threshold principle through a literature-based review, a simulation study comparing linear and threshold autoregression, and two empirical applications: model diagnostics on monthly airline passenger counts and asymmetric volatility modelling of Tesla log returns. The objective is to examine when regime-dependent dynamics are informative and how their implications can be evaluated empirically.

## Data and research design

| Component | Data | Empirical objective |
| --- | --- | --- |
| Simulation | 1,000 observations of linear AR and TAR processes | Compare paths, empirical distributions and long-run dynamics |
| AirPassengers | 144 monthly observations, 1949–1960; log-transformed | Investigate stationarity, functional form and residual autocorrelation |
| Financial returns | Tesla log returns | Examine conditional volatility and asymmetric shock responses |

The analysis was conducted in R. The original paper also reviews SETAR, EAR, STAR/STR, threshold volatility models and recent high-dimensional and multivariate extensions. These are theoretical components, not additional fitted models.

## Methodology and results

### 1. Linear versus threshold autoregression

The linear AR(1) benchmark is compared with a two-regime threshold autoregressive specification:

$$
X_t =
\begin{cases}
\phi_1 X_{t-1}+\varepsilon_t, & X_{t-1}\leq\tau,\\
\phi_2 X_{t-1}+\varepsilon_t, & X_{t-1}>\tau.
\end{cases}
$$

The simulation uses a threshold at 1 and a linear AR benchmark with coefficient 0.5. The theoretical discussion includes a worked TAR example with regime coefficients of 0.6 and 0.4.

The simulated processes are compared using trajectories, histograms and kernel-density curves. Cumulative time averages are also examined from three different initial conditions.

**Results:** The threshold example illustrates state-dependent dynamics and a different empirical distribution from the constant-parameter linear benchmark. Cumulative averages converge towards a common level in the plotted trajectories, providing a simulation-based illustration consistent with ergodic behaviour rather than a formal proof.

*See Figures 1–2 and Section 4.1 of the report.*

### 2. AirPassengers: specification and residual diagnostics

Monthly passenger counts are logarithmically transformed. An AR(1) benchmark, ACF/PACF analysis and three diagnostic tests are used to examine the series and model residuals.

| Diagnostic | Test statistic | p-value | Decision at 5% |
| --- | ---: | ---: | --- |
| Augmented Dickey–Fuller | -1.7176 | 0.4236 | Fail to reject a unit root |
| Ramsey RESET | 0.2265 | 0.7976 | Fail to reject the tested functional-form null |
| Ljung–Box (lag 10) | 6.7837 | 0.5613 | Fail to reject no serial autocorrelation |

**Interpretation:** The ADF result does not establish stationarity. The reported RESET and Ljung–Box diagnostics identify no statistically significant departures under their respective tested specifications. These are separate findings: non-rejection in residual diagnostics does not eliminate the need to investigate non-stationarity and seasonality, nor does it establish that the model is correctly specified.

The RESET call reported in the appendix uses a residual-based regression; its result should not be treated as a definitive validation of the original AR model.

*See Figure 3, Section 4.2 and Appendix A of the report.*

### 3. Tesla returns: asymmetric volatility

The financial application examines conditional volatility in Tesla log returns using an asymmetric GARCH-type framework. The conditional variance equation presented in the report is

$$
h_t=\omega+\alpha\varepsilon_{t-1}^{2}
+\gamma\varepsilon_{t-1}^{2}\mathbf{1}\{\varepsilon_{t-1}<0\}
+\beta h_{t-1}.
$$

Here $h_t$ denotes conditional variance, $\gamma$ captures the additional response to negative innovations, and $\beta$ represents volatility persistence. The paper refers to the application as TGARCH; the displayed conditional-variance formulation is of the GJR-GARCH type. The exact fitted parameterisation will be confirmed from the original estimation scripts.

Conditional volatility plots and a Student's t Q–Q plot of standardised residuals are examined, alongside the reported RESET and Ljung–Box diagnostics.

**Results:** The conditional volatility plot illustrates volatility clustering and time-varying risk. The residual Q–Q plot shows approximate agreement with the reference distribution, with deviations in the tails. The reported residual tests have p-values above 0.05. Because coefficient estimates and formal asymmetry tests are not reported, the application does not establish a statistically significant leverage effect or superior forecast accuracy.

*See Figures 4–5 and Section 4.3 of the report.*

## Limitations and extensions

- **Threshold estimation:** the simulation illustrates a selected threshold rather than an empirically estimated threshold with uncertainty quantification. Future work could document a threshold search and regime-size constraints.
- **Model adequacy:** the AirPassengers results warrant further analysis of seasonality and stationarity before drawing conclusions about the AR specification.
- **Asymmetric volatility:** the exact Tesla data provenance, fitted model and parameter inference require the original scripts. A comparison against symmetric GARCH would help assess the value of the asymmetric term.
- **Forecast evaluation:** the study is exploratory and diagnostic; a formal out-of-sample model comparison is a natural extension.

The project demonstrates the importance of separating model flexibility, evidence of nonlinearity and predictive performance when conducting empirical econometric research.

## Reproducibility

~~~text
threshold-time-series-models/
├── README.md
├── code/
├── data/
└── report/
    └── threshold-time-series-models.pdf
~~~

The report contains figures, diagnostic outputs and R code excerpts. Original analysis scripts, package versions, simulation seeds, Tesla data source and sample dates will be documented before an executable replication workflow is claimed.

The intended workflow is to reproduce AR/TAR simulations, reconstruct the AirPassengers analysis, prepare Tesla returns, estimate the volatility model and compare outputs with the reported results. Raw data and credentials are not distributed.

## Selected references

- Tong, H. (1990). *Non-linear Time Series: A Dynamical System Approach*. Oxford University Press.
- Chan, K. S. (1993). Consistency and limiting distribution of the least squares estimator of a threshold autoregressive model. *The Annals of Statistics*, 21(2), 520–533.
- Hansen, B. E. (1997). Inference in TAR models. *Studies in Nonlinear Dynamics & Econometrics*, 2(1).
- Teräsvirta, T. (1994). Specification, estimation, and evaluation of smooth transition autoregressive models. *Journal of the American Statistical Association*, 89, 208–218.
- Teräsvirta, T. (2011). [Nonlinear models for autoregressive conditional heteroskedasticity](https://pure.au.dk/ws/files/34269099/rp11_02.pdf). CREATES Research Paper 2011-2, Aarhus University. (Supplementary methodological reference for the distinction between asymmetric volatility specifications.)

The complete bibliography and theoretical derivations are available in the [research report](report/threshold-time-series-models.pdf).

---

Individual seminar research project, *Forecasting with Time Series Analysis*, supervised by Prof. Dr. Matei Demetrescu at TU Dortmund University. Published for academic portfolio purposes subject to applicable course and data-sharing permissions.
