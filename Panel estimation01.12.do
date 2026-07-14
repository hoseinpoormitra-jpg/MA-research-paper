
use E:\Migratrion CCI_OECD.dta
gen	     countrycode	=	33	if	location	=="AUS"
replace	 countrycode	=	20	if	location	=="AUT"
replace	 countrycode	=	1	if	location	=="BEL"
replace	 countrycode	=.		if	location	=="BRA"
replace	 countrycode	=	35	if	location	=="CAN"
replace	 countrycode	=	30	if	location	=="CHE"
replace	 countrycode	=.		if	location	=="CHL"
replace	 countrycode	=.		if	location	=="CHN"
replace	 countrycode	=.		if	location	=="COL"
replace	 countrycode	=.		if	location	=="CRI"
replace	 countrycode	=	3	if	location	=="CZE"
replace	 countrycode	=	5	if	location	=="DEU"
replace	 countrycode	=	4	if	location	=="DNK"
replace	 countrycode	=	9	if	location	=="ESP"
replace	 countrycode	=	6	if	location	=="EST"
replace	 countrycode	=	26	if	location	=="FIN"
replace	 countrycode	=	10	if	location	=="FRA"
replace	 countrycode	=	31	if	location	=="GBR"
replace	 countrycode	=	8	if	location	=="GRC"
replace	 countrycode	=	17	if	location	=="HUN"
replace	 countrycode	=.		if	location	=="IDN"
replace	 countrycode	=.		if	location	=="IND"
replace	 countrycode	=	7	if	location	=="IRL"
replace	 countrycode	=	28	if	location	=="ISR"
replace	 countrycode	=	12	if	location	=="ITA"
replace	 countrycode	=	36	if	location	=="JPN"
replace	 countrycode	=	37	if	location	=="KOR"
replace	 countrycode	=	15	if	location	=="LTU"
replace	 countrycode	=	16	if	location	=="LUX"
replace	 countrycode	=	14	if	location	=="LVA"
replace	 countrycode	=.		if	location	=="MEX"
replace	 countrycode	=	19	if	location	=="NLD"
replace	 countrycode	=	38	if	location	=="NZL"
replace	 countrycode	=	21	if	location	=="POL"
replace	 countrycode	=	22	if	location	=="PRT"
replace	 countrycode	=.		if	location	=="RUS"
replace	 countrycode	=	25	if	location	=="SVK"
replace	 countrycode	=	24	if	location	=="SVN"
replace	 countrycode	=	27	if	location	=="SWE"
replace	 countrycode	=	32	if	location	=="TUR"
replace	 countrycode	=	34	if	location	=="USA"
replace	 countrycode	=.		if	location	=="ZAF"


 g year=substr(time,1,4)
 
 by countrycode year, sort: egen CCI=mean(value)
 
 destring year, replace
 keep if year>2006
		  		table  year countrycode, c(mean CCI)
save

clear

use "E:\Migratrion\UN Rate youth1524.dta"


