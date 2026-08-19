/* Derived from "red.sas" (rediet3/Analysis_red).
   Original read module8.fibroid via a local LIBNAME (a coursework dataset with no
   confirmed public/de-identified source), so this bundle inlines a small synthetic
   mock dataset with the same shape (sunexp, VitD) in place of the external library.
   The two PROC GLM blocks below (homogeneity-of-variance test then Tukey HSD) are
   unchanged from the original. */

data Fibroid;
   input sunexp $ VitD;
   datalines;
low    12
low    15
low    11
low    14
low    13
medium 20
medium 22
medium 19
medium 24
medium 21
high   30
high   28
high   33
high   29
high   31
;
run;

proc glm data =fibroid;
   class sunexp;
	model vitd= sunexp;
	means sunexp / hovtest= BF welch;
	run;

proc glm data =fibroid;
   class sunexp;
	model vitd= sunexp;
	means sunexp/tukey cldiff;
	run;
