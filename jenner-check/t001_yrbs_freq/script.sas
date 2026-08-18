/* Final Project -- adapted for Jenner compatibility bundle */
/* Source: Final Project.sas (D-Lagos-Masters/Case-Study), lines 1-89 */
/* Original imported yrbs2019.sas7bdat via a hardcoded local libname:
     libname s '/home/u61014676/ANA 625/Data/Project';
     data project; set s.yrbs2019; run;
   Here we build the same six YRBS-coded columns (Q28, Q2, QNILLICT, Q41,
   Q95, Q98) from inline DATALINES instead -- values follow the CDC YRBS
   2019 coding scheme the script itself uses. The runner uploads only SAS
   source text, so a bundled sibling data file would never reach the API. */

data project;
	input Q28 Q2 QNILLICT Q41 Q95 Q98;
	datalines;
1 1 2 1 1 2
2 2 1 3 4 1
1 1 2 2 7 2
3 2 2 1 1 1
1 1 1 4 8 2
1 2 2 1 2 2
4 1 2 5 3 1
1 2 1 1 1 2
2 1 2 2 6 1
1 1 2 1 5 2
1 2 2 3 1 2
5 1 1 6 2 1
1 1 2 1 8 2
2 2 2 2 4 2
1 1 2 1 1 1
3 2 1 7 3 2
1 1 2 1 7 2
1 2 2 4 1 1
2 1 2 1 2 2
1 2 2 1 6 2
1 1 1 2 1 1
4 2 2 1 5 2
1 1 2 3 8 2
1 2 2 1 1 2
5 1 2 1 4 1
;
run;

proc contents data=project; run;

/* Checking Data and Variables */
proc print data=project (firstobs=1 obs=25); run;

proc freq data= project;
	table Q28;
	title "Suicide";
run;

proc freq data= project;
	table Q2;
	title "Gender";
run;

proc freq data= project;
	table QNILLICT;
	title "Drug Use";
run;

proc freq data= project;
	table Q41;
	title "Current Alcohol";
run;

proc freq data= project;
	table Q95;
	title "Exercise";
run;

proc freq data= project;
	table Q98;
	title "Concentration";
run;

/* Cleaning Data */
data df; set project;
	where Q28 in (1, 2, 3, 4, 5)
		and Q2 in (1, 2)
		and QNILLICT in (1, 2)
		and Q41 in (1, 2, 3, 4, 5, 6, 7)
		and Q95 in (1, 2, 3, 4, 5, 6, 7, 8)
		and Q98 in (1, 2);

	if Q28 = 1 then SUICIDE = 0; /* not attempted suicide during the past 12mo */
	if Q28 = 2 then SUICIDE = 1; /* attempted suicide during the past 12mo*/
	if Q28 = 3 then SUICIDE = 1;
	if Q28 = 4 then SUICIDE = 1;
	if Q28 = 5 then SUICIDE = 1;

	if Q2 = 1 then GENDER = 0; /* female */
	if Q2 = 2 then GENDER = 1; /* male */

	if QNILLICT = 2 then DRUGUSE = 0; /* not used illicit drugs */
	if QNILLICT = 1 then DRUGUSE = 1; /* used illicit drugs */

	if Q41 = 1 then ALCOHOLUSE = 0; /* not had a drink within the last 30 days */
	if Q41 = 2 then ALCOHOLUSE = 1;
	if Q41 = 3 then ALCOHOLUSE = 1;
	if Q41 = 4 then ALCOHOLUSE = 1;
	if Q41 = 5 then ALCOHOLUSE = 1;
	if Q41 = 6 then ALCOHOLUSE = 1;
	if Q41 = 7 then ALCOHOLUSE = 1;

	if Q95 = 1 then EXCERCISE = 0; /* not exercised during last 7 days to tone/strengthen muscles */
	if Q95 = 2 then EXCERCISE = 1;
	if Q95 = 3 then EXCERCISE = 1;
	if Q95 = 4 then EXCERCISE = 1;
	if Q95 = 5 then EXCERCISE = 1;
	if Q95 = 6 then EXCERCISE = 1;
	if Q95 = 7 then EXCERCISE = 1;
	if Q95 = 8 then EXCERCISE = 1;

	if Q98 = 2 then CONCENTRATE = 0; /* not had serious difficulty concentrating */
	if Q98 = 1 then CONCENTRATE = 1; /* had serious difficulty concentrating */

run;

/* Checking */
proc contents data=df; run;
proc print data=df (firstobs=1 obs=25);
	var Q28 SUICIDE Q2 GENDER QNILLICT DRUGUSE Q41 ALCOHOLUSE
		Q95 EXCERCISE Q98 CONCENTRATE;
run;
