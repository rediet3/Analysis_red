/* Derived from "Analysis 1.sas" (rediet3/Analysis_red).
   Original read AIDSVU.PREPGENDER via a local LIBNAME; AIDSVu (aidsvu.org) publishes
   county/state-level aggregate HIV surveillance data, not patient-level records, so
   this bundle inlines a small mock prevalence-rate-by-gender table with the same
   shape (GENDER, PNR) in place of the external library. The TTEST logic below is
   unchanged from the original script. */

data GENDER1;
   input GENDER $ PNR;
   datalines;
Male   612
Male   598
Male   630
Male   605
Male   589
Male   621
Male   615
Female 210
Female 198
Female 225
Female 205
Female 190
Female 215
Female 208
;
run;

** Analysis of normality and variance assumptions and finding t-statistics**;
proc TTEST data=GENDER1;
	class GENDER;
	VAR PNR;
run;
