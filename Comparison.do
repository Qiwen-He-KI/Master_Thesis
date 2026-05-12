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


/// -------------------------- (A) Comparison based on same_age_same_incidence from 1963 to 2018 ---------------------------- ///

clear all

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\sim_results.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    title("Distribution of LLE and YLL") ///
    ytitle("Years") ///
    name(boxplot_same_age_incidence, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL) ///
    (lfit LLE YLL), ///
    title("Linear relationship between LLE and YLL") ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_same_age_incidence, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (B) Comparison based on same_age_same_incidence_long from 1933 to 2018 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_same_age_same_incidence_longer.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    title("Distribution of LLE and YLL") ///
    ytitle("Years") ///
    name(boxplot_same_age_incidence_l, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL) ///
    (lfit LLE YLL), ///
    title("Linear relationship between LLE and YLL") ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_same_age_incidence_l, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (C) Comparison Scenario 0 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_0.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    title("Distribution of LLE and YLL") ///
    ytitle("Years") ///
    name(boxplot_scenario_0, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL) ///
    (lfit LLE YLL), ///
    title("Linear relationship between LLE and YLL") ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_scenario_0, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (D) Comparison Scenario 1 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_1.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    title("Distribution of LLE and YLL") ///
    ytitle("Years") ///
    name(boxplot_scenario_1, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL) ///
    (lfit LLE YLL), ///
    title("Linear relationship between LLE and YLL") ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_scenario_1, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (E) Comparison Scenario 2 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_2.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    title("Distribution of LLE and YLL") ///
    ytitle("Years") ///
    name(boxplot_scenario_2, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL) ///
    (lfit LLE YLL), ///
    title("Linear relationship between LLE and YLL") ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_scenario_2, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (F) Comparison Scenario 3 ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_3.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    title("Distribution of LLE and YLL") ///
    ytitle("Years") ///
    name(boxplot_scenario_3, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL) ///
    (lfit LLE YLL), ///
    title("Linear relationship between LLE and YLL") ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_scenario_3, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (G) Comparison Scenario 0 plus ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_0_plus.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    title("Distribution of LLE and YLL") ///
    ytitle("Years") ///
    name(boxplot_scenario_0_plus, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL) ///
    (lfit LLE YLL), ///
    title("Linear relationship between LLE and YLL") ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_scenario_0_plus, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (H) Comparison Scenario 0 ultra ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_0_ultra.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    title("Distribution of LLE and YLL") ///
    ytitle("Years") ///
    name(boxplot_scenario_0_ultra, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL) ///
    (lfit LLE YLL), ///
    title("Linear relationship between LLE and YLL") ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_scenario_0_ultra, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (I) Comparison Scenario all constant ---------------------------- ///

// (1) Load data 
use "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_allconstant.dta", clear

* Inspect variables
describe LLE YLL
summarize LLE YLL

// (2) Paired t-test (Each row corresponds to one simulation)
ttest LLE == YLL

// (3) Box plots 
graph box LLE YLL, ///
    title("Distribution of LLE and YLL") ///
    ytitle("Years") ///
    name(boxplot_scenario_allconstant, replace)

// (4) Linear relationship 
reg LLE YLL

test (_cons = 0)
test (YLL = 1)

twoway ///
    (scatter LLE YLL) ///
    (lfit LLE YLL), ///
    title("Linear relationship between LLE and YLL") ///
    xtitle("YLL") ///
    ytitle("LLE") ///
    name(scatterfit_allconstant, replace)

// (5) Correlation 
corr LLE YLL
spearman LLE YLL

/// -------------------------- (1) Comparison Scenario all constant v2 ---------------------------- ///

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

/// -------------------------- (3) Comparison Scenario 2 v2 ---------------------------- ///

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

/// -------------------------- (5) Comparison Scenario 3a v2 ---------------------------- ///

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

/// -------------------------- (6) Comparison Scenario 3b v2 ---------------------------- ///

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

/// -------------------------- (7) Comparison Scenario 0 v2 ---------------------------- ///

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

/// -------------------------- (8) Comparison Scenario withyear v2 ---------------------------- ///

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


// -- End of File -----------------------------------------------------
