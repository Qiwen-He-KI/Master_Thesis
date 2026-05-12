# Master_Thesis
Comparison of Loss in Life Expectancy (LLE) and Years of Life Lost (YLL): A Monte Carlo Simulation Study

## Simulation and Calculation of LLE and YLL

The files `Main_code_scen_*.do` are the main Stata scripts for each simulation scenario. Each main file corresponds to one specific scenario and organizes the full simulation workflow. Within each script, two additional do-files are called: one for simulating the data under the specified scenario, and another for calculating the estimate of LLE and YLL. Specifically, the calculation of LLE and YLL is performed using two scenario-specific do-files. The file `LLE_YLL_Calculation_allconstant_v2.do` is used for all scenarios except Scenario 4. For Scenario 4, the file `LLE_YLL_Calculation_withyear_v2.do` is used, as this scenario requires calculations that account for the calendar year.

Together, these main files provide a structured entry point for running all simulation scenarios and ensure that data generation and outcome calculation are performed consistently across scenarios.
