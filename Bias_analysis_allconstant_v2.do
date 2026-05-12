// Filename..: Bias_analysis_allconstant_v2
// Study.....: Master's Thesis
// Author....: Qiwen He
// Date......: 2026/02/21
// Updated...: "date" by "whom"
// Purpose...: The code to check for bias
// Note......:
// --------------------------------------------------------------------// Data used...:
// Data created:
//---------------------------------------------------------------------// Stata Version: Stata 18.0/BE
// --------------------------------------------------------------------
// -- Main program ----------------------------------------------------

clear

// (1) Read the dataset

local sim_file   "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_allconstant_v2_1000.dta"
local truth_file "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_allconstant_v2_t.dta"

use `truth_file', clear
scalar tLLE = (LLE[1]/120000)*1800
scalar tYLL = (YLL[1]/120000)*1800

use `sim_file', clear

// (2) Basic variables
capture drop err_LLE err_YLL rerr_LLE rerr_YLL err2_LLE err2_YLL aerr_LLE aerr_YLL

* Error
gen double err_LLE  = LLE - tLLE
gen double err_YLL  = YLL - tYLL
* Relative error
gen double rerr_LLE = (LLE - tLLE) / tLLE
gen double rerr_YLL = (YLL - tYLL) / tYLL
* Squared error
gen double err2_LLE = err_LLE^2
gen double err2_YLL = err_YLL^2
* Absolute error
gen double aerr_LLE = abs(err_LLE)
gen double aerr_YLL = abs(err_YLL)

// (3) Summary statistics

* LLE *

count
local N = r(N)

summarize err_LLE
local bias_LLE   = r(mean)
local sd_err_LLE = r(sd)

summarize rerr_LLE
local rbias_LLE  = r(mean)

summarize err2_LLE
local mse_LLE    = r(mean)
local rmse_LLE   = sqrt(`mse_LLE')

summarize aerr_LLE
local mae_LLE    = r(mean)

* Monte Carlo SE for bias + 95% CI (normal approx)
local se_bias_LLE = `sd_err_LLE' / sqrt(`N')
local lb_bias_LLE = `bias_LLE' - invnormal(0.975) * `se_bias_LLE'
local ub_bias_LLE = `bias_LLE' + invnormal(0.975) * `se_bias_LLE'

* YLL *

summarize err_YLL
local bias_YLL   = r(mean)
local sd_err_YLL = r(sd)

summarize rerr_YLL
local rbias_YLL  = r(mean)

summarize err2_YLL
local mse_YLL    = r(mean)
local rmse_YLL   = sqrt(`mse_YLL')

summarize aerr_YLL
local mae_YLL    = r(mean)

* Monte Carlo SE for bias + 95% CI (normal approx)
local se_bias_YLL = `sd_err_YLL' / sqrt(`N')
local lb_bias_YLL = `bias_YLL' - invnormal(0.975) * `se_bias_YLL'
local ub_bias_YLL = `bias_YLL' + invnormal(0.975) * `se_bias_YLL'

****************************************************
* Display results
****************************************************

display "----------------------------------------"
display "Monte Carlo Bias Analysis (N = `N')"
display "----------------------------------------"