g	    countrycode =	33	if	country	=="Australia"
replace	countrycode	=	20	if	country	=="Austria"
replace	countrycode	=	1	if	country	=="Belgium"
replace	countrycode	=	2	if	country	=="Bulgaria"
replace	countrycode	=	35	if	country	=="Canada"
replace	countrycode	=	11	if	country	=="Croatia"
replace	countrycode	=	13	if	country	=="Cyprus"
replace	countrycode	=	3	if	country	=="Czechia"
replace	countrycode	=	4	if	country	=="Denmark"
replace	countrycode	=	6	if	country	=="Estonia"
replace	countrycode	=	26	if	country	=="Finland"
replace	countrycode	=	10	if	country	=="France"
replace	countrycode	=	5	if	country	=="Germany"
replace	countrycode	=	8	if	country	=="Greece"
replace	countrycode	=	17	if	country	=="Hungary"
replace	countrycode	=	28	if	country	=="Iceland"
replace	countrycode	=	39	if	country	=="Iran, Islamic Republic of"
replace	countrycode	=	7	if	country	=="Ireland"
replace	countrycode	=	12	if	country	=="Italy"
replace	countrycode	=	36	if	country	=="Japan"
replace	countrycode	=	37	if	country	=="Korea, Republic of"
replace	countrycode	=	14	if	country	=="Latvia"
replace	countrycode	=	15	if	country	=="Lithuania"
replace	countrycode	=	16	if	country	=="Luxembourg"
replace	countrycode	=	18	if	country	=="Malta"
replace	countrycode	=	19	if	country	=="Netherlands"
replace	countrycode	=	38	if	country	=="New Zealand"
replace	countrycode	=	29	if	country	=="Norway"
replace	countrycode	=	21	if	country	=="Poland"
replace	countrycode	=	22	if	country	=="Portugal"
replace	countrycode	=	23	if	country	=="Romania"
replace	countrycode	=	25	if	country	=="Slovakia"
replace	countrycode	=	24	if	country	=="Slovenia"
replace	countrycode	=	9	if	country	=="Spain"
replace	countrycode	=	27	if	country	=="Sweden"
replace	countrycode	=	30	if	country	=="Switzerland"
replace	countrycode	=	32	if	country	=="Türkiye"
replace	countrycode	=	31	if	country	=="United Kingdom"
replace	countrycode	=	34	if	country	=="United States"

save "E:\Migratrion\UN Rate youth1524.dta"

Clear
 use 
 
 ** Covid Dummy
 g covid1y=1 if year==2020
 replace covid1y=0 if year!=2020
 
  g covid2y=1 if (year==2020 | year==2021)
 replace covid2y=0 if (year!=2020 & year!=2021)
 
 ** political relations
 g pr_neg=0 
 replace pr_neg=1 if ((year>2015 & year<2021) & countrycode==34)
 *replace pr_neg=1 if (year>2011 & countrycode==35)
  replace pr_neg=1 if ((year>2011 & year<2016) & countrycode==31)

   g pr_pos=0 
 replace pr_pos=1 if ((year>2015 & year<2020) & countrycode!=34)

    g pr_pos2y=0 
 replace pr_pos2y=1 if ((year>2015 & year<2018) & countrycode!=34)

drop pr_neg
drop pr_pos
drop pr_pos2y
drop politic

g politic=0
replace politic=1 if ((year>2015 & year<2020) & countrycode!=34)
replace politic=-1 if ((year>2015) & countrycode==34)

g pos_politics=0
replace politic=1 if ((year>2015 & year<2020) & countrycode!=34)

g neg_politics=0
replace politic=1 if ((year>2015) & countrycode==34) 
replace politic=1 if ((year>2011 & year<2015) & countrycode==31)
replace politic=1 if ((year>2013 & year<2016) & countrycode==35)

