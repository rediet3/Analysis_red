/* Derived from "red.sas" (rediet3/Analysis_red).
   Original read module8.fibroid via a local LIBNAME (a coursework dataset with no
   confirmed public/de-identified source), so this bundle inlines a small synthetic
   mock dataset with the same shape (VitD, FPG, age) in place of the external
   library. The PROC CORR + PARTIAL logic below is unchanged from the original. */

data Fibroid;
   input VitD FPG Age;
   datalines;
18 92  29
22 88  34
15 101 41
30 85  27
12 110 45
25 90  38
19 95  31
28 87  36
14 105 44
33 84  26
21 93  33
17 99  40
27 86  29
11 108 47
24 91  35
;
run;

proc corr data= Fibroid;
	var VitD FPG;
run;
proc corr data= Fibroid;
	var VitD FPG;
	partial age;
run;
