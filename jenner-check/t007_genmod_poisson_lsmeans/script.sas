/* Derived from "red.sas" (rediet3/Analysis_red).
   Original read module8.ulcer via a local LIBNAME (a coursework dataset with no
   confirmed public/de-identified source), so this bundle inlines a small synthetic
   mock dataset with the same shape (treatment, LOT count) in place of the external
   library. The PROC GENMOD poisson model with LSMEANS ILINK CL below is unchanged
   from the original. */

data Ulcer;
   input treatment $ LOT;
   datalines;
A 3
A 4
A 2
A 5
A 3
B 7
B 8
B 6
B 9
B 7
C 1
C 2
C 1
C 3
C 2
;
run;

proc genmod data= ulcer;
	class treatment;
	model LOT=treatment/dist=poisson link=log;
	lsmeans treatment / ilink cl;
run;
