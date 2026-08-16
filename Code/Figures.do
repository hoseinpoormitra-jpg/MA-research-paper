 *---------------------------_Master
                                   *|Figures****-----------------------------------
 
	 //Figure  1.1
	preserve

	* Keep the 38 destination countries and the years shown in the figure
	keep if inrange(countrycode, 1, 38)
	keep if inrange(year, 2008, 2019)

	* Calculate the total number of visas across all destination countries by year
	collapse (sum) total_visas = mig, by(year)

	* Express the total number of visas in thousands
	gen total_visas_thousand = total_visas / 1000

	* Create integer labels for the bars
	gen visa_label = string(round(total_visas_thousand), "%9.0f")

	* Set the vertical position of the labels inside the bars
	gen label_position = total_visas_thousand * 0.55

	* Create the bar chart and add a quadratic trend line
	twoway ///
		(bar total_visas_thousand year, ///
			barwidth(0.35) ///
			fcolor(gold) ///
			lcolor(gold)) ///
		(scatter label_position year, ///
			msymbol(none) ///
			mlabel(visa_label) ///
			mlabposition(0) ///
			mlabcolor(black) ///
			mlabsize(medsmall)), ///
		xlabel(2008(1)2019, angle(0)) ///
		ylabel(0(20)120, angle(horizontal)) ///
		yscale(range(0 120)) ///
		xtitle("") ///
		ytitle("Number of Visas (Thousands)") ///
		legend(off) ///
		graphregion(color(white)) ///
		plotregion(color(white)) ///
		name(total_visas_graph, replace)

	* Export the graph as a high-resolution PNG file
	graph export "${rdir}\Figure1_1_Total_Visas.png", replace width(2400)

	restore

	//Figure 2.2
	preserve

* Keep the relevant years and variables
keep if inrange(year, 2008, 2021)
keep year inf_ir expected_inf_ir

* Create one observation per year
collapse (mean) inf_ir expected_inf_ir, by(year)

* Sort observations by year
sort year

* Plot realized and expected inflation in Iran
twoway ///
    (connected inf_ir year, ///
        lcolor(navy) ///
        mcolor(navy) ///
        lwidth(medium) ///
        msymbol(O) ///
        msize(small)) ///
    (connected expected_inf_ir year ///
        if year >= 2016 & !missing(expected_inf_ir), ///
        lcolor(red) ///
        mcolor(red) ///
        lwidth(medium) ///
        msymbol(O) ///
        msize(small)), ///
    xlabel(2008(1)2021, angle(0)) ///
    ylabel(0(5)50, angle(horizontal)) ///
    yscale(range(0 50)) ///
    xtitle("Year") ///
    ytitle("Inflation (Percent)") ///
    legend(order( ///
        1 "Realized Inflation" ///
        2 "Expected Inflation") ///
        position(11) ring(0) cols(1)) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    name(inflation_comparison, replace)

* Export the figure
graph export "${rdir}\Figure2_2_Expectedinflation_vs _Realizedinflation.png", replace width(2400)

restore