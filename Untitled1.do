clear

input str15 country y2008 y2009 y2010 y2011 y2012 y2013 y2014 y2015 y2016 y2017 y2018 y2019 y2020 y2021
"UK"            5133 3930 4801 4588 2607 2404 2440 2452 2874 3453 3387 4331 3126 4705
"Turkey"        . . . . . . . . 15539 17794 31922 42351 . .
"Australia"     1806 2156 2346 3007 3324 3728 3555 3489 2698 2746 2830 2641 1903 136
"US"            9255 10142 12246 12150 14967 15751 15936 16495 16584 14005 4539 4559 7747 4957
"Canada"        9476 9975 11209 11355 11770 16098 21143 15260 11430 11680 16810 25195 17290 34385
"Japan"         450 450 449 360 384 273 334 448 475 439 370 428 209 .
"South Korea"   242 152 217 229 211 250 243 253 293 410 351 273 215 .
"New Zealand"   197 206 269 264 278 306 387 314 313 343 340 301 112 .
"Europe"        12268 13477 14144 14653 17289 18225 17263 15402 21626 36532 30237 29363 23158 22377
end

reshape long y, i(country) j(year)

twoway ///
(line y year if country=="UK", lcolor(blue) lpattern(solid) msymbol(circle)) ///
(line y year if country=="Turkey", lcolor(red) lpattern(longdash) msymbol(square)) ///
(line y year if country=="Australia", lcolor(gs8) lpattern(dash) msymbol(triangle)) ///
(line y year if country=="US", lcolor(orange) lpattern(shortdash) msymbol(diamond)) ///
(line y year if country=="Canada", lcolor(navy) lpattern(dot) msymbol(Oh)) ///
(line y year if country=="Japan", lcolor(green) lpattern(dash_dot) msymbol(X)) ///
(line y year if country=="South Korea", lcolor(teal) lpattern(shortdash_dot) msymbol(plus)) ///
(line y year if country=="New Zealand", lcolor(brown) lpattern(longdash_dot) msymbol(T)) ///
(line y year if country=="Europe", lcolor(black) lpattern(solid) lwidth(medthick) msymbol(none)), ///
legend(cols(3) position(6) ring(1))
xlabel(2008(1)2021, angle(45)) ///
xtitle("Year") ///
ytitle("Number of visas") ///
title("Migration by Country, 2008-2021") ///
graphregion(color(white)) ///
plotregion(color(white))