drop 
 **Prospect indicator 
 
 g p_IR_inf=-1 if (year==2008 | year==2010 | year==2011  | year==2012  | year==2013  | year==2017 | year==2018 | year==2019 | year==2020 | year==2021)
 replace p_IR_inf=1 if (year==2009 | year==2014 | year==2015  | year==2016)

  g p_IR_gdp=-1 if (year==2008 | year==2011 | year==2012  | year==2015  | year==2017  | year==2018 | year==2019 | year==2020)
 replace p_IR_gdp=1 if (year==2009 | year==2010 | year==2013  | year==2014 | year==2016 | year==2021)
 
 
 g p_IR_inf_pos=1 if p_IR_inf==1
 replace p_IR_inf_pos=0 if p_IR_inf==-1
 
  g p_IR_inf_neg=1 if p_IR_inf==-1
 replace p_IR_inf_neg=0 if p_IR_inf==1
 
  g p_IR_gdp_pos=1 if p_IR_gdp==1
 replace p_IR_gdp_pos=0 if p_IR_gdp==-1
 
  g p_IR_gdp_neg=1 if p_IR_gdp==-1
 replace p_IR_gdp_neg=0 if p_IR_gdp==1
 
 
 
 g cci_unit=cci/abs(cci)
 
  g cci_unit_pos=1 if cci_unit==1
 replace cci_unit_pos=0 if cci_unit==-1
 
  g cci_unit_neg=1 if cci_unit==-1
 replace cci_unit_neg=0 if cci_unit==1
 
 
 ***Estimation_01.08.29
   xtset countrycode year
   
 regress mig p_IR_inf_neg cci_unit_pos i.year i.countrycode
  				outreg2 using "E:\Migratrion\Excels\Results_01.08.29_Correlation.xls"
 
 regress mig p_IR_inf_neg i.countrycode
 				outreg2 using "E:\Migratrion\Excels\Results_01.08.29_Correlation.xls"

 regress mig p_IR_inf_neg cci_unit_pos i.countrycode
 				outreg2 using "E:\Migratrion\Excels\Results_01.08.29_Correlation.xls", append
				
 regress mig p_IR_inf_pos cci_unit_neg i.countrycode
 				outreg2 using "E:\Migratrion\Excels\Results_01.08.29_Correlation.xls", append

  ***/// Corellation between mig & mig(-1)
   tabulate year, generate(yr)

    reg mig l.mig
    reg mig l.mig year*
    reg mig l.mig year*, robust

 g lnmig=ln(mig)
    reg lnmig l.lnmig
    reg lnmig l.lnmig year*
    reg lnmig l.lnmig year*, robust
	
  ***/// Decision on systen GMM or difference GMM
  //ln migration
  
    *OLS
	reg lnmig l.lnmig p_IR_inf_neg cci_unit_pos year*, robust
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff.xls"

	*Fixed Effects
	xtreg lnmig l.lnmig p_IR_inf_neg cci_unit_pos year*, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff.xls", append

	*One-Step & two-step Diff. GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff.xls", append

	//migration				
    *OLS
	reg mig l.mig p_IR_inf_neg cci_unit_pos yr*, robust
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff1.xls", append

	*Fixed Effects
	xtreg mig l.mig p_IR_inf_neg cci_unit_pos yr*, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff1.xls", append

	*One-Step & two-step Diff. GMM
	xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos yr*, gmm(l.mig, collapse) iv(yr*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff1.xls", append

    xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos yr*, gmm(l.mig, collapse) iv(yr*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff1.xls", append

  	*One-Step & two-step System GMM
	xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos yr*, gmm(l.mig, collapse) iv(yr*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff1.xls", append

    xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos yr*, gmm(l.mig, collapse) iv(yr*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff1.xls", append

	//migration	/p_IR_gdp_neg			
    *OLS
	reg mig l.mig p_IR_gdp_neg cci_unit_pos year*, robust
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff2.xls"

	*Fixed Effects
	xtreg mig l.mig p_IR_gdp_neg cci_unit_pos year*, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff2.xls", append

	*One-Step & two-step Diff. GMM
	xtabond2 mig l.mig p_IR_gdp_neg cci_unit_pos year*, gmm(l.mig, collapse) iv(p_IR_gdp_neg cci_unit_pos year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff2.xls", append

    xtabond2 mig l.mig p_IR_gdp_neg cci_unit_pos year*, gmm(l.mig, collapse) iv(p_IR_gdp_neg cci_unit_pos year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff2.xls", append

  	*One-Step & two-step System GMM
	xtabond2 mig l.mig p_IR_gdp_neg cci_unit_pos year*, gmm(l.mig, collapse) iv(p_IR_gdp_neg cci_unit_pos year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff2.xls", append

    xtabond2 mig l.mig p_IR_gdp_neg cci_unit_pos year*, gmm(l.mig, collapse) iv(p_IR_gdp_neg cci_unit_pos year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff2.xls", append

  //ln migration/p_IR_gdp_neg
  
    *OLS
	reg lnmig l.lnmig p_IR_gdp_neg cci_unit_pos year*, robust
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff3.xls"

	*Fixed Effects
	xtreg lnmig l.lnmig p_IR_gdp_neg cci_unit_pos year*, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff3.xls", append

	*One-Step & two-step Diff. GMM
	xtabond2 lnmig l.lnmig p_IR_gdp_neg cci_unit_pos year*, gmm(l.lnmig, collapse) iv(p_IR_gdp_neg cci_unit_pos year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff3.xls", append

    xtabond2 lnmig l.lnmig p_IR_gdp_neg cci_unit_pos year*, gmm(l.lnmig, collapse) iv(p_IR_gdp_neg cci_unit_pos year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff3.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_gdp_neg cci_unit_pos year*, gmm(l.lnmig, collapse) iv(p_IR_gdp_neg cci_unit_pos year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff3.xls", append

    xtabond2 lnmig l.lnmig p_IR_gdp_neg cci_unit_pos year*, gmm(l.lnmig, collapse) iv(p_IR_gdp_neg cci_unit_pos year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff3.xls", append
					
					
  //migration/control var
  
    *OLS
	reg mig l.mig p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, robust
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls"

	*Fixed Effects
	xtreg mig l.mig p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

	*One-Step & two-step Diff. GMM
	xtabond2 mig l.mig p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, gmm(l.mig, collapse) iv(year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

    xtabond2 mig l.mig p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, gmm(l.mig, collapse) iv(year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

  	*One-Step & two-step System GMM
	xtabond2 mig l.mig p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, gmm(l.mig, collapse) iv(year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

    xtabond2 mig l.mig p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, gmm(l.mig, collapse) iv(year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append
	
    *OLS
	reg mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, robust
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls"

	*Fixed Effects
	xtreg mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

	*One-Step & two-step Diff. GMM
	xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, gmm(l.mig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

    xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, gmm(l.mig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

  	*One-Step & two-step System GMM
	xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, gmm(l.mig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

    xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, gmm(l.mig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append	
	

	    *OLS
	reg mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, robust
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

	*Fixed Effects
	xtreg mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

	*One-Step & two-step Diff. GMM
	xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.mig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

    xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.mig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

  	*One-Step & two-step System GMM
	xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.mig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append

    xtabond2 mig l.mig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.mig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff4.xls", append	


	    *OLS
	reg lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, robust
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff5.xls"

	*Fixed Effects
	xtreg lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos year*, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff5.xls", append

	*One-Step & two-step Diff. GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff5.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff5.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff5.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff5.xls", append	

					


	*One-Step & two-step Diff. GMM
	xtabond2 lnmig l.lnmig p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff6.xls"

    xtabond2 lnmig l.lnmig p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff6.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff6.xls", append

    xtabond2 lnmig l.lnmig p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_gdp_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff6.xls", append

					
***//covid1
					
	*One-Step & two-step Diff. GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls"

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append					
					
***//covid2

	*One-Step & two-step Diff. GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append	

***//covid1/gdp2015

	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid1y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append					
					
***//covid2/gdp2015

	*One-Step & two-step Diff. GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_imf_gap covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append
					
***//covid1/uradvgap
					
	g unr_advedu_GAP=unr_ir_advedu-unr_advedu	
	
		xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append					
					
***//covid2/uradvgap

	*One-Step & two-step Diff. GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapitappp__gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append
					
					
***//covid1/gdp2015/uradvgap
					
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid1y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append					
					
***//covid2/gdp2015/uradvgap
	*One-Step & two-step Diff. GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

  	*One-Step & two-step System GMM
	xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan robust small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

    xtabond2 lnmig l.lnmig p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg cci_unit_pos gdppercapita_2015cons_gap unr_advedu_GAP covid2y pr_neg pr_pos countrycode year*, equation(level)) nodiffsargan twostep robust orthogonal small
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append

					
					
	gen p_IR_inf_neg1 = p_IR_inf_neg[_n-1]	
	gen cci_unit_pos1 = cci_unit_pos[_n-1]
	
	bysort countrycode (year): gen p_IR_inf_neg11 = p_IR_inf_neg[_n-1]
	bysort countrycode (year): gen cci_unit_pos11 = cci_unit_pos[_n-1]

		bysort countrycode (year): gen gdppercapita_2015cons_gap11 = gdppercapita_2015cons_gap[_n-1]
		bysort countrycode (year): gen unr_imf_gap11 = unr_imf_gap[_n-1]
		bysort countrycode (year): gen gdppercapitappp__gap11 = gdppercapitappp__gap[_n-1]
		bysort countrycode (year): gen unr_advedu_GAP11 = unr_advedu_GAP[_n-1]

	unr_advedu_GAP
gdppercapitappp__gap
					
    xtabond2 lnmig l.lnmig p_IR_inf_neg11 cci_unit_pos11 gdppercapitappp__gap11 unr_advedu_GAP11 covid1y politic year*, gmm(l.lnmig, collapse) iv(p_IR_inf_neg11 cci_unit_pos11 gdppercapitappp__gap11 unr_advedu_GAP11 covid1y politic year*) nodiffsargan twostep robust orthogonal small 
					outreg2 using "E:\Migratrion\Excels\01.08.29_sys or diff7.xls", append
					
g 	prospect_GAP=p_IR_inf_neg+cci_unit_pos			
					
    xtabond2 lnmig l.lnmig prospect_GAP gdppercapita_2015cons_gap unr_imf_gap covid1y politic year*, gmm(l.lnmig, collapse) iv(prospect_GAP gdppercapita_2015cons_gap unr_imf_gap covid1y politic year*) nodiffsargan twostep robust orthogonal small 
					
    xtabond2 mig l.mig prospect_GAP gdppercapita_2015cons_gap unr_imf_gap covid1y politic year*, gmm(l.mig, collapse) iv(prospect_GAP gdppercapita_2015cons_gap unr_imf_gap covid1y politic year*) nodiffsargan twostep robust orthogonal small 					
					

	reghdfe mig l.prospect_GAP l.gdppercapita_2015cons_gap l.unr_imf_gap covid1y politic, absorb(year) vce(cluster countrycode)

	xtreg lnmig l.lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 covid2y year, fe i(countrycode)
	
	xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 covid2y year if, fe i(countrycode)					
		unr_advedu_GAP			
					
***Final

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 covid1y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls"
					
					
g europ=0
replace europ=1 if (countrycode>0 & countrycode<31)

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 covid2y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append
				g tavan2=	p_IR_inf_neg11^2
xtreg lnmig p_IR_inf_neg11 tavan2 cci_unit_pos11 unr_imf_gap11 gdppercapitappp__gap11 covid1y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 gdppercapitappp__gap11 covid2y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 gdppercapita_2015cons_gap11 covid1y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 gdppercapita_2015cons_gap11 covid2y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_advedu_GAP11 gdppercapita_2015cons_gap11 covid1y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_advedu_GAP11 gdppercapita_2015cons_gap11 covid2y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_advedu_GAP11 covid1y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_advedu_GAP11 covid2y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append
					
xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_advedu_GAP11 gdppercapitappp__gap11 covid1y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_advedu_GAP11 gdppercapitappp__gap11 covid2y politic year, vce (robust) fe i(countrycode)					
					outreg2 using "E:\Migratrion\Excels\01.08.29_final.xls", append
					**ALL
 
												
												
****///01.12 


g 	gdp_GAP=gdp_pc_ppp_c2017 - gdp_pc_ppp_c2017_iran	
g 	ur_GAP_imf=	ur_imf - ur_imf_ir	
g 	ur_adv_GAP_lfs=ur_adv_ir_lfs - ur_adv_ILO	
g 	ur_adv_GAP_ilo=ur_adv_ir_ilo - ur_adv_ILO			

g 	ur_1529_GAP_lfs=ur_1524_ir_lfs - ur_1524_ilo
g 	ur_1529_GAP_ilo=ur_1524_ir_ilo - ur_1524_ilo	

g fs_total_GAP=iran_total - total
g fs_e1_GAP=iran_e1economy - e1economy
g fs_e2_GAP=iran_e2economicinequality - e2economicinequality
g fs_e3_GAP=iran_e3humanflightandbraindrain - e3humanflightandbraindrain
g fs_c3_GAP=iran_c3groupgrievance - c3groupgrievance
g fs_pa_GAP=iran_p1statelegitimacy - p1statelegitimacy
     	
g share_pop_foreignborn=pop_foreignborn/pop/1000000

  g cci_pos=cci if cci_unit==1
 replace cci_pos=0 if cci_unit==-1
 
   g dif_inf_ir_unit=dif_inf_ir/abs(dif_inf_ir)

  g dif_inf_ir_neg=dif_inf_ir if dif_inf_ir_unit==1
 replace dif_inf_ir_neg=0 if dif_inf_ir_unit==-1	
 
bysort countrycode (year): gen cci_pos11 = cci_pos[_n-1]
bysort countrycode (year): gen dif_inf_ir_neg11 = dif_inf_ir_neg[_n-1]
bysort countrycode (year): gen gdp_GAP11 = gdp_GAP[_n-1]
bysort countrycode (year): gen ur_adv_GAP_lfs11 = ur_adv_GAP_lfs[_n-1]
bysort countrycode (year): gen ur_1529_GAP_lfs11 = ur_1529_GAP_lfs[_n-1]
bysort countrycode (year): gen ur_GAP_imf11 = ur_GAP_imf[_n-1]

bysort countrycode (year): gen p_IR_inf_pos11 = p_IR_inf_pos[_n-1]
bysort countrycode (year): gen cci_unit_neg11 = cci_unit_neg[_n-1]


p_IR_inf_pos11 cci_unit_neg11


 g lnpopiranian=ln(pop_iranian)
 g lnpop_foreignborn=ln(pop_foreignborn)
g 	ur_GAP_imf=	ur_imf_ir- ur_imf
	
xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 ur_GAP_imf  covid1y politic, vce (robust) fe i(countrycode)

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11  covid1y politic year, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12.xls"
					
xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 gdp_GAP covid1y politic year, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12.xls", append
				
xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 ur_adv_GAP_lfs covid1y politic year, vce (robust) fe i(countrycode)	
					outreg2 using "E:\Migratrion\Excels\01.12.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 ur_1529_GAP_lfs covid1y politic year, vce (robust) fe i(countrycode)	
					outreg2 using "E:\Migratrion\Excels\01.12.xls", append
				
xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 fs_e1_GAP covid1y politic year, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12.xls", append

					xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 fs_total_GAP covid1y politic year, vce (robust) fe i(countrycode)


xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 covid1y politic year if europ==1, vce (robust) fe i(countrycode)
						outreg2 using "E:\Migratrion\Excels\01.12.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 covid1y politic year if europ==0, vce (robust) fe i(countrycode)
						outreg2 using "E:\Migratrion\Excels\01.12.xls", append
						
xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 lnpopiranian covid1y politic year, vce (robust) fe i(countrycode)
						outreg2 using "E:\Migratrion\Excels\01.12.xls", append
						
xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 unr_imf_gap11 lnpopiranian covid1y politic year, vce (robust) fe i(countrycode)
						outreg2 using "E:\Migratrion\Excels\01.12.xls", append
						
	g positive=p_IR_inf_pos11^2					
	g p_IR_inf_pos112=p_IR_inf_pos11^2					
	
xtreg lnmig p_IR_inf_pos11  p_IR_inf_pos112 unr_imf_gap11 covid1y politic year, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12_2.xls"						

pos_neg=cci_unit_pos11+p_IR_inf_neg11 
neg_pos=cci_unit_neg11+p_IR_inf_pos11
pos_pos=cci_unit_pos11+


	xtabond2 lnmig l.lnmig p_IR_inf_pos11 cci_unit_neg11 cci_unit_pos gdp_GAP ur_GAP_imf covid1y politic countrycode year*, gmm(l.lnmig, collapse) iv(year*) nodiffsargan robust small

	
xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 covid1y politic, fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12.09.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 ur_adv_GAP_ilo covid1y politic, vce (robust) fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12.09.xls", append
					
xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 ur_1529_GAP_lfs covid1y politic, fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12.09.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 ur_GAP_imf gdp_GAP covid1y politic, fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12.09.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 ur_GAP_imf fs_c3_GAP covid1y politic,  fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12.09.xls", append

xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 ur_GAP_imf lnpopiranian covid1y politic,  fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12.09.xls", append
					
xtreg lnmig p_IR_inf_neg11 cci_unit_pos11 ur_GAP_imf gdp_GAP covid1y politic if europ==1, fe i(countrycode)
					outreg2 using "E:\Migratrion\Excels\01.12.09.xls", append