display "LLE:"
display "  True value              = " %12.6f tLLE
display "  Bias                    = " %12.6f `bias_LLE'
display "  SE(bias) (MC SE)        = " %12.6f `se_bias_LLE'
display "  95% CI for bias         = [" %12.6f `lb_bias_LLE' ", " %12.6f `ub_bias_LLE' "]"
display "  Relative bias           = " %12.6f `rbias_LLE'
display "  SD(error)               = " %12.6f `sd_err_LLE'
display "  MSE                     = " %12.6f `mse_LLE'
display "  RMSE                    = " %12.6f `rmse_LLE'
display "  MAE                     = " %12.6f `mae_LLE'

display "----------------------------------------"

display "YLL:"
display "  True value              = " %12.6f tYLL
display "  Bias                    = " %12.6f `bias_YLL'
display "  SE(bias) (MC SE)        = " %12.6f `se_bias_YLL'
display "  95% CI for bias         = [" %12.6f `lb_bias_YLL' ", " %12.6f `ub_bias_YLL' "]"
display "  Relative bias           = " %12.6f `rbias_YLL'
display "  SD(error)               = " %12.6f `sd_err_YLL'
display "  MSE                     = " %12.6f `mse_YLL'
display "  RMSE                    = " %12.6f `rmse_YLL'
display "  MAE                     = " %12.6f `mae_YLL'

display "----------------------------------------"

// (4) Diagostic plots

* Histogram of estimates (LLE)
hist LLE, normal ///
    title("Distribution of LLE Estimates") ///
    xtitle("LLE")

* Histogram of errors (LLE)
hist err_LLE, normal ///
    title("Distribution of LLE Error (LLE - true)") ///
    xtitle("Error")

capture confirm variable rep
if _rc gen int rep = _n

* Errors across replications (LLE)
twoway scatter err_LLE rep, ///
    yline(0) ///
    title("LLE Errors Across Replications") ///
    xtitle("Replication") ///
    ytitle("LLE - true")

* Bland–Altman plot (LLE)
quietly summarize err_LLE
local m_LLE = r(mean)
local s_LLE = r(sd)

local loa_lo_LLE = `m_LLE' - 1.96*`s_LLE'
local loa_hi_LLE = `m_LLE' + 1.96*`s_LLE'

capture confirm variable mean_LLE
if _rc gen double mean_LLE = (LLE + tLLE)/2

twoway scatter err_LLE mean_LLE, ///
    yline(`m_LLE' `loa_lo_LLE' `loa_hi_LLE', lpattern(solid dash dash)) ///
    title("Bland–Altman Plot (LLE)") ///
    ytitle("LLE - true") ///
    xtitle("(LLE + true)/2")

* Histogram of estimates (YLL)
hist YLL, normal ///
    title("Distribution of YLL Estimates") ///
    xtitle("YLL")

* Histogram of errors (YLL)
hist err_YLL, normal ///
    title("Distribution of YLL Error (YLL - true)") ///
    xtitle("Error")
	
capture confirm variable rep
if _rc gen int rep = _n

* Errors across replications (YLL)
twoway scatter err_YLL rep, ///
    yline(0) ///
    title("YLL Errors Across Replications") ///
    xtitle("Replication") ///
    ytitle("YLL - true")

* Bland–Altman plot (YLL)
quietly summarize err_YLL
local m_YLL = r(mean)
local s_YLL = r(sd)

local loa_lo_YLL = `m_YLL' - 1.96*`s_YLL'
local loa_hi_YLL = `m_YLL' + 1.96*`s_YLL'

capture confirm variable mean_YLL
if _rc gen double mean_YLL = (YLL + tYLL)/2

twoway scatter err_YLL mean_YLL, ///
    yline(`m_YLL' `loa_lo_YLL' `loa_hi_YLL', lpattern(solid dash dash)) ///
    title("Bland–Altman Plot (YLL)") ///
    ytitle("YLL - true") ///
    xtitle("(YLL + true)/2")
	
// (5) Performance plot (Bias)

* replication index
capture confirm variable rep
if _rc gen int rep = _n

* compute mean of estimates (as scalar)
quietly summarize LLE
scalar mLLE = r(mean)

* sanity check (optional but recommended)
display "True LLE = " tLLE
display "Mean LLE = " mLLE

