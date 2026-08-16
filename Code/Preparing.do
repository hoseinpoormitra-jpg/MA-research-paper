 *---------------------------_Master
                                   *|Preparing****-----------------------------------

	set more off
	
 import excel "${ddir}\Raw Data.xlsx", sheet("Sheet1") firstrow clear
 
 ****Preparing****
 
 ** Covid Dummy
 g covid2020=1 if year==2020
 replace covid2020=0 if year!=2020
 
  g covid2021=1 if year==2021
 replace covid2021=0 if year!=2021
 ** political relations
 g pr_neg=0 
 replace pr_neg=1 if ((year>2016 & year<2021) & countrycode==34)
 
 **Prospect indicators
 xtset countrycode year
 gen neg_outlook = (F.inf_ir> inf_ir) ///
    if !missing(F.inf_ir, inf_ir)
	
		
 gen pos_outlook = (cci > 100) if !missing(cci)
 
 
 