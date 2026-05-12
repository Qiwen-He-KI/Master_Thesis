// Filename..: Simulation_scen_allconstant_v2
// Study.....: Master's Thesis
// Author....: Qiwen He
// Date......: 2026/02/20
// Updated...: "date" by "whom"
// Purpose...: Simulate the cancer registry data with everything the same
// Note......:
// --------------------------------------------------------------------// Data used...:
// Data created:
//---------------------------------------------------------------------// Stata Version: Stata 18.0/BE
// --------------------------------------------------------------------
// -- Main program ----------------------------------------------------

cd "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data"
clear

args obs age_mean age_sd rep start_y beta_age beta_diag

if "`obs'"=="" local obs 1800   // default if not provided
set obs `obs'
if "`age_mean'"=="" local age_mean 71   // default if not provided
local age_mean `age_mean'
if "`age_sd'"=="" local age_sd 12   // default if not provided
local age_sd `age_sd'
if "`rep'"=="" local rep 1   // default if not provided
local rep `rep'
if "`start_y'"=="" local start_y 1933   // default if not provided
local start_y `start_y'
if "`beta_age'"=="" local beta_age 0   // default if not provided
local beta_age `beta_age'
if "`beta_diag'"=="" local beta_diag 0   // default if not provided
local beta_diag `beta_diag'

local loghr1 0.0249873
local loghr2 -0.0176009
local lambda 4.669e+13
local gamma  0.51660034

tempfile all
local first = 1

forvalues y0 = `start_y'/2018 {

    clear
	local increase = `beta_diag' * max(0, `y0' - 1963)
	local final_obs = `obs' + `increase'
	set obs `final_obs'

    // 1) Generate z (age at diag)
    capture drop z
	local mage = `age_mean' + `beta_age' * (`y0' - `start_y')
    drawnorm z, mean(`mage') sd(`age_sd')
    replace z = 18 if z < 18
    replace z = 99 if z > 99
	gen z_d = floor(z)

    // 2) Simulate Relative Survival 
    capture drop deadcanc yeardiag
	gen yeardiag=`y0'
    survsim timerel deadcanc, dist(weibull) ///
        lambda(`lambda') gamma(`gamma') ///
        cov(z `loghr1' yeardiag `loghr2')
	drop yeardiag

	// 3) Simulate the other-cause time
	capture drop agediag agediag_d
	rename z agediag
	rename z_d agediag_d
	
	capture drop yydx sex age year yeardiag dx diagdate
	gen yydx=`y0'
	gen sex=2
	gen yeardiag=`y0'
	gen age=agediag_d
	replace age=99 if age>=100
	gen year=yeardiag
	gen dx = mdy(1, 1, `y0')
	gen diagdate = dx + floor(365.24*runiform())
	format diagdate %td
	capture drop patid
	gen patid=_n

	local max_i = 2018 - `y0'
    capture drop merge prob rate timeback*
    forvalues i = 0/`max_i' {
		capture drop _merge prob rate
        replace age=min(agediag_d+`i',99)
        replace age=99 if age>=100
        replace year=yydx+`i'
               
	    sort sex year age 
        quietly merge m:1 sex age using "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\popmort_sweden_only2016.dta", keep(matched master)
	    sort patid
        gen timeback`i'=(-log(runiform()))/(-ln(prob))
        replace timeback`i'=1 if timeback`i'>=1
    }
	
	gen timeback = timeback0 if timeback0 < 1 
	
	if `max_i' > 0 {
		forvalues i = 1/`max_i' {
				   quietly replace timeback=timeback`i'+`i' if timeback`i'<1 & timeback == .
				   }	
	}

	capture drop timeback?
	capture drop timeback??

	//Create the all-cause time and stset 
	capture drop t exitdate stime
	gen t=min(timeback,timerel)	

	capture drop d id
	gen d=1 if timeback>=timerel
	
	gen exitdate = min(diagdate + ceil(t*365.24), mdy(12,31,2020))
	format exitdate %td
	gen stime = (exitdate - diagdate)/365.24

	replace d = 2 if timeback<timerel
	replace d = 0 if dx + min(timeback, timerel)*365.24 >= mdy(12,31,2020)
	drop  year age 
	drop _merge 
	drop rate prob
	capture drop timeback timerel
	

    // 4) Append into one big dataset
    if `first' {
        save `all', replace
        local first = 0
    }
    else {
        append using `all'
        save `all', replace
    }
}

use `all', clear
capture drop patid
gen double lpnr = _n
save "${datas}_`rep'.dta", replace

// --------------------------------------------------------------------
