
 *---------------------------_Master
                                   *|Estimation****-----------------------------------
 
	
* Declare the panel structure
isid countrycode year
xtset countrycode year

* Generate the logarithm of migration flow if it does not already exist
capture confirm variable ln_mig
if _rc {
    gen ln_mig = ln(mig) if mig > 0
}

* Clear previously stored regression results
eststo clear


*--------------------------------------------------
* Model 1: Binary outlook variables, no controls
*--------------------------------------------------

xtreg ln_mig ///
    L.neg_outlook ///
    L.pos_outlook ///
	covid2020 ///
    covid2021 ///
    pr_neg ///
    c.year, ///
    fe vce(cluster countrycode)

estadd local Controls "Yes"
estadd local ContinuousOutlooks "No"
eststo model1

*--------------------------------------------------
* Model2: Binary and continuous outlook variables,
* no controls
*--------------------------------------------------

xtreg ln_mig ///
    L.neg_outlook ///
    L.pos_outlook ///
    L.inf_ir ///
    L.cci ///
	covid2020 covid2021 pr_neg ///
    c.year, ///
    fe vce(cluster countrycode)

estadd local Controls "Yes"
estadd local ContinuousOutlooks "Yes"
eststo model3
*--------------------------------------------------
* Model 3: Binary outlook variables with controls
*--------------------------------------------------

xtreg ln_mig ///
    L.neg_outlook ///
    L.pos_outlook ///
    L.gdppercapitappp__gap ///
    L.unr_imf_gap ///
	L.Fragile_index_gap ///
	covid2020 covid2021 pr_neg ///
    c.year, ///
	fe vce(cluster countrycode)

estadd local Controls "Yes"
estadd local ContinuousOutlooks "No"
eststo model2





*--------------------------------------------------
* Model 4: Binary and continuous outlook variables
* with controls
*--------------------------------------------------

xtreg ln_mig ///
    L.neg_outlook ///
    L.pos_outlook ///
    L.inf_ir ///
    L.cci ///
    L.gdppercapitappp__gap ///
    L.unr_imf_gap ///
	L.Fragile_index_gap ///
	covid2020 covid2021 pr_neg ///
    c.year, ///
    fe vce(cluster countrycode)

estadd local Controls "Yes"
estadd local ContinuousOutlooks "Yes"
eststo model4

	*gen reg_sample = e(sample)


esttab model1 model2 model3 model4 ///
    using "${rdir}\Table2_2_Regression_Results.rtf", ///
    replace ///
    rtf ///
    b(3) ///
    se(3) ///
    star(* 0.10 ** 0.05 *** 0.01) ///
    mtitles("(1)" "(2)" "(3)" "(4)") ///
    coeflabels( ///
        L.neg_outlook     "Negative outlook dummy (t-1)" ///
        L.pos_outlook     "Positive outlook dummy (t-1)" ///
        L.inf_ir          "Negative outlook index (t-1)" ///
        L.cci             "Consumer confidence index (t-1)" ///
        L.gdppercapitappp__gap   "GDP per capita gap (t-1)" ///
        L.unr_imf_gap     "Unemployment rate gap (t-1)") ///
    order( ///
        L.neg_outlook ///
        L.pos_outlook ///
        L.inf_ir ///
        L.cci ///
        L.gdppercapitappp__gap ///
        L.unr_imf_gap) ///
    drop(year _cons) ///
    stats(N N_g r2_w Controls ContinuousOutlooks, ///
        fmt(0 0 3) ///
        labels( ///
            "Observations" ///
            "Destination countries" ///
            "Within R-squared" ///
            "Control variables" ///
            "Continuous outlook measures")) ///
    title("Fixed-Effects Estimates of Migration Flows") ///
    addnotes( ///
        "The dependent variable is the logarithm of migration flow." ///
        "All explanatory variables are lagged by one year." ///
        "All specifications include destination-country fixed effects and a linear time trend." ///
        "Cluster-robust standard errors at the destination-country level are reported in parentheses." ///
        "* p<0.10, ** p<0.05, *** p<0.01") ///
    compress ///
    nogaps
	
	//Table 1
* Define the variables included in the summary statistics table
global summary_vars ///
    mig ///
    cci ///
    gdppercapitappp__gap ///
    unr_imf_gap ///
    inf_ir ///
    neg_outlook ///
    pos_outlook ///
	covid2020 ///
	covid2021 ///
	pr_neg ///
	Fragile_index_gap

* Calculate summary statistics
estpost summarize $summary_vars if reg_sample == 1

* Export the summary statistics table to Word
esttab . using "${rdir}\Table2_Summary_Statistics.rtf", ///
    cells("count(fmt(0)) mean(fmt(2)) sd(fmt(2)) min(fmt(2)) max(fmt(2))") ///
    collabels("Observations" "Mean" "Std. Dev." "Minimum" "Maximum") ///
    label ///
    nonumber ///
    noobs ///
    title("Table 1 Summary Statistics") ///
    replace
	
	