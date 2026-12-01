*MILESTONE 1 – Importing Data;
 
libname project ".";

/* sample of Walmart Rawdata.csv (stores 1, 2 and 20, every 5th week) in place of the PROC IMPORT file */
data PROJECT.walmart;
infile datalines;
input Store Date :ddmmyy10. Weekly_Sales Holiday_Flag Temperature Fuel_Price CPI Unemployment;
format Date ddmmyy10.;
datalines;
1 05-02-2010 1643690.9 0 42.31 2.572 211.0963582 8.106
1 12-03-2010 1439541.59 0 57.79 2.667 211.3806429 8.106
1 16-04-2010 1466058.28 0 66.32 2.808 210.4887 7.808
1 21-05-2010 1399662.07 0 76.44 2.826 210.6170934 7.808
1 25-06-2010 1422711.6 0 84.34 2.653 211.3386526 7.808
1 30-07-2010 1371986.6 0 81.84 2.64 211.3699032 7.787
1 03-09-2010 1540163.53 0 81.21 2.577 211.5312479 7.787
1 08-10-2010 1508239.93 0 63.93 2.633 211.7467544 7.838
1 12-11-2010 1494479.49 0 59.61 2.728 212.003944 7.838
1 17-12-2010 1891034.93 0 49.84 2.869 211.4053124 7.838
1 21-01-2011 1327405.42 0 44.04 3.016 211.8272343 7.742
1 25-02-2011 1456800.28 0 62.9 3.065 213.535609 7.742
1 01-04-2011 1495064.75 0 59.17 3.524 214.8371664 7.682
1 06-05-2011 1629391.28 0 64.61 3.906 215.7960035 7.682
1 10-06-2011 1588948.32 0 83.13 3.648 215.0435229 7.682
1 15-07-2011 1455119.97 0 88.54 3.575 215.3611087 7.962
1 19-08-2011 1530761.43 0 89.94 3.554 215.6693107 7.962
1 23-09-2011 1380020.27 0 75.8 3.467 216.3758246 7.962
1 28-10-2011 1445249.09 0 66.57 3.372 217.6766791 7.866
1 02-12-2011 1584083.95 0 48.91 3.172 218.7147333 7.866
1 06-01-2012 1550369.92 0 49.01 3.157 219.7142581 7.348
1 10-02-2012 1802477.43 1 48.02 3.409 220.2651783 7.348
1 16-03-2012 1677472.78 0 64.74 3.734 221.2118132 7.348
1 20-04-2012 1521577.87 0 66.76 3.877 221.5640737 7.143
1 25-05-2012 1555444.55 0 77.22 3.561 221.744944 7.143
1 29-06-2012 1540421.49 0 84.88 3.286 221.8434 7.143
1 03-08-2012 1631135.79 0 86.11 3.417 221.9498642 6.908
1 07-09-2012 1661767.33 1 83.96 3.73 222.4390153 6.908
1 12-10-2012 1573072.81 0 62.99 3.601 223.3812965 6.573
2 05-02-2010 2136989.46 0 40.19 2.572 210.7526053 8.324
2 12-03-2010 1990483.78 0 57.56 2.667 211.037551 8.324
2 16-04-2010 1874957.94 0 68.07 2.808 210.1495463 8.2
2 21-05-2010 1896937.1 0 74.83 2.826 210.2768443 8.2
2 25-06-2010 1939927.09 0 86.26 2.653 210.9950134 8.2
2 30-07-2010 1804246.16 0 83.49 2.64 211.0264684 8.099
2 03-09-2010 1904608.09 0 81.83 2.577 211.1886931 8.099
2 08-10-2010 1849921.44 0 63.19 2.633 211.4044906 8.163
2 12-11-2010 1916812.74 0 59.69 2.728 211.6608975 8.163
2 17-12-2010 2609166.75 0 47.55 2.869 211.0645458 8.163
2 21-01-2011 1751384.9 0 41.4 3.016 211.4864691 8.028
2 25-02-2011 1833511.08 0 60.8 3.065 213.190421 8.028
2 01-04-2011 1800171.36 0 55.43 3.524 214.4886908 7.931
2 06-05-2011 1837743.6 0 61.48 3.906 215.4448709 7.931
2 10-06-2011 1929153.16 0 83.4 3.648 214.6964908 7.931
2 15-07-2011 1785187.29 0 89.83 3.575 215.0134426 7.852
2 19-08-2011 1844094.59 0 89.86 3.554 215.3229307 7.852
2 23-09-2011 1669299.78 0 75.58 3.467 216.0282356 7.852
2 28-10-2011 1769296.25 0 65.87 3.372 217.3251824 7.441
2 02-12-2011 1954952 0 48.74 3.172 218.3590319 7.441
2 06-01-2012 1799520.14 0 46.75 3.157 219.355063 7.057
2 10-02-2012 2103322.68 1 46.98 3.409 219.9049073 7.057
2 16-03-2012 1976082.13 0 63.68 3.734 220.8498468 7.057
2 20-04-2012 1847344.45 0 65.69 3.877 221.2021074 6.891
2 25-05-2012 1912791.09 0 78.19 3.561 221.3828029 6.891
2 29-06-2012 1881046.12 0 86.32 3.286 221.4813343 6.891
2 03-08-2012 1946104.64 0 90.22 3.417 221.5869799 6.565
2 07-09-2012 1898777.07 1 87.65 3.73 222.0747635 6.565
2 12-10-2012 1900745.13 0 60.97 3.601 223.0154263 6.17
20 05-02-2010 2401395.47 0 25.92 2.784 204.2471935 8.187
20 12-03-2010 2010974.84 0 43.82 2.818 204.5250598 8.187
20 16-04-2010 1985784.59 0 55.43 2.899 203.7307486 7.856
20 21-05-2010 1893736.9 0 60.38 2.958 203.8770235 7.856
20 25-06-2010 1973135.87 0 75.17 2.808 204.5675459 7.856
20 30-07-2010 1955896.59 0 76.03 2.781 204.605272 7.527
20 03-09-2010 2121561.41 0 75.5 2.715 204.7583566 7.527
20 08-10-2010 2060389.27 0 51.5 2.764 204.951982 7.484
20 12-11-2010 2187765.28 0 42.38 2.931 205.2098614 7.484
20 17-12-2010 2819193.17 0 24.07 3.14 204.6321194 7.484
20 21-01-2011 1781805.66 0 27.43 3.229 205.0460497 7.343
20 25-02-2011 1938608.52 0 33.2 3.274 206.6424093 7.343
20 01-04-2011 1927993.09 0 32.43 3.638 207.8823043 7.287
20 06-05-2011 2090838.44 0 53.41 4.046 208.7992595 7.287
20 10-06-2011 2135062.04 0 73.64 3.881 208.1535092 7.287
20 15-07-2011 2039875.75 0 74.88 3.76 208.5309337 7.274
20 19-08-2011 1990017.93 0 71.25 3.747 208.8424359 7.274
20 23-09-2011 1888119.7 0 62.15 3.711 209.4986126 7.274
20 28-10-2011 2065421.52 0 49.36 3.569 210.6918901 7.082
20 02-12-2011 2298776.83 0 46.32 3.452 211.6394306 7.082
20 06-01-2012 1964701.94 0 33.42 3.422 212.5711125 6.961
20 10-02-2012 2462978.28 1 33.47 3.64 213.1186138 6.961
20 16-03-2012 2064991.71 0 53.73 3.862 214.0167132 6.961
20 20-04-2012 1884427.84 0 60.11 4.027 214.3675045 7.139
20 25-05-2012 2114989 0 70.04 3.798 214.5499425 7.139
20 29-06-2012 2055952.61 0 74.15 3.506 214.6466757 7.139
20 03-08-2012 2094515.71 0 74.73 3.654 214.7433514 7.28
20 07-09-2012 2080529.06 1 76.36 3.911 215.2189573 7.28
20 12-10-2012 2162951.36 0 47.2 4 216.1150568 7.293
;
run;

