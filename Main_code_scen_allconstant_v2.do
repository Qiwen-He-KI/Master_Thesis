// Filename..: Main_code_scen_allconstant_v2
// Study.....: Master's Thesis
// Author....: Qiwen He
// Date......: 2026/02/12
// Updated...: "date" by "whom"
// Purpose...: The code to run the simulation for several times with everything constant (scenario_allconstant)
// Note......:
// --------------------------------------------------------------------// Data used...:
// Data created:
//---------------------------------------------------------------------// Stata Version: Stata 18.0/BE
// --------------------------------------------------------------------
// -- Main program ----------------------------------------------------

clear
global datadir "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\Simulated_Data\scenario_allconstant_v2_1000"
global datas "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\Simulated_Data\scenario_allconstant_v2_1000\scenario_allconstant_1933_2018_v2"
global dodir   "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Code"
global results "P:\SweCan\Site_specific\Qiwen_YLL\Qiwen_Thesis\Data\results_scenario_allconstant_v2_1000.dta"

// (1) Define parameters 
local obs       1800
local age_mean  71
local age_sd    12
local start_y   1933
local beta_age  0
local beta_diag 0

// (2) Call the simulation file
set seed 2026
forvalues i = 1/1000{

    di "=============================="
    di "Simulation `i'"
    di "=============================="
	
	local rep `i'
	
	quietly do "$dodir/Simulation_scen_allconstant_v2.do" `obs' `age_mean' `age_sd' `rep' `start_y' `beta_age' `beta_diag'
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
