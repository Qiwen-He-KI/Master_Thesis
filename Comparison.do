// Filename..: Comparison
// Study.....: Master's Thesis
// Author....: Qiwen He
// Date......: 2026/01/26
// Updated...: "date" by "whom"
// Purpose...: Comparison of LLE and YLL: Paired t-test, box plot, and linear regression
// Note......:
// --------------------------------------------------------------------// Data used...:
// Data created:
//---------------------------------------------------------------------// Stata Version: Stata 18.0/BE
// --------------------------------------------------------------------
// -- Main program ----------------------------------------------------


/// Note: Since the names of the scenarios are reconsidered and changed at the final stage of the project, 
/// it is not possible to change the name of the data I have already generated. 
/// So please just follow the name in the heading of the code and ignore the names in the code.


/// -------------------------- (1) Comparison Scenario Baseline (all constant) v2 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_allconstant_v2_1000.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    yscale(range(35000 55000)) ///
    ytitle("Years") ///
    name(boxplot_scenario_allconstant_v2, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL, msize(0.2)) ///
    (lfit LLE YLL), ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_allconstant_v2, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (2) Comparison Scenario 1 v2 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_0_v2.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    yscale(range(35000 55000)) ///
	legend(off) ///
    ytitle("Years") ///
    name(boxplot_scenario_0_v2, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL, msize(0.2)) ///
    (lfit LLE YLL), ///
	legend(off) ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_0_v2, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (3) Comparison Scenario 2 v2 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_1_v2.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    yscale(range(35000 55000)) ///
    ytitle("Years") ///
	legend(off) ///
    name(boxplot_scenario_1_v2, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)
	
twoway ///
    (scatter LLE YLL, msize(0.2)) ///
    (lfit LLE YLL), ///
    xtitle("YLL") ///
    ytitle("LLE") ///
	legend(off) ///
    name(scatterfit_1_v2, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (4) Comparison Scenario 3 v2 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_2_v2.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    yscale(range(65000 80000)) ///
	legend(off) ///
    ytitle("Years") ///
    name(boxplot_scenario_2_v2, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL, msize(0.2)) ///
    (lfit LLE YLL), ///
	legend(off) ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_2_v2, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (4) Comparison Scenario 3 v2 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_3_v2.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    ytitle("Years") ///
	legend(off) ///
    name(boxplot_scenario_3_v2, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL, msize(0.2)) ///
    (lfit LLE YLL), ///
	legend(off) ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_3_v2, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (5) Comparison Scenario 4 v2 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_withyear_v2.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    yscale(range(35000 55000)) ///
	legend(off) ///
    ytitle("Years") ///
    name(boxplot_scenario_withyear_v2, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL, msize(0.2)) ///
    (lfit LLE YLL), ///
	legend(off) ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_withyear_v2, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (6) Comparison Scenario 5a v2 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_3a_v2.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    yscale(range(35000 55000)) ///
	legend(off) ///
    ytitle("Years") ///
    name(boxplot_scenario_3a_v2, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL, msize(0.2)) ///
    (lfit LLE YLL), ///
	legend(off) ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_3a_v2, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (7) Comparison Scenario 5b v2 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_3b_v2.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    yscale(range(35000 55000)) ///
	legend(off) ///
    ytitle("Years") ///
    name(boxplot_scenario_3b_v2, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL, msize(0.2)) ///
    (lfit LLE YLL), ///
	legend(off) ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_3b_v2, replace)
	
// (5) Correlation 
corr LLE YLL
spearman LLE YLL

// -- End of File -----------------------------------------------------