twoway ///
    (scatter rep LLE, msymbol(square) msize(small)) ///
    , ///
    xline(`=tLLE', lwidth(thick) lcolor(black)) ///
    xline(`=mLLE', lwidth(thick) lpattern(dash) lcolor(gs8)) ///
    ytitle("Replications") ///
    xtitle("LLE estimates") ///
    legend(order(1 "Estimates" 2 "True value" 3 "Mean estimate")) ///
    title("LLE estimates: true value and mean")


* replication index
capture confirm variable rep
if _rc gen int rep = _n

* compute mean of estimates (as scalar)
quietly summarize YLL
scalar mYLL = r(mean)

* sanity check (optional but recommended)
display "True YLL = " tYLL
display "Mean YLL = " mYLL

twoway ///
    (scatter rep YLL, msymbol(square) msize(small)) ///
    , ///
    xline(`=tYLL', lwidth(thick) lcolor(black)) ///
    xline(`=mYLL', lwidth(thick) lpattern(dash) lcolor(gs8)) ///
    ytitle("Replications") ///
    xtitle("YLL estimates") ///
    legend(order(1 "Estimates" 2 "True value" 3 "Mean estimate")) ///
    title("YLL estimates: true value and mean")
	
// (6) Performance (EmpSE)

* EmpSE = SD of estimates
quietly summarize LLE
scalar EmpSE_LLE = r(sd)
display EmpSE_LLE

quietly summarize YLL
scalar EmpSE_YLL = r(sd)
display EmpSE_YLL

// (7) n_sim

clear

local sim_file   "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_allconstant_v2_1000.dta"
local truth_file "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_allconstant_v2_t.dta"

use `truth_file', clear
scalar tLLE = (LLE[1]/120000)*1800
scalar tYLL = (YLL[1]/120000)*1800

use `sim_file', clear

capture confirm variable rep
if _rc gen int rep = _n

twoway line LLE rep, ///
    ytitle("LLE") ///
    xtitle("n_sim") ///
    title("") ///
    lwidth(medium)
	
twoway line err_LLE rep, ///
    ytitle("err_LLE") ///
    xtitle("n_sim") ///
    title("") ///
    lwidth(medium)
	
twoway line YLL rep, ///
    ytitle("YLL") ///
    xtitle("n_sim") ///
    title("") ///
    lwidth(medium)
	
gen cummean_LLE = .
replace cummean_LLE = sum(LLE) / rep
gen bias_LLE = cummean_LLE - tLLE
gen pbias_LLE = 100 * bias_LLE / tLLE
twoway line pbias_LLE rep, ///
    yline(0, lpattern(dash)) ///
    xtitle("Number of repetitions, n_sim") ///
    ytitle("Estimated % bias (LLE)") ///
    title("Running estimated bias")
	
gen cumsd_LLE = .
forvalues i = 1/`=_N' {
    quietly summarize LLE in 1/`i'
    replace cumsd_LLE = r(sd) in `i'
}

gen mc_error_lle = cumsd_LLE / sqrt(rep)
twoway line mc_error_lle rep, ///
    ytitle("Monte Carlo SE") ///
    xtitle("Number of repetitions, n_sim") ///
    title("MC error convergence (LLE)") ///
	name(mcerror_allconstantv2_lle, replace)
	
gen cummean_YLL = .
replace cummean_YLL = sum(YLL) / rep
gen bias_YLL = cummean_YLL - tYLL
gen pbias_YLL = 100 * bias_YLL / tYLL
twoway line pbias_YLL rep, ///
    yline(0, lpattern(dash)) ///
    xtitle("Number of repetitions, n_sim") ///
    ytitle("Estimated % bias (YLL)") ///
    title("Running estimated bias")

gen cumsd_YLL = .
forvalues i = 1/`=_N' {
    quietly summarize YLL in 1/`i'
    replace cumsd_YLL = r(sd) in `i'
}

gen mc_error = cumsd_YLL / sqrt(rep)
twoway line mc_error rep, ///
    ytitle("Monte Carlo SE") ///
    xtitle("Number of repetitions, n_sim") ///
    title("MC error convergence (YLL)") ///
	name(mcerror_allconstantv2_yll, replace)


// -- End of File -----------------------------------------------------