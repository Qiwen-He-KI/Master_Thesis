// Filename..: LLE_YLL_Calculation_allconstant_v2
// Study.....: Master's Thesis
// Author....: Qiwen He
// Date......: 2026/02/20
// Updated...: "date" by "whom"
// Purpose...: Calculate LLE and YLL based on simulated the cancer registry data under all constant scenario
// Note......:
// --------------------------------------------------------------------// Data used...:
// Data created:
//---------------------------------------------------------------------// Stata Version: Stata 18.0/BE
// --------------------------------------------------------------------
// -- Main program ----------------------------------------------------

args simfile

// (1) Calculte the LLE

preserve

stset exitdate, enter(time mdy(1,1,2014)) ///
			exit(time min(mdy(12,31,2018), diagdate + 365.24*20)) id(lpnr) ///
			origin(diagdate) f(d == 1 2) scale(365.24)

gen age = min(int(agediag + _t),99)	
gen year = int(yeardiag + _t)
sort year sex age
merge m:1 sex age using "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\popmort_sweden_only2016.dta", keep(match master) keepusing(rate)
drop age year _merge 

*** Step 1: Calculate the LLE for female ***

stpm3 @ns(agediag, df(3)) @ns(yeardiag, df(2)), scale(lncumhazard) df(3) bhazard(rate)

frame change default
capture frame drop temp
capture gen t100 = 100 in 1

forvalues a = 18/99{
        quietly predict rmstval_female_`a', rmst ///
            at1(agediag `a' yeardiag 2016) ///
            timevar(t100) ///
			frame(temp, mergecreate) ///
            expsurv(using("P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\popmort_2016forall_1933_2023.dta") ///
                agediag(`a') datediag(2016-1-1) ///
                pmage(age) pmyear(year) ///
                pmother(sex) pmrate(rate) ///
                pmmaxyear(2023) ///
                at1(sex 2) ///
                expvar(explife_female_`a'))
}

frame change temp
quietly reshape long rmstval_female_ explife_female_, i(t100) j(age)
frame temp: gen female = 1
frame temp { 
    gen lle_female=explife_female_ - rmstval_female_
}

save "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\lle_female_colon.dta", replace

frame change default
restore

*** Step 2: Calculate the sum LLE ***

preserve

stset exitdate, enter(time mdy(1,1,2014)) ///
			exit(time min(mdy(12,31,2018), diagdate + 365.24*20)) id(lpnr) ///
			origin(diagdate) f(d == 1 2) scale(365.24)

capture drop count
keep if _t0==0
collapse (count) count = lpnr, by(agediag_d)
rename agediag_d age

merge 1:m age using "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\lle_female_colon.dta", keepusing(lle_female)
drop _merge

gen lle = lle_female

gen weighted_lle = lle * count

quietly sum weighted_lle
scalar LLE = r(sum)

restore

//  (2) Calculate the YLL

preserve

keep if exitdate >= td(01jan2014) & exitdate <= td(31dec2018) & agediag >= 18 & d == 1

gen _age = min(round(agediag + stime),99)	
gen _year = int(yeardiag + stime)
sort _year sex _age
merge m:1 sex _age using "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\life_table_only2016.dta", keep(match master) keepusing(_ex)
drop _age _year _merge 

gen diff = _ex 

quietly sum diff
scalar YLL = r(sum)

restore

// (3) Record the result

clear
set obs 1
gen simfile = "`simfile'"
gen LLE = LLE
gen YLL = YLL

capture confirm file "$results"
if _rc {
    save "$results", replace
}
else {
    merge 1:1 simfile using "$results", update replace
    drop _merge
    save "$results", replace
}

// -- End of File -----------------------------------------------------
