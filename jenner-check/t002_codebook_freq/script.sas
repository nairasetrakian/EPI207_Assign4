LIBNAME CHIS ".";
/********CODEBOOK AND DATA DICTIONARY*********/
/*Creating codebook using proc freq*/	
PROC FREQ DATA=CHIS.cleandata;
Title 'Codebook';
TABLE RACEDOF AHEDUC DSTRS30 DSTRS12 AD47
AGE RACE EDUC POVLL WRKST SPD STD;
format age age. race race. educ educ. povll povll. wrkst wrkst. spd spd. std std.;
Label 
	  RACEDOF  = 'FORMER DOF RACE - ETHNICITY (old CHIS variable)'
	  AHEDUC   = 'EDUCATIONAL ATTAINMENT (old CHIS variable)'
	  DSTRS30  = 'EXPERIENCED SERIOUS PSYCHOLOGICAL DISTRESS IN THE PAST MONTH (old CHIS variable)'
	  DSTRS12  = 'EXPERIENCED SERIOUS PSYCHOLOGICAL DISTRESS IN PAST YEAR (old CHIS variable)'
	  AD47	   = 'TESTED FOR STD IN PAST 12 MOS (old CHIS variable)'
	  AGE      = 'Age'
      RACE     = 'Race/ethnicity'
      EDUC     = 'Education status'
	  POVLL    = 'Poverty level'
	  WRKST    = 'Employment status'
	  SPD      = 'Serious Psychological Distress (SPD) status'
	  STD      = 'STD Testing';
Where Sex = 2;
RUN;
/*creating a data dictionary with all covariates*/
DATA CHIS.AdultDictionarynew;
Title 'Data Dictionary';
SET CHIS.cleandata (keep =
						   RACEDOF AHEDUC DSTRS30 DSTRS12 AD47 PROXY rakedw0 rakedw80
						   AGE RACE SEX EDUC POVLL WRKST SPD STD);				   
Run;
