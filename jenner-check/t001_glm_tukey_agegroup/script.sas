/* Derived from "Analysis 1.sas" (rediet3/Analysis_red).
   Original read AIDSVU.PREPAGE via a local LIBNAME; AIDSVu (aidsvu.org) publishes
   county/state-level aggregate HIV surveillance data, not patient-level records, so
   this bundle inlines a small mock age-group prevalence-rate table with the same
   shape (AGE_GROUP, PNR) in place of the external library. The GLM/TUKEY logic
   below is unchanged from the original script. */

data AGEGROUPS;
   input AGE_GROUP $ PNR;
   datalines;
13-24 210
13-24 245
13-24 198
13-24 260
13-24 233
25-34 410
25-34 389
25-34 455
25-34 402
25-34 430
35-44 520
35-44 498
35-44 545
35-44 511
35-44 502
45-54 480
45-54 465
45-54 490
45-54 472
45-54 501
55+   300
55+   285
55+   310
55+   295
55+   302
;
run;

** PERFORM TUKEY'S Honestly Significant Difference (HSD) test
      FOR AGEGROUPS;

proc glm data = AGEGROUPS;
	class AGE_GROUP;
	model PNR=AGE_GROUP;
	means AGE_GROUP/ tukey cldiff;
run;
quit;
