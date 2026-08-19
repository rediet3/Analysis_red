/* Derived from "red.sas" (rediet3/Analysis_red).
   Original read module8.fibroid via a local LIBNAME (a coursework dataset with no
   confirmed public/de-identified source), so this bundle inlines a small synthetic
   mock dataset with the same shape (VitD, fibroid outcome) in place of the external
   library. The VitDscore recode DATA step, PROC PRINT, and PROC LOGISTIC with
   oddsratio below are unchanged from the original. */

data Fibroid;
   input VitD fibroid;
   datalines;
18 1
22 0
15 1
30 0
12 1
25 1
19 1
28 0
14 1
33 0
21 1
17 0
27 0
11 1
24 0
16 1
26 0
13 1
32 0
20 1
;
run;

Data Fibroid1;
SET Fibroid;
length VitDscore $12.;
if VitD =. then VitDscore='';
else if  0< VITD<= 20 THEN VitDscore="insufficient";
else if VITD >20 THEN VitDscore ="sufficient";
RUN;

proc print data=fibroid1;
run;

data Fibroid1;
set work.fibroid1;
run;

proc logistic data = Fibroid1;
   class VitDscore(ref = "sufficient") / param = ref;
	model fibroid(event = '1') = vitDscore ;
    oddsratio VitDscore /diff=ref;
	run;
