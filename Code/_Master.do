*-------------------------------------------------------------------------------
*			Master Do-file  

*	"Do Prospects Matter for Migration Decisions? Evidence from Iran"
*	Author:	Mitra Hosseinpour
*-------------------------------------------------------------------------------
	


	macro def wdir "C:\Users\hosei\Desktop\SFU\MA research paper"
	macro def ddir "${wdir}\Data"
	macro def rdir "${wdir}\Result"
	macro def pdir "${wdir}\Report"
	macro def cdir "${wdir}\Code"

	set more off

	
	macro def gregion "graphregion(fcolor(white))"
	macro def 	groptions 	" replace"
	graph set window fontface "Times New Roman"
	macro def	grext		".png"
	
*--------------------- Prepare -------------------------------------------------
	
	*Prepare
		do "${cdir}\Preparing" 
	
	*Labeling
		do "${cdir}\Labeling"
	
		
					save "${ddir}\prepared_data.dta", replace
*---------------------------Analysis--------------------------------------------
	*Tables
		*do "${cdir}\Tables" 

	*Graph
		do "${cdir}\Figures" 
	*Regression
		do "${cdir}\Estimation"
		
	
		
