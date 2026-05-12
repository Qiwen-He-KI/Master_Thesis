// Filename..: Missclass_b
// Study.....: Master's Thesis
// Author....: Qiwen He
// Date......: 2026/03/12
// Updated...: "date" by "whom"
// Purpose...: The code to have missclassification of cause of death purposely (2 -> 1 only)
// Note......:
// --------------------------------------------------------------------// Data used...:
// Data created:
//---------------------------------------------------------------------// Stata Version: Stata 18.0/BE
// --------------------------------------------------------------------
// -- Main program ----------------------------------------------------

args miss_young miss_old rep 

if "`miss_young'"=="" local miss_young 0   // default if not provided
local miss_young `miss_young'
if "`miss_old'"=="" local miss_old 0   // default if not provided
local miss_old `miss_old'
if "`rep'"=="" local rep 1   // default if not provided
local rep `rep'

* Keep the original cause of death
rename d d_original

* Establish the new cause of death
gen d = d_original

set seed 2026
gen u = runiform()

* 18-79: 10% misclassification (2 -> 1 only)
replace d = 1 if ///
    inrange(agediag,18,79) & ///
    d_original == 2 & ///
    u < 0.10

* 80+: 20% misclassification (2 -> 1 only)
replace d = 1 if ///
    agediag >= 80 & ///
    d_original == 2 & ///
    u < 0.20

save "${datas}_`rep'.dta", replace

// -- End of File -----------------------------------------------------