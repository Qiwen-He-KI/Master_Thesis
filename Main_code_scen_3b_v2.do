// Filename..: Main_code_scen_3b_v2
// Study.....: Master's Thesis
// Author....: Qiwen He
// Date......: 2026/03/12
// Updated...: "date" by "whom"
// Purpose...: The code to generate data and do LLE and YLL calculation (scenario 5b)
// Note......:
// --------------------------------------------------------------------// Data used...:
// Data created:
//---------------------------------------------------------------------// Stata Version: Stata 18.0/BE
// --------------------------------------------------------------------
// -- Main program ----------------------------------------------------

clear
global datadir_scen_allconstant "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\Simulated_Data\scenario_allconstant_v2_1000"
global datadir "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\Simulated_Data\scenario_3b_v2"
global datas "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\Simulated_Data\scenario_3b_v2\scenario_3b_1933_2018_v2"
global dodir   "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Code"
global results "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_3b_v2.dta"

// (1) Define parameters 
local miss_young 0.1
local miss_old   0.2

cd "$datadir_scen_allconstant"

// (2) Call the Missclass file
local files_scen_allconstant : dir "$datadir_scen_allconstant" files "*.dta"
local i 1

foreach f of local files_scen_allconstant {
    
    di "=============================="
    di "Missclass on `f'"
    di "=============================="
    
    use "`f'", clear
	local rep `i'
	local i = `i' + 1
	
    quietly do "$dodir/Missclass_b.do" `miss_young' `miss_old' `rep' 

}

// (3) Calculate LLE and YLL for every simulation dataset
cd "$datadir"

capture confirm file "$results"
if !_rc {
    di as txt "Existing results file found. Deleting..."
    erase "$results"
}

local files : dir "$datadir" files "*.dta"

foreach f of local files {
    
    di "=============================="
    di "Running analysis on `f'"
    di "=============================="
    
    use "`f'", clear
    local simfile "`f'"
	
    quietly do "$dodir/LLE_YLL_Calculation_allconstant_v2.do" `simfile'

}

// -- End of File -----------------------------------------------------