*MILESTONE 2 – Data Cleaning;

data data_cleaning;
set project.walmart;
Store_Number = put(Store,2.);
drop Store;
Unemployment = Unemployment/100;
format Unemployment 8.4;
format date WEEKDATE.;
format weekly_sales dollar12.2;
format fuel_price dollar12.2;
format Unemployment PERCENTn.4;
format CPI 8.2;
rename Temperature = Temperature_in_Farrenheit;
run;
data cleaned;
retain store_number;
set data_cleaning;
run;
Title "Final Dataset";
proc print data=cleaned (obs=40);
run;
proc contents data = cleaned;
run;

proc means data = cleaned;
run;


*MILESTONE 3- EXPLORATORY ANALYSIS;

*PART 1. CREATE A NEW VARIABLE CALLED “YEAR” TO THE CLEANED DATASET BY USING THE YEAR FUNCTION;

Data cleaned_walmart;
Set cleaned;
Year=year(date);
run;

Title"Add a new variable 'year' to cleaned dataset";
Proc Print Data=cleaned_walmart (obs=5);
Run;

Proc Contents Data=cleaned_walmart;
run;

Proc Means Data=cleaned_walmart n nmiss mean median max min stddev maxdec=1;
run;

* PART 2. EXAMINE THE OVERALL SALES PERFORMANCE OVER YEARS;

