/* Final Project -- adapted for Jenner compatibility bundle */
/* Source: Final Project.sas (D-Lagos-Masters/Case-Study), lines 1-83 (data build)
   and lines 163-170 (confounding-check PROC LOGISTIC model).
   Original imported yrbs2019.sas7bdat via a hardcoded local libname; here we
   build the same six YRBS-coded columns from inline DATALINES instead -- the
   runner uploads only SAS source text, never a bundled sibling data file. */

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

data df; set project;
	where Q28 in (1, 2, 3, 4, 5)
		and Q2 in (1, 2)
		and QNILLICT in (1, 2)
		and Q41 in (1, 2, 3, 4, 5, 6, 7)
		and Q95 in (1, 2, 3, 4, 5, 6, 7, 8)
		and Q98 in (1, 2);

	if Q28 = 1 then SUICIDE = 0;
	if Q28 = 2 then SUICIDE = 1;
	if Q28 = 3 then SUICIDE = 1;
	if Q28 = 4 then SUICIDE = 1;
	if Q28 = 5 then SUICIDE = 1;

	if Q2 = 1 then GENDER = 0;
	if Q2 = 2 then GENDER = 1;

	if QNILLICT = 2 then DRUGUSE = 0;
	if QNILLICT = 1 then DRUGUSE = 1;

	if Q41 = 1 then ALCOHOLUSE = 0;
	if Q41 = 2 then ALCOHOLUSE = 1;
	if Q41 = 3 then ALCOHOLUSE = 1;
	if Q41 = 4 then ALCOHOLUSE = 1;
	if Q41 = 5 then ALCOHOLUSE = 1;
	if Q41 = 6 then ALCOHOLUSE = 1;
	if Q41 = 7 then ALCOHOLUSE = 1;

	if Q95 = 1 then EXCERCISE = 0;
	if Q95 = 2 then EXCERCISE = 1;
	if Q95 = 3 then EXCERCISE = 1;
	if Q95 = 4 then EXCERCISE = 1;
	if Q95 = 5 then EXCERCISE = 1;
	if Q95 = 6 then EXCERCISE = 1;
	if Q95 = 7 then EXCERCISE = 1;
	if Q95 = 8 then EXCERCISE = 1;

	if Q98 = 2 then CONCENTRATE = 0;
	if Q98 = 1 then CONCENTRATE = 1;
run;

%let outcome = SUICIDE;
%let allVar = GENDER DRUGUSE ALCOHOLUSE EXCERCISE CONCENTRATE;

ods noproctitle;

/* Confounding check: all control variables retained alongside the exposure
   variable (GENDER), per the source script's "Check for confounding" model. */
proc logistic data=df;
	class 	SUICIDE (ref='0') GENDER (ref='0') DRUGUSE (ref='0') ALCOHOLUSE (ref='0')
			EXCERCISE (ref='0') CONCENTRATE (ref='0')  / param=ref;
	model &outcome = GENDER DRUGUSE ALCOHOLUSE EXCERCISE CONCENTRATE;
	oddsratio GENDER;
	title 'Check for confounding';
run;
