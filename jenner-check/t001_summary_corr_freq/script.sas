/* Stand-in for: proc import out=RUC datafile=".../FinalSheet_QualityScoreMSPBUrba.xlsx" dbms=xlsx;
   60 hospitals with the same column names, generated deterministically. */
data RUC;
  length hospital_type $28 state $2 county_name $14;
  do i = 1 to 60;
    Hospital_overall_rating = 1 + mod(i*7, 5);
    MSPBscore = round(0.80 + 0.05*mod(i*11, 9) - 0.02*Hospital_overall_rating + 0.01*mod(i,4), 0.001);
    MORTGrpMeasureCount = 3 + mod(i*5, 5);
    CountFacilityMORT = 20 + mod(i*13, 150);
    SafetyGrpMeasureCount = 2 + mod(i*3, 6);
    CountFacilitySafety = 15 + mod(i*17, 120);
    READMGrpMeasureCount = 4 + mod(i*7, 4);
    CountFacilityREADM = 25 + mod(i*19, 140);
    PtExpGrpMeasureCount = 6 + mod(i, 3);
    TEGrpMeasureCount = 5 + mod(i*2, 4);
    CountFacilityTE = 30 + mod(i*23, 200);
    RUCA1 = 1 + mod(i*3, 10);
    costIndex = round(88 + mod(i*29, 31) + 0.5*mod(i,3), 0.1);
    EmergencyServices = (mod(i, 7) ne 0);
    score = MSPBscore;
    if mod(i,3)=0 then hospital_type = "Acute Care Hospitals";
    else if mod(i,3)=1 then hospital_type = "Critical Access Hospitals";
    else hospital_type = "Childrens";
    state = scan("CA TX NY OH WA", 1 + mod(i,5));
    county_name = scan("Adams Lake Polk Union Clay", 1 + mod(i*2,5));
    output;
  end;
  drop i;
run;

/* Numeric Summary */
proc means data=RUC n mean median std min max cv maxdec=2;
	var MSPBscore;
	class Hospital_overall_rating;
run;

/* Boxplot */
proc sgplot data=RUC;
	vbox MSPBscore/category=Hospital_overall_rating;
	title "MSPB scores by Hospital Star Ratings";
run;

proc sgplot data=RUC;
	vbox RUCA1/category=Hospital_overall_rating;
	title "Hospital Star Ratings by RuralUrban Continuum Codes";
run;	

/* Histogram */
proc sgplot data=RUC;
	histogram MSPBscore/group=Hospital_overall_rating;
	title "MSPB scores by Hospital Star Ratings";
run;	

/* Correlation Matrix */
proc corr data=RUC;
	var Hospital_overall_rating MSPBscore MORTGrpMeasureCount CountFacilityMORT SafetyGrpMeasureCount 
	CountFacilitySafety READMGrpMeasureCount CountFacilityREADM PtExpGrpMeasureCount TEGrpMeasureCount 
	CountFacilityTE RUCA1 costIndex;
run;

proc freq data=RUC;
	table hospital_type state county_name;
run;

proc means data=RUC n mean median std min max cv maxdec=2;
	var MSPBscore Hospital_overall_rating costIndex CountFacilityMORT CountFacilitySafety CountFacilityREADM  
	CountFacilityTE;
run;

/* Boxplot */
proc sgplot data=RUC;
	vbox costIndex/category=Hospital_overall_rating;
	title "Cost of Index by Hospital Star Ratings";
run;

proc sgplot data=RUC;
	histogram costIndex/group=Hospital_overall_rating;
	title "Cost of Index by Hospital Star Ratings";
run;	