Proc Means data=cleaned_walmart sum;
   var weekly_sales;
   class year;
run;

Proc sgplot data=cleaned_walmart;
title "Total Sales of walmart stores over three years";
vbar year /response= weekly_sales nofill barwidth=.25;
run;


*PART 3. WHO ARE THE TOP 5 STORES FOR EACH YEAR?;

*3.1 Sort the data set by year store, list the top 5 stores;

*3.2 Sorting the data by year and weekly_sales;
Proc sort data=cleaned_walmart;
by year descending weekly_sales;
run;

*3.3 Creating a rank variable for each year;
   data cleaned_walmart_ranked;
   set cleaned_walmart;
   by year;
   if first.year then rank=1;
   else rank+1;
run;

*3.4 Filtering the top 5 sales performance for each year and create a table for that;
proc sql;
   create table top5_walmart as
   select *
   from cleaned_walmart_ranked
   where rank <= 5
   order by year, rank;
quit;


proc print data=top5_walmart (keep=rank year store_number weekly_sales);
id rank year;
title"Top5 walmart stores from each year";
run;


*3.5 Creating a bar chart of top 5 Walmart stores by year;
proc sgplot data=top5_walmart;
   title 'Top 5 Walmart Stores by Year';
   vbar store_number / response=weekly_sales group=year groupdisplay=cluster
                 datalabel=rank;
   xaxis label="Top5 stores";
   yaxis label='Sales';
run;


*PART 4. GRAPHS AND CHARTS HELP TO EXPLORE THE OUTLIERS OF THE DATASET;

*4.1 Using proc mean to check the values of mean and median of each variable;

Proc Means Data=cleaned_walmart mean median max min stddev maxdec=1;
run;

*4.2 Based on the results, we want to check the normality of weekly_sales, temperate and CPI by creating histogram and Boxplot;

*4.2.1 Creating histogram and simple boxplot for the weekly_sales;
Title "Histogram of weekly_sales with a Normal Curve Overlaid";
Proc Sgplot Data=cleaned_walmart;
histogram weekly_sales/;
Density weekly_sales;
Run;

Title "Boxplot of weekly_sales";
Proc Sgplot data=cleaned_walmart;
hbox weekly_sales/ group=year;
run;

*4.2.2 Create histogram and simple boxplot for temperature_in_Farrenheit;
Title "Histogram of Temperature with a Normal Curve Overlaid";
Proc Sgplot Data=cleaned_walmart;
histogram temperature_in_Farrenheit;
Density temperature_in_Farrenheit;
Run;

Title "Boxplot of temperature";
Proc Sgplot data =cleaned_walmart;
vbox temperature_in_Farrenheit/group =year;
run;

*4.2.3 Create histogram and simple boxplot for CPI;
Title "Histogram of CPI with a Normal Curve Overlaid";
Proc Sgplot Data=cleaned_walmart;
histogram CPI;
Density CPI;
Run;

Title "Boxplot of CPI";
Proc Sgplot data =cleaned_walmart;
vbox CPI /group =year;
run;
