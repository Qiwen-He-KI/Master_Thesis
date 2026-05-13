// Filename..: Bias_analysis_allconstant_v2
// Study.....: Master's Thesis
// Author....: Qiwen He
// Date......: 2026/02/21
// Updated...: "date" by "whom"
// Purpose...: Calculate the estimated bias and Monte Carlo error and draw plots for them
// Note......:
// --------------------------------------------------------------------// Data used...:
// Data created:
//---------------------------------------------------------------------// Stata Version: Stata 18.0/BE
// --------------------------------------------------------------------
// -- Main program ----------------------------------------------------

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
    ytitle("Monte Carlo SE", size(large)) ///
    xtitle("Number of repetitions, n_sim", size(large)) ///
    title("MC error convergence (LLE)", size(large)) ///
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
    ytitle("Monte Carlo SE", size(large)) ///
    xtitle("Number of repetitions, n_sim", size(large)) ///
    title("MC error convergence (YLL)", size(large)) ///
	name(mcerror_allconstantv2_yll, replace)


// -- End of File -----------------------------------------------------
