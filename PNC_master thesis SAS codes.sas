
/*******************************FILTERED DATASETS(Mothers analysis)************/
libname mydata '/home/u64055448';

proc import out=mydata.mother
    datafile='/home/u64055448/data1.csv'
    dbms=csv
    replace;
    getnames=yes;
    guessingrows=max;
run;
proc print data=mydata.mother(obs=2000);
run;


/********** Formatting variables to numeric***********************************/
/**********Education*********************************************************/
proc format ;
  value edu
  1 ='Primary'
  0='No education'
  2='Secondary/Higher';
run;

data trial;
  set mydata.mother;
  if education_attainment="Primary" then educ=1;
  else if education_attainment= "No education" then educ=0;
  else if education_attainment= "Secondary/Higher" then educ=2;
  else educ= .;
  format educ edu.;
  run;

/**********Age*********************************************************/
proc format ;
  value ag
  0 ='15-19'
  1='20-34'
  2='35+';
run;

data trial2;
  set trial;
  if age="15-19" then age1=0;
  else if age= "20-34" then age1=1;
  else if age= "35+" then age1=2;
  else age1= .;
  format age1 ag.; 
  run;


/**********cpc_w(women postnatal care)*********************************************************/
proc format ;
  value cp
  0 ='No'
  1='Yes';
run;

data trial3;
  set trial2;
  if cpc_w="No" then wpc=0;
  else if cpc_w= "Yes" then wpc=1;
  else wpc= .;
  format wpc cp.; 
  run;

/**********marital_status*********************************************************/
proc format ;
  value mar
  0='Never married'
  1 ='Married/Partened'
  2='Divorced/Separated'
  3='Widowed';
run;

data trial4;
  set trial3;
  if marital_status="Never married" then marital=0;
  else if marital_status= "Married/Partened" then marital=1;
  else if marital_status= "Divorced/Separated" then marital=2;
  else if marital_status= "Widowed" then marital=3;
  else marital= .;
  format marital mar.;
  run;
  
/**********WEALTH INDEX*********************************************************/
proc format ;
  value wea
  0 ='Poor'
  1='Middle'
  2='Rich';
run;

data trial5;
  set trial4;
  if wealth_index="Poor" then wealth=0;
  else if wealth_index= "Middle" then wealth=1;
  else if wealth_index= "Rich" then wealth=2;
  else wealth= .;
  format wealth wea.; 
  run;
  
/**********Residence*********************************************************/
proc format ;
  value res
  0 ='rural'
  1='Urban';
run;

data trial6;
  set trial5;
  if residence="rural" then residence_place=0;
  else if residence= "Urban" then residence_place=1;
  else residence_place= .;
  format residence_place res.; 
  run;

/**********Distance to health facility*********************************************************/
proc format ;
  value dis
  0 ='Not a problem'
  1='problem';
run;

data trial7;
  set trial6;
  if Distance_to_health_facility="Not a problem" then Distance=0;
  else if Distance_to_health_facility= "problem" then Distance=1;
  else Distance= .;
  format Distance dis.; 
  run;

/**********zone*********************************************************/
proc format ;
  value zn
  1 ='Western'
  2='Northen'
  3='Central'
  /*4='Southern Highlands'*/
  4='Southern'
  5='South west Highlands'
  6='Lake'
  7='Eastern'
  8='Zanzibar';
run;

data trial8;
  set trial7;
  if zone="Western" then szone=1;
  else if zone= "Northen" then szone=2;
  else if zone= "Central" then szone=3;
  /*else if zone= "Southern Highlands" then szone=4;*/
  else if zone= "Southern" then szone=4;
  else if zone= "South west Highlands" then szone=5;
  else if zone= "Lake" then szone=6;
  else if zone= "Eastern" then szone=7;
  else if zone= "Zanzibar" then szone=8;
  else szone= .;
  format szone zn.; 
  run;
/**********media*********************************************************/
proc format ;
  value md
  0 ='No'
  1='Yes';
run;

data trial9;
  set trial8;
  if media="No" then media1=0;
  else if media= "Yes" then media1=1;
  else media1= .;
  format media1 md.; 
  run;
  
/**********delivery*********************************************************/
proc format ;
  value dl
  0 ='Elsewhere'
  1='Health facility';
run;

data trial10;
  set trial9;
  if place_delivery="Elsewhere" then delivery=0;
  else if place_delivery= "Health facility" then delivery=1;
  else delivery= .;
  format delivery dl.;
  run;

/**********Antenatal care*********************************************************/
proc format ;
  value ant
  0 ='< 4'
  1='≥ 4';
run;

data trial11;
  set trial10;
  if Antenatal_care="< 4" then Antenatal=0;
  else if Antenatal_care= "≥ 4" then Antenatal=1;
  else place_delivery= .;
  format Antenatal ant.; 
  run; 
  
/**********parity*********************************************************/
proc format ;
  value par
  0 ='1'
  1='2-3'
  2='4+';
run;

data trial12;
  set trial11;
  if parity="1" then parity1=0;
  else if parity= "2-3" then parity1=1;
  else if parity= "4+" then parity1=2;
  else parity1= .;
  format parity1 par.; 
  run;
  
 /**********delivery mode*********************************************************/
proc format ;
  value dm
  0 ='Vagina'
  1='Caesarian section';
run;

data trial13;
  set trial12;
  if delivery_mode="Vagina" then mode_delivery=0;
  else if delivery_mode= "Caesarian section" then mode_delivery=1;
  else mode_delivery= .;
  format mode_delivery dm.; 
  run;
  
/**********pregnancy outcome*********************************************************/
proc format ;
  value po
  0 ='Still birth'
  1='Live birth';
run;

data trial14;
  set trial13;
  if Pregnancy_outcome="Still birth" then Pregnancy_outcome1=0;
  else if Pregnancy_outcome= "Live birth" then Pregnancy_outcome1=1;
  else Pregnancy_outcome1= .;
  format Pregnancy_outcome1 po.; 
  run;
  
/**********occupation*********************************************************/
proc format ;
  value occ
  0 ='Not working'
  1='Working';
run;

data trial15;
  set trial14;
  if Occupation_status="Not working" then Occupation=0;
  else if Occupation_status= "Working" then Occupation=1;
  else Occupation= .;
  format Occupation occ.; 
  run;  

/**********Husband_occupation************************************************/
proc format ;
  value oc
  0 ='Not working'
  1='Working';
run;

data trial16;
  set trial15;
  if Husband_occupation="Not working" then Husband_occupation1=0;
  else if Husband_occupation= "Working" then Husband_occupation1=1;
  else Husband_occupation1= .;
  format Husband_occupation1 oc.; 
  run; 
  
/**********partner's Education***********************************************/
proc format ;
  value ed
  1 ='Primary'
  0='No education'
  2='Secondary/Higher';
run;

data trial17;
  set trial16;
  if Husband_Education="Primary" then Heduc=1;
  else if Husband_Education= "No education" then Heduc=0;
  else if Husband_Education= "Secondary/Higher" then Heduc=2;
  else Heduc= .;
  format Heduc ed.; 
  run;
  
/***********renaming of variables*****************************/
proc datasets library=work;
    modify trial17;
    rename V021=psu
           V022=urban_rural;
quit;

proc print data=trial17(obs=200);
run;


/*****EXPLORATORY DATA ANALYSIS******************/
/*****PREVALENCE(Postnatal care uptake)*********/
ods output OneWay=pnctable;

proc surveyfreq data=trial17;
    weight wt;
    tables wpc/col;
run;

ods output close;

proc sgplot data=pnctable;

    format Percent 6.0;

    vbar wpc / response=Percent
                datalabel
                fillattrs=(color=blue)
                barwidth=0.3;

    yaxis label="Percentage (%)";
    xaxis label="Postnatal care";
    title "Postnatal care uptake (PNC)";
run;


/*****PREVALENCE(Postnatal care uptake) by pregnancy outcome*********/

ods output CrossTabs=pnctable1;

proc surveyfreq data=trial17;
    weight wt;
    tables wpc*Pregnancy_outcome1 / col;
run;

ods output close;

/**content in the pnctable1 dataset**********/
proc contents data=pnctable1;
run;

/***bar plot**********************************/
proc sgplot data=pnctable1;

    format ColPercent 6.0;

    styleattrs datacolors=(blueviolet blue);

    vbar Pregnancy_outcome1 /
        response=ColPercent
        group=wpc
        groupdisplay=cluster
        datalabel;

    yaxis label="Percentage (%)";
    xaxis label="Pregnancy outcome";
    title "Postnatal Care Uptake by Pregnancy Outcome";

run;

/***Bar plot For yes only**********************************/
proc sgplot data=pnctable1;
    where wpc = 1;

    format ColPercent 6.0;

    vbar Pregnancy_outcome1 /
        response=ColPercent
        barwidth=0.3
        fillattrs=(color=blue)
        datalabel;

    yaxis label="Percentage (%)" min=0 max=100 ;
    xaxis label="Pregnancy outcome";

    title "Postnatal Care Uptake by Pregnancy Outcome";

run;
/************ DESCRIPTIVE TABLE****************/
ods excel file="/home/u64055448/Table1.xlsx";

proc surveyfreq data=trial17;
    weight wt;
    tables
        age1*wpc
        educ*wpc
        marital*wpc
        wealth*wpc
        residence_place*wpc
        media1*wpc
        delivery*wpc
        Antenatal*wpc
        parity1*wpc
        mode_delivery*wpc
        Occupation*wpc
        Husband_occupation1*wpc
        Heduc*wpc
        Distance*wpc
        Pregnancy_outcome1*wpc
        szone*wpc/row;
run;

ods excel close;

/*****MISSING COMPLETELY AT RANDOM(MCAR)****************/
/** COMPLETE CASE ANALYSIS************************/

data trial18;
    set trial17;

    if cmiss(of _all_) then delete;
run;


/***MODEL BUILDING************************************/
/*Univariate analysis, survey based logistic model(P-VALUE<0.20, 
will be included in multiple)****/
/* AGE, not significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  age1 (ref='20-34') / param=ref;

    model wpc(event='Yes') = age1;

run;

/* EDUCATION ATTAINMENT, significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  educ(ref='No education') / param=ref;

    model wpc(event='Yes') = educ;

run;

/* occupation status, not significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  occupation(ref='Not working') / param=ref;

   model wpc(event='Yes') = occupation;

run;       
    
/* marital status, not significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class   marital(ref='Never married') / param=ref;

    model wpc(event='Yes') =  marital;

run;

/* Wealth index, it is very significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  wealth(ref='Poor') / param=ref;

    model wpc(event='Yes') =  wealth;

run;  

/* Residence, it is very significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  residence_place(ref='rural') / param=ref;        

   model wpc(event='Yes') =  residence_place;

run;   

/* Media, it is significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class media1(ref='No') / param=ref;

    model wpc(event='Yes')=  media1;

run; 

/* place of delivery, it is significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  delivery(ref='Elsewhere') / param=ref;

    model wpc(event='Yes') =   delivery;

run; 

/* Antenatal care, it is significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  Antenatal(ref='< 4') / param=ref;

    model wpc(event='Yes') =   Antenatal;

run; 
 
/* parity, not significant*/
 proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  parity1(ref='1') / param=ref;

    model wpc(event='Yes') =   parity1;

run;   

/* delivery mode, it is significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  mode_delivery(ref='Vagina') / param=ref;

    model wpc(event='Yes') =   mode_delivery;

run;        
    
/* husband occupation, it is not significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class Husband_occupation1(ref='Not working')/ param=ref;

    model wpc(event='Yes')= Husband_occupation1;

run;        

/* husband education, it is significant*/         
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  Heduc(ref='No education')/ param=ref;

    model wpc(event='Yes') =  Heduc;

run;        

/* Distance from health facility, it is significant */         
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  Distance(ref='Not a problem')/ param=ref;

    model wpc(event='Yes') =  Distance;

run; 

/*Pregnancy outcome, it is not significant*/         
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  Pregnancy_outcome1(ref='Still birth')/ param=ref;

    model wpc(event='Yes') =  Pregnancy_outcome1;

run; 


/* Zone, it is significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class szone / param=ref;

    model wpc(event='Yes') =  szone;

run; 


/*************************MULTIPLE SURVEY BASED ***********************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education')   wealth(ref='Poor') 
    residence_place(ref='rural')  media1(ref='No') delivery(ref='Elsewhere') 
    mode_delivery(ref='Vagina')  Antenatal(ref='< 4') Heduc(ref='No education') 
    Distance(ref='Not a problem') szone/ param=ref;

    model wpc(event='Yes') = educ wealth residence_place  media1 delivery 
    mode_delivery  Antenatal Heduc Distance szone;

run;

/*****MULTIPLE,education removed***********************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class    wealth(ref='Poor') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina') 
    Antenatal(ref='< 4')  Heduc(ref='No education') Distance(ref='Not a problem') 
    szone/ param=ref;

    model wpc(event='Yes') =  wealth residence_place  media1 delivery 
    mode_delivery  Antenatal Heduc Distance szone;

run;

/****** do not remove education, it is a confounder****/
/*****MULTIPLE,distance removed***********************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education')   wealth(ref='Poor') 
    residence_place(ref='rural')  media1(ref='No') delivery(ref='Elsewhere') 
    mode_delivery(ref='Vagina')  Antenatal(ref='< 4') Heduc(ref='No education')  
    szone/ param=ref;

    model wpc(event='Yes') = educ wealth residence_place  media1 delivery 
    mode_delivery  Antenatal Heduc szone;

run;

/***********MULTIPLE,wealth removed***********************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education')  residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education')  szone/ param=ref;

    model wpc(event='Yes') = educ residence_place  media1 delivery 
    mode_delivery  Antenatal Heduc szone;

run;


/******************MULTIPLE,Heduc removed****************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4')  szone/ param=ref;

    model wpc(event='Yes') = educ residence_place  media1 delivery 
    mode_delivery  Antenatal  szone;

run;

/**************do not remove Heduc it is a confounder*****/
/**************final fixed MULTIPLE***********************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;

    model wpc(event='Yes') = educ residence_place  media1 delivery mode_delivery  
    Antenatal Heduc szone;

run;



/** ADD OCCUPATION, NOT SIGN**************************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') occupation(ref='Not working') 
    mode_delivery(ref='Vagina')  Antenatal(ref='< 4') Heduc(ref='No education') 
    szone/ param=ref;

    model wpc(event='Yes') = educ residence_place  media1 delivery mode_delivery 
    occupation Antenatal Heduc szone;

run;

/** ADD MARITAL, NOT SIGN**************************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') marital(ref='Never married') 
    mode_delivery(ref='Vagina')  Antenatal(ref='< 4') Heduc(ref='No education') 
    szone/ param=ref;

    model wpc(event='Yes') = educ residence_place  media1 delivery marital 
    mode_delivery  Antenatal Heduc szone;

run;

/** ADD PARITY, NOT SIGN**************************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education') residence_place(ref='rural')  media1(ref='No') 
    delivery(ref='Elsewhere') parity1(ref='1') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;

    model wpc(event='Yes') = educ residence_place  media1 delivery parity1 
    mode_delivery  Antenatal Heduc szone;

run;

/** ADD HUSBAND OCCUPATION, NOT SIGN**************************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') Husband_occupation1(ref='Not working') 
    mode_delivery(ref='Vagina')  Antenatal(ref='< 4') Heduc(ref='No education') 
    szone/ param=ref;

    model wpc(event='Yes') = educ residence_place  media1 delivery Husband_occupation1 
    mode_delivery  Antenatal Heduc szone;

run;

/** ADD PREGNENCY OUTCOME, NOT SIGN**************************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') Pregnancy_outcome1(ref='Still birth') 
    mode_delivery(ref='Vagina')  Antenatal(ref='< 4') Heduc(ref='No education') 
    szone/ param=ref;

    model wpc(event='Yes') = educ residence_place  media1 delivery 
    Pregnancy_outcome1 mode_delivery  Antenatal Heduc szone;

run;


/*****final main effects model***************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;

    model wpc(event='Yes') = educ residence_place  media1 delivery mode_delivery  
    Antenatal Heduc szone;

run;


/********interaction test for the predictors in the final model************/
/*residence_place and media1, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone residence_place*media1;
run;


/*residence_place and delivery, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone residence_place*delivery;
run;

/*residence_place and mode of delivery, not significant***********************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone residence_place*mode_delivery;
run;

/*residence_place and antenatal, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone residence_place*Antenatal;
run;


/*residence_place and Heduc, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone residence_place*Heduc;
    
run;

/*residence_place and szone, NOT significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone residence_place*szone;
    
run;

/*media1 and delivery, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone media1*delivery;
    
run;


/*media1 and mode of delivery, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone media1*mode_delivery;
    
run;

/*media1 and antenatal, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone media1*Antenatal;
    
run;

/*media1 and Heduc, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone media1*Heduc;
    
run;

/*media1 and szone, NOT significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone media1*szone;
    
run;

/*delivery and antenatal, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone delivery*Antenatal;
    
run;

/*delivery and heduc, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone delivery*Heduc;
    
run;

/*delivery and szone, significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone delivery*szone;
    
run;

/*mode_delivery and Antenatal, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone mode_delivery*Antenatal;
    
run;

/*mode_delivery and heduc, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone mode_delivery*Heduc;
    
run;

/*mode_delivery and szone, significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone mode_delivery*szone;
    
run;

/*Antenatal and Heduc, not significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') =  educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone Antenatal*Heduc;
    
run;

/*Antenatal and szone, significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone Antenatal*szone;
    
run;

/*Heduc and szone, NOT significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone Heduc*szone;
    
run;

/*delivery and mode_delivery, they are more collinear************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone delivery*mode_delivery;
    
run;

/*educ*szone, NOT significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone educ*szone;
    
run;

/*educ*Heduc, NOT significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina') 
    Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
    Antenatal Heduc szone educ*Heduc;
    
run;

/*educ*Antenatal, NOT significant****************************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
          media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
          Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
          Antenatal Heduc szone educ*Antenatal;
    
run;

/*educ*mode_delivery, NOT significant***********************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
          media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
          Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
          Antenatal Heduc szone educ*mode_delivery;
    
run;

/*educ*delivery, NOT significant****************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
          media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
          Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
          Antenatal Heduc szone educ*delivery;
    
run;

/**********educ*media1, NOT significant****************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
          media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
          Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
          Antenatal Heduc szone educ*media1;
    
run;

/*educ*residence_place, NOT significant****************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;
    
    class educ(ref='No education') residence_place(ref='rural')  
          media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
          Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
    
    model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery 
          Antenatal Heduc szone educ*residence_place;
    
run;

/*****final main effects model,  with all significant interactions**************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education') residence_place(ref='rural')  media1(ref='No') 
          delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
          Heduc(ref='No education') szone/ param=ref;

    model wpc(event='Yes') = educ residence_place  media1 delivery mode_delivery  
           Antenatal Heduc szone Antenatal*szone mode_delivery*szone 
           delivery*szone;

run;

/*****final main effects model,  with only significant interactions***/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class educ(ref='No education') 
          residence_place(ref='rural')  
          media1(ref='No') 
          delivery(ref='Elsewhere') 
          mode_delivery(ref='Vagina')  
          Antenatal(ref='< 4') 
          Heduc(ref='No education') 
          szone / param=glm;

    model wpc(event='Yes') = educ residence_place media1 delivery 
                              mode_delivery Antenatal Heduc szone 
                              Antenatal*szone mode_delivery*szone delivery*szone
                              / link=logit clparm;
run;


/****COMPLETE-CASE UNIVARIATE GEE, exchangeable working correlation******/
/*AGE, not significant***************************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID age1 (ref='20-34') / param=ref;
 model wpc(event='Yes') =  age1 / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;


/*EDU, significant******************************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') / param=ref;
 model wpc(event='Yes') =  educ / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*OCCUPATION, not significant******************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID occupation(ref='Not working')  / param=ref;
 model wpc(event='Yes') =  occupation  / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*MARITAL STATUS, not significant****************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID marital(ref='Never married')/ param=ref;
 model wpc(event='Yes') =  marital/ dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*wealth index, significant**********************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID wealth(ref='Poor')/ param=ref;
 model wpc(event='Yes') =  wealth / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*residence, very significant*******************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID residence_place(ref='rural')  / param=ref;
 model wpc(event='Yes') = residence_place  / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*zone, significant************************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID szone / param=ref;
 model wpc(event='Yes') =  szone/ dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*media, significant******************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  media1(ref='No') / param=ref;
 model wpc(event='Yes') =   media1 / dist=b link=logit type3;
repeated subject = HID/ type=exch modelse;
run;quit;


/*place of delivery,significant************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID delivery(ref='Elsewhere')/ param=ref;
 model wpc(event='Yes') =  delivery / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;


/*antenatal care, significant**************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID Antenatal(ref='< 4') / param=ref;
 model wpc(event='Yes')= Antenatal / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*parity, NOT SIGNIFICANT*****************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID parity1(ref='1') / param=ref;
model wpc(event='Yes') = parity1 / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*delivery mode, significant***************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID age1 mode_delivery(ref='Vagina')/ param=ref;
model wpc(event='Yes') = mode_delivery / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*husband occupation, not significant********************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID Husband_occupation1(ref='Not working')/ param=ref;
 model wpc(event='Yes') =  Husband_occupation1/ dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*husband education, significant**********************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID Heduc(ref='No education')/ param=ref;
model wpc(event='Yes')= Heduc/ dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*distance from health facility,significant********************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID Distance(ref='Not a problem') / param=ref;
 model wpc(event='Yes') =  Distance / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*Pregnancy outcome, not significant*************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID Pregnancy_outcome1(ref='Still birth') / param=ref;
 model wpc(event='Yes') =  Pregnancy_outcome1 / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/**** MULTIPLE GEE REGRESSION*********************************************/
/****GEE, exchangeable working correlation, WITH ALL 20% SIGNIFICANT*********/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID age1 (ref='20-34') educ(ref='No education') wealth(ref='Poor') 
       residence_place(ref='rural') media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') Heduc(ref='No education') 
       Distance(ref='Not a problem') szone/ param=ref;
model wpc(event='Yes') = age1 educ wealth residence_place media1 delivery 
       mode_delivery  Antenatal Heduc Distance szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*****GEE, exchangeable working correlation, AGE REMOVED*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') wealth(ref='Poor') 
       residence_place(ref='rural') media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') Heduc(ref='No education')
       Distance(ref='Not a problem') szone/ param=ref;
model wpc(event='Yes') = educ wealth residence_place media1 delivery mode_delivery  
       Antenatal Heduc Distance szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/***GEE, EDUC REMOVED*******************************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID   wealth(ref='Poor') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') Distance(ref='Not a problem') szone/ param=ref;
model wpc(event='Yes') =  wealth residence_place media1 delivery mode_delivery  
       Antenatal Heduc Distance szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/***********DONT REMOVE education CHANGES HEDUC BY 27%************************/

/************GEE, exchangeable working correlation, DISTANCE REMOVED*********/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') wealth(ref='Poor') 
       residence_place(ref='rural') media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ wealth residence_place media1 delivery 
       mode_delivery  Antenatal Heduc szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************GEE, exchangeable working correlation, WEALTH REMOVED***********/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') 
       media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
       Antenatal(ref='< 4') Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;




/**********INTERACTION TEST**************************************/
/************educ*residence_place, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone educ*residence_place/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************educ*media1, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone educ*media1/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************educ*delivery, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone educ*delivery/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************educ*mode_delivery, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone educ*mode_delivery/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************educ*Antenatal, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone educ*Antenatal/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ educ*Heduc, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  educ*Heduc/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ educ*szone, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  educ*szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ residence_place*media1, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  residence_place*media1/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit; 

/************ residence_place*delivery, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  residence_place*delivery/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit; 

/************ residence_place*mode_delivery, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  residence_place*mode_delivery/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;.

/************ residence_place*Antenatal, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  residence_place*Antenatal/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit; 

/************ residence_place*Heduc, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  residence_place*Heduc/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ residence_place*szone, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  residence_place*szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ media1*delivery, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  media1*delivery/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;     

/************ media1*mode_delivery, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  media1*mode_delivery/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ media1*Antenatal, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  media1*Antenatal/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit; 

/************ media1*Heduc, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  media1*Heduc/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ media1*szone, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  media1*szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;     

/************ delivery*mode_delivery, COLLINEARITY*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  delivery*mode_delivery/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ delivery*Antenatal, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  delivery*Antenatal/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ delivery*Heduc, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  delivery*Heduc/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;
   
/************  delivery*szone, SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  delivery*szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************  mode_delivery*Antenatal, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  mode_delivery*Antenatal/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit; 

/************ mode_delivery*Heduc, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  mode_delivery*Heduc/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit; 

/************mode_delivery*szone, SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone mode_delivery*szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;
  
/************Antenatal*Heduc, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone Antenatal*Heduc/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ Antenatal*szone, SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  Antenatal*szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit; 

/************ Heduc*szone, NOT SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  Heduc*szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;


/***GEE, exchangeable working correlation WITH ALL SIGNIFICANT INTERACTION*******/
/************  delivery*szone, SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
       Antenatal Heduc szone  delivery*szone mode_delivery*szone 
       Antenatal*szone/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/****GEE, exchangeable working correlation WITH ONLY SIGNIFICANT INTERACTION******/
/************ FINAL MODEL*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  educ(ref='No education') residence_place(ref='rural') media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model wpc(event='Yes') = educ residence_place media1 delivery mode_delivery  
      Antenatal Heduc szone  Antenatal*szone mode_delivery*szone 
      delivery*szone / dist=b
link=logit  type3;
repeated subject = HID / type=exch modelse;
run;quit;





/****** MULTIPLE IMPUTATION ******************************************************
/**discriminant function, it is less affected by the spacity of the data********/
proc mi data=trial17 out=mi_data4 nimpute=5 seed=12345;

   class wpc HID age1 occupation marital wealth parity1
         Distance Pregnancy_outcome1 educ residence_place
         media1 delivery mode_delivery Antenatal
         Heduc Husband_occupation1 szone;

   /* Binary outcome */
   fcs logistic(
      wpc =
      age1 occupation marital wealth Distance
      Pregnancy_outcome1 educ residence_place
      media1 delivery mode_delivery Antenatal szone
   );

   /* Husband education */
   fcs discrim(
      Heduc =
      wpc age1 occupation marital wealth Distance
      Pregnancy_outcome1 educ residence_place
      media1 delivery mode_delivery Antenatal szone
      / classeffects=include
   );

   /* Parity */
   fcs discrim(
      parity1 =
      wpc Heduc age1 occupation marital wealth Distance
      Pregnancy_outcome1 educ residence_place
      media1 delivery mode_delivery Antenatal szone
      / classeffects=include
   );

   /* Husband occupation */
   fcs discrim(
      Husband_occupation1 =
      wpc parity1 age1 Heduc occupation marital wealth Distance
      Pregnancy_outcome1 educ residence_place
      media1 delivery mode_delivery Antenatal szone
      / classeffects=include
   );

   var wpc age1 occupation marital wealth parity1
       Distance Pregnancy_outcome1 educ residence_place
       media1 delivery mode_delivery Antenatal
       Heduc Husband_occupation1 szone
       wt HID urban_rural;

run;

PROC PRINT DATA=mi_data4(obs=100);
run;

/****STATA EXPORT OF IMPUTED DATASET FOR GOODNESS OF FIT TEST*******/
proc export data=mi_data4
    outfile="~/mi_data4.dta"
    dbms=dta replace;
run;

/***SURVEY BASED, UNIVARIATE ANALYSIS*****************/
/*macro to combine type3 results**********************************/

/*Macro for chisq_test********************************************/

%macro MIAnalyze_Chisq_test(data_imp_chisqtest);
data data_imp_chisqtest;
set &data_imp_chisqtest;
A=(1/ChiSq) * DF;
B=1/(ChiSq**2) * DF;
run;

proc means data=data_imp_chisqtest noprint;
class Source;
output out=MIanalyze mean(A B)=ave_A ave_B var(A)=ave_C max(_Imputation_)=M;
run;

data MIanalyze;
set MIanalyze;
r=2* ave_A**2 /( 2*ave_B+(M+1)*ave_C/M );
Chisq=(1/ave_A) * r;
p_value=1-PROBCHI(Chisq,r);
run;

data finaloutput;
set MIanalyze;
where Source ~= ' ';
keep Source M r Chisq p_value;
label M=Imputation_number r=DF;
run;

proc print data= finaloutput label;
run;
%mend;

/****************************************************
Macro for Combining survey based Type-III test
Require running macro %MIAnalyze_Chisq_test() first
*****************************************************/
%macro MIAnalyze_type3_Chisq_approx(data_imp);
data data_imp;
set &data_imp;

/*drop ProbF;*/
lambda = (2* DenDF + NumDF * FValue/3 + NumDF - 2)/
(2* DenDF + 4 * NumDF * FValue/3);
ChisqValue = lambda * NumDF * FValue;
DF = NumDF;
ProbChisq = 1-PROBCHI(ChisqValue,DF);
diff_p = abs(ProbChisq - ProbF);
run;

data data_imp_sub;
set data_imp;
keep _Imputation_ Effect ChisqValue DF;
rename Effect = Source ChisqValue = Chisq;
run;

%MIAnalyze_Chisq_test(data_imp_sub);
%mend;


/***********MACRO FOR SURVEY BASED UNIVARIATE*****************/
%macro run_univariate(var=, ref=);

proc surveylogistic data=mi_data4;
    by _Imputation_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class &var (ref=&ref) / param=ref;

    model wpc(event='Yes') = &var;

    ods output
        ParameterEstimates = mi_est
        ModelANOVA        = type3table;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/* Pool parameter estimates */
proc sort data=mi_est;
    by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;

proc mianalyze data=mi_est;
    by Variable ClassVal0;
    modeleffects Estimate;
    stderr StdErr;
run;

/* Compute adjusted ORs */
data final_results;
    set final_estimates;
        AOR       = exp(Estimate);
        Lower_AOR = exp(LCLMean);
        Upper_AOR = exp(UCLMean);
run;

title "Results for &var";

proc print data=final_results noobs;
run;

%mend;

%run_univariate(var=age1, ref='20-34');

%run_univariate(var=educ, ref='No education');

%run_univariate(var=occupation, ref='Not working');

%run_univariate(var=marital, ref='Never married');

%run_univariate(var=wealth, ref='Poor');

%run_univariate(var=residence_place, ref='rural');

%run_univariate(var=media1, ref='No');      
    
%run_univariate(var=delivery, ref= 'Elsewhere');        

%run_univariate(var=Antenatal, ref= '< 4'); 

%run_univariate(var=parity1, ref= '1');  

%run_univariate(var=mode_delivery, ref= 'Vagina'); 

%run_univariate(var=Husband_occupation1, ref= 'Not working');
 
%run_univariate(var=Heduc, ref= 'No education'); 
   
%run_univariate(var=Distance, ref= 'Not a problem');
        
%run_univariate(var=Pregnancy_outcome1, ref= 'Still birth');    
        
%run_univariate(var=szone, ref= 'Zanzibar');
        

/******* MODEL BUILDING*************************************************/
/******* Multiple model including all significant variables*************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          age1(ref='20-34')
          wealth (ref='Poor')
          Distance (ref= 'Not a problem')
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          age1 educ wealth  Distance residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/************combining the results****************************/
proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */

proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;

/********** remove age*****************************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          wealth (ref='Poor')
          Distance (ref= 'Not a problem')
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ wealth  Distance residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;


/* Average fit statistics across imputations */


proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;


/**********remove education, ******************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          wealth (ref='Poor')
          Distance (ref= 'Not a problem')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          wealth  Distance residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;


/* Average fit statistics across imputations */


proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;




/*do not remove educ as it 
changes heduc coefficient by approximately 30%****************/

/**********remove distance***********************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          wealth (ref='Poor')
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ wealth residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;


/* Average fit statistics across imputations */


proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;


/**********remove wealth************************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */


proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;

/**********primary fixed effect model***************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;


/* Average fit statistics across imputations */


proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;


/*ADD ONE BY ONE VARIABLES THAT SHOWS UNSIGNIFICANT RESULTS IN THE 
UNIVARIATE ANALYSIS TO SEE IF IT CHANGES SIGNIFICANT*/
/** ADD OCCUPATION, NOT SIGN**************************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          occupation(ref='Not working')
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          occupation educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */

proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;



/** ADD MARITAL, NOT SIGN**************************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          marital(ref='Never married')
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          marital educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */

proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;


/** ADD PARITY, NOT SIGN**************************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          parity1(ref='1')
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          parity1 educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;


/* Average fit statistics across imputations */


proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;


/** ADD HUSBAND OCCUPATION, NOT SIGN***********************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          Husband_occupation1(ref='Not working')
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          Husband_occupation1 educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;


/* Average fit statistics across imputations */


proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;


/** ADD PREGNENCY OUTCOME, NOT SIGN**************************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          Pregnancy_outcome1(ref='Still birth')
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          Pregnancy_outcome1 educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;


/* Average fit statistics across imputations */


proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;


/*****final fixed MULTIPLE,FINAL***********************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/************combining the results****************************/

proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;


/* Average fit statistics across imputations */


proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;



/********interaction test for the final model************/
/*residence_place and media1, not significant****************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone residence_place*media1
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/*residence_place and delivery, not significant***********************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone residence_place*delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*residence_place and mode of delivery, not significant*****************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone residence_place*mode_delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/*residence_place and antenatal, not significant****************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone residence_place*Antenatal
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);




/*residence_place and Heduc, not significant****************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone residence_place*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/*residence_place and szone, NOT significant****************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone residence_place*szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/*media1 and delivery, not significant****************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone media1*delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/*media1 and mode of delivery, not significant***********************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone media1*mode_delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*media1 and antenatal, not significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone media1*Antenatal
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*media1 and Heduc, not significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone media1*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*media1 and szone, NOT significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone media1*szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/*delivery and antenatal, not significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone delivery*Antenatal
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*delivery and heduc, not significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone delivery*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/*delivery and szone, significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone delivery*szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*mode_delivery and Antenatal, not significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone mode_delivery*Antenatal
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*mode_delivery and heduc, not significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone mode_delivery*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*mode_delivery and szone, significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone mode_delivery*szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*Antenatal and Heduc, not significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone Antenatal*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*Antenatal and szone, significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone Antenatal*szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*Heduc and szone, NOT significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone  Heduc*szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*delivery and mode_delivery, they are more collinearity****************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone  delivery*mode_delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/*educ*szone, NOT significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone  educ*szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/*educ*Heduc, NOT significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone educ*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*educ*Antenatal, NOT significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone educ*Antenatal
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*educ*mode_delivery, NOT significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone educ*mode_delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*educ*delivery, NOT significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone educ*delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/*educ*media1, NOT significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone educ*media1
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/*educ*residence_place, NOT significant****************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone educ*residence_place
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*****final fixed MULTIPLE,  with all significant interactions********/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone Antenatal*szone 
          mode_delivery*szone delivery*szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/*************************MULTIVARIATE ANALYSIS***********************/

/**************survey based logistic********************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          residence_place(ref='rural')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model wpc(event='Yes') =
          educ residence_place media1 delivery
          mode_delivery Antenatal Heduc szone
          Antenatal*szone mode_delivery*szone delivery*szone
          ;

    ods output ParameterEstimates=mi_est;
run;

/**********dataset after running MI survey logistic ***********/
proc print data=mi_est(obs=50);
run;

/************combining the results****************************/
proc sort data=mi_est;
   by Variable ClassVal0 ClassVal1 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0 ClassVal1;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;




/************ GEE, UNIVARIATE ANALYSIS****************/
/**Crude logistic model, USING IMPUTED DATASET(P-VALUE<0.20)****************/

/**GEE univariate multiple imputation, exchangeable working correlation***/

/***macro to combine the type3 test results, GEE***********************/


%macro MIAnalyze_Chisq_test(data_imp_chisqtest);
data data_imp_chisqtest;
set &data_imp_chisqtest;
A=(1/ChiSq) * DF;
B=1/(ChiSq**2) * DF;
run;

proc means data=data_imp_chisqtest noprint;
class Source;
output out=MIanalyze mean(A B)=ave_A ave_B var(A)=ave_C max(_Imputation_)=M;
run;

data MIanalyze;
set MIanalyze;
r=2* ave_A**2 /( 2*ave_B+(M+1)*ave_C/M );
Chisq=(1/ave_A) * r;
p_value=1-PROBCHI(Chisq,r);
run;

data finaloutput;
set MIanalyze;
where Source ~= ' ';
keep Source M r Chisq p_value;
label M=Imputation_number r=DF;
run;

proc print data= finaloutput label;
run;
%mend;


/********GEE MACROS FOR UNIVARIATE ANALYSIS*************************/
/* Macro for univariate GEE logistic regression */

%macro run_gee_univariate(var=, ref=);

/* Fit GEE model */

proc genmod data=mi_data4 descending;

    title "GEE logistic regression, Tanzania";
    title2 "Weighted + clustered (Multiple Imputation)";

    by _Imputation_;

    weight wt;

    class HID
          &var (ref=&ref) / param=ref;

    model wpc = &var / dist=bin link=logit type3;

    repeated subject=HID / type=exch modelse;

    ods output
        GEEEmpPEst = gee_mi_est_&var
        Type3      = tests3_&var;

run;


/* Combine Type III tests */


%MIAnalyze_Chisq_test(tests3_&var);


/* Pool parameter estimates */

proc sort data=gee_mi_est_&var;
   by Parm Level1 _Imputation_;
run;

ods output ParameterEstimates=final_est_&var;

proc mianalyze data=gee_mi_est_&var;

   by Parm Level1;

   modeleffects Estimate;

   stderr StdErr;

run;


/* Compute pooled adjusted odds ratios */

data final_results_&var;

   set final_est_&var;

      AOR       = exp(Estimate);

      Lower_AOR = exp(LCLMean);

      Upper_AOR = exp(UCLMean);

run;


/* Print final pooled results */

title "Final pooled GEE results for &var";

proc print data=final_results_&var noobs;
run;

%mend;


/* Run models */

%run_gee_univariate(var=age1, ref='20-34');

%run_gee_univariate(var=educ, ref='No education');

%run_gee_univariate(var=occupation, ref='Not working');

%run_gee_univariate(var=marital, ref='Never married');

%run_gee_univariate(var=wealth, ref='Poor');

%run_gee_univariate(var=residence_place, ref='rural');

%run_gee_univariate(var=media1, ref='No');      
    
%run_gee_univariate(var=delivery, ref= 'Elsewhere');        

%run_gee_univariate(var=Antenatal, ref= '< 4'); 

%run_gee_univariate(var=parity1, ref= '1');  

%run_gee_univariate(var=mode_delivery, ref= 'Vagina'); 

%run_gee_univariate(var=Husband_occupation1, ref= 'Not working');
 
%run_gee_univariate(var=Heduc, ref= 'No education'); 
   
%run_gee_univariate(var=Distance, ref= 'Not a problem');
        
%run_gee_univariate(var=Pregnancy_outcome1, ref= 'Still birth');    
        
%run_gee_univariate(var=szone, ref= 'Zanzibar');


/********MODEL BUILDING*******************************************************/
/**** MULTIPLE GEE REGRESSION*************************************************/
/************GEE, exchangeable working correlation, WITH ALL 20% SIGNIFICANT**/
/*******distance,heduc,educ,residence_place and wealth are unsignificant******/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      age1 (ref='20-34')
      wealth(ref='Poor')
      Distance(ref='Not a problem') 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      age1 wealth Distance educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/*********combining the results of the imputations***************/
proc sort data=gee_mi_est;
   by Parm Level1 _Imputation_;
run;

ods output ParameterEstimates=final;
proc mianalyze data=gee_mi_est;
   by Parm Level1;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */
proc means data=gee_fit mean noprint;

    class Criterion;

    var Value;

    where Criterion in ('QIC','QICu');

    output out=gee_fit_summary
        mean = Mean_Value;

run;

proc print data=gee_fit_summary noobs;

    where Criterion ne '';

    var Criterion Mean_Value;

run;


/************GEE, exchangeable working correlation, AGE REMOVED*********************/
proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      wealth(ref='Poor')
      Distance(ref='Not a problem') 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      wealth Distance educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/*********combining the results of the imputations***************/
proc sort data=gee_mi_est;
   by Parm Level1 _Imputation_;
run;

ods output ParameterEstimates=final;
proc mianalyze data=gee_mi_est;
   by Parm Level1;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */
proc means data=gee_fit mean noprint;

    class Criterion;

    var Value;

    where Criterion in ('QIC','QICu');

    output out=gee_fit_summary
        mean = Mean_Value;

run;

proc print data=gee_fit_summary noobs;

    where Criterion ne '';

    var Criterion Mean_Value;

run;


/********EDUC REMOVED, ***********************************************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      wealth(ref='Poor')
      Distance(ref='Not a problem')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      wealth Distance residence_place media1 delivery
      mode_delivery Antenatal Heduc szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/*********combining the results of the imputations***************/
proc sort data=gee_mi_est;
   by Parm Level1 _Imputation_;
run;

ods output ParameterEstimates=final;
proc mianalyze data=gee_mi_est;
   by Parm Level1;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */
proc means data=gee_fit mean noprint;

    class Criterion;

    var Value;

    where Criterion in ('QIC','QICu');

    output out=gee_fit_summary
        mean = Mean_Value;

run;

proc print data=gee_fit_summary noobs;

    where Criterion ne '';

    var Criterion Mean_Value;

run;

/***********DONT REMOVE EDUCATION, IT CHANGES HEDUC BY MORE THAN 20%*/
/************ DISTANCE REMOVED***************************************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      wealth(ref='Poor') 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
       wealth educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/*********combining the results of the imputations**********/
proc sort data=gee_mi_est;
   by Parm Level1 _Imputation_;
run;

ods output ParameterEstimates=final;
proc mianalyze data=gee_mi_est;
   by Parm Level1;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */
proc means data=gee_fit mean noprint;

    class Criterion;

    var Value;

    where Criterion in ('QIC','QICu');

    output out=gee_fit_summary
        mean = Mean_Value;

run;

proc print data=gee_fit_summary noobs;

    where Criterion ne '';

    var Criterion Mean_Value;

run;

/************ WEALTH REMOVED*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/*********combining the results of the imputations***************/
proc sort data=gee_mi_est;
   by Parm Level1 _Imputation_;
run;

ods output ParameterEstimates=final;
proc mianalyze data=gee_mi_est;
   by Parm Level1;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */
proc means data=gee_fit mean noprint;

    class Criterion;

    var Value;

    where Criterion in ('QIC','QICu');

    output out=gee_fit_summary
        mean = Mean_Value;

run;

proc print data=gee_fit_summary noobs;

    where Criterion ne '';

    var Criterion Mean_Value;

run;


/**********INTERACTION TEST*************************************/
/************educ*residence_place, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone educ*residence_place
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************educ*media1, NOT SIGN*********************/
proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone educ*media1
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************educ*delivery, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone educ*delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************educ*mode_delivery, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone educ*mode_delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************educ*Antenatal, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone educ*Antenatal
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************ educ*Heduc, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone educ*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************ educ*szone, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone educ*szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************ residence_place*media1, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone residence_place*media1
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3); 

/************ residence_place*delivery, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone residence_place*delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3); 

/************ residence_place*mode_delivery, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone residence_place*mode_delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************ residence_place*Antenatal, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone residence_place*Antenatal
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3); 

/************ residence_place*Heduc, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone residence_place*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************ residence_place*szone, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone residence_place*szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************ media1*delivery, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone media1*delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);     

/************ media1*mode_delivery, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone media1*mode_delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************ media1*Antenatal, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone media1*Antenatal
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3); 

/************ media1*Heduc, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone media1*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************ media1*szone, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone media1*szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);     

/************ delivery*mode_delivery, COLLINEARITY*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone delivery*mode_delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************ delivery*Antenatal, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone delivery*Antenatal
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************ delivery*Heduc, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone delivery*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);
   
/************  delivery*szone, SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone delivery*szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************  mode_delivery*Antenatal, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone mode_delivery*Antenatal
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3); 

/************ mode_delivery*Heduc, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone mode_delivery*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************mode_delivery*szone, SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone mode_delivery*szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

  
/************Antenatal*Heduc, NOT SIGN*********************/


proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone Antenatal*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************ Antenatal*szone, SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone Antenatal*szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);
 

/************ Heduc*szone, NOT SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone Heduc*szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************WITH ALL SIGNIFICANT INTERACTION*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID 
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone delivery*szone 
      mode_delivery*szone Antenatal*szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************ FINAL MODEL*********************/
proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      residence_place(ref='rural')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model wpc =
      educ residence_place media1 delivery
      mode_delivery Antenatal Heduc szone Antenatal*szone mode_delivery*szone 
      delivery*szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est;

run;
quit;

proc print data=gee_mi_est(obs=50);
run;


/*********combining the results of the imputations***************/
proc sort data=gee_mi_est;
   by Parm Level1 Level2 _Imputation_;
run;

ods output ParameterEstimates=final;
proc mianalyze data=gee_mi_est;
   by Parm Level1 Level2;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;








/*******************************FILTERED DATASETS(children analysis)************/
libname mydata '/home/u64055448';

proc import out=mydata.child
    datafile='/home/u64055448/data2.csv'
    dbms=csv
    replace;
    getnames=yes;
    guessingrows=max;
run;
proc print data=mydata.child(obs=2000);
run;


/********** Formatting variables to numeric***********************************/
/**********Education**********************************/
proc format ;
  value edu
  1 ='Primary'
  0='No education'
  2='Secondary/Higher';
run;

data trial;
  set mydata.child;
  if education_attainment="Primary" then educ=1;
  else if education_attainment= "No education" then educ=0;
  else if education_attainment= "Secondary/Higher" then educ=2;
  else educ= .;
  format educ edu.;
  run;

/**********Age****************************************/
proc format ;
  value ag
  0 ='15-19'
  1='20-34'
  2='35+';
run;

data trial2;
  set trial;
  if age="15-19" then age1=0;
  else if age= "20-34" then age1=1;
  else if age= "35+" then age1=2;
  else age1= .;
  format age1 ag.; 
  run;


/**********cpc_c************************************/
proc format ;
  value cp
  0 ='No'
  1='Yes';
run;

data trial3;
  set trial2;
  if cpc_c="No" then cpc=0;
  else if cpc_c= "Yes" then cpc=1;
  else cpc= .;
  format cpc cp.; 
  run;

/**********marital_status**********************************/
proc format ;
  value mar
  1 ='Married/Partened'
  0='Never married'
  2='Divorced/Separated'
  3='Widowed';
run;

data trial4;
  set trial3;
  if marital_status="Married/Partened" then marital=1;
  else if marital_status= "Never married" then marital=0;
  else if marital_status= "Divorced/Separated" then marital=2;
  else if marital_status= "Widowed" then marital=3;
  else marital= .;
  format marital mar.;
  run;
   
/**********WEALTH INDEX**********************************/
proc format ;
  value wea
  0 ='Poor'
  1='Middle'
  2='Rich';
run;

data trial5;
  set trial4;
  if wealth_index="Poor" then wealth=0;
  else if wealth_index= "Middle" then wealth=1;
  else if wealth_index= "Rich" then wealth=2;
  else wealth= .;
  format wealth wea.; 
  run;
  
/**********Residence*********************************/
proc format ;
  value res
  0 ='rural'
  1='Urban';
run;

data trial6;
  set trial5;
  if residence="rural" then residence_place=0;
  else if residence= "Urban" then residence_place=1;
  else residence_place= .;
  format residence_place res.; 
  run;

/**********Distance to health facility*****************/
proc format ;
  value dis
  0 ='Not a problem'
  1='problem';
run;

data trial7;
  set trial6;
  if Distance_to_health_facility="Not a problem" then Distance=0;
  else if Distance_to_health_facility= "problem" then Distance=1;
  else Distance= .;
  format Distance dis.; 
  run;
  

/**********zone*********************************************/
proc format ;
  value zn
  1 ='Western'
  2='Northen'
  3='Central'
  /*4='Southern Highlands'*/
  4='Southern'
  5='South west Highlands'
  6='Lake'
  7='Eastern'
  8='Zanzibar';
run;

data trial8;
  set trial7;
  if zone="Western" then szone=1;
  else if zone= "Northen" then szone=2;
  else if zone= "Central" then szone=3;
  /*else if zone= "Southern Highlands" then szone=4;*/
  else if zone= "Southern" then szone=4;
  else if zone= "South west Highlands" then szone=5;
  else if zone= "Lake" then szone=6;
  else if zone= "Eastern" then szone=7;
  else if zone= "Zanzibar" then szone=8;
  else szone= .;
  format szone zn.; 
  run;
/**********media***********************************************/
proc format ;
  value md
  0 ='No'
  1='Yes';
run;

data trial9;
  set trial8;
  if media="No" then media1=0;
  else if media= "Yes" then media1=1;
  else media1= .;
  format media1 md.; 
  run;
  
/**********delivery*********************************************/
proc format ;
  value dl
  0 ='Elsewhere'
  1='Health facility';
run;

data trial10;
  set trial9;
  if place_delivery="Elsewhere" then delivery=0;
  else if place_delivery= "Health facility" then delivery=1;
  else delivery= .;
  format delivery dl.;
  run;

/**********Antenatal care****************************************/
proc format ;
  value ant
  0 ='< 4'
  1='≥ 4';
run;

data trial11;
  set trial10;
  if Antenatal_care="< 4" then Antenatal=0;
  else if Antenatal_care= "≥ 4" then Antenatal=1;
  else place_delivery= .;
  format Antenatal ant.; 
  run; 
  
/**********parity***************************************************/
proc format ;
  value par
  0 ='1'
  1='2-3'
  2='4+';
run;

data trial12;
  set trial11;
  if parity="1" then parity1=0;
  else if parity= "2-3" then parity1=1;
  else if parity= "4+" then parity1=2;
  else parity1= .;
  format parity1 par.; 
  run;
  
 /**********delivery mode************************************/
proc format ;
  value dm
  0 ='Vagina'
  1='Caesarian section';
run;

data trial13;
  set trial12;
  if delivery_mode="Vagina" then mode_delivery=0;
  else if delivery_mode= "Caesarian section" then mode_delivery=1;
  else mode_delivery= .;
  format mode_delivery dm.; 
  run;
  
/**********pregnancy outcome*********************************/
proc format ;
  value po
  0 ='Still birth'
  1='Live birth';
run;

data trial14;
  set trial13;
  if Pregnancy_outcome="Still birth" then Pregnancy_outcome1=0;
  else if Pregnancy_outcome= "Live birth" then Pregnancy_outcome1=1;
  else Pregnancy_outcome1= .;
  format Pregnancy_outcome1 po.; 
  run;
  
/**********occupation******************************************/
proc format ;
  value occ
  0 ='Not working'
  1='Working';
run;

data trial15;
  set trial14;
  if Occupation_status="Not working" then Occupation=0;
  else if Occupation_status= "Working" then Occupation=1;
  else Occupation= .;
  format Occupation occ.; 
  run;  

/**********Husband_occupation***********************************/
proc format ;
  value oc
  0 ='Not working'
  1='Working';
run;

data trial16;
  set trial15;
  if Husband_occupation="Not working" then Husband_occupation1=0;
  else if Husband_occupation= "Working" then Husband_occupation1=1;
  else Husband_occupation1= .;
  format Husband_occupation1 oc.; 
  run; 
  
/**********partner's Education*********************************/
proc format ;
  value ed
  1 ='Primary'
  0='No education'
  2='Secondary/Higher';
run;

data trial17;
  set trial16;
  if Husband_Education="Primary" then Heduc=1;
  else if Husband_Education= "No education" then Heduc=0;
  else if Husband_Education= "Secondary/Higher" then Heduc=2;
  else Heduc= .;
  format Heduc ed.; 
  run;
  
/***********renaming of variables*****************************/
proc datasets library=work;
    modify trial17;
    rename V021=psu
           V022=urban_rural;
quit;

proc print data=trial17(obs=200);
run;


/*****PREVALENCE(Postnatal care uptake)*********/
ods output OneWay=pnctable;

proc surveyfreq data=trial17;
    weight wt;
    tables cpc;
run;

ods output close;

proc sgplot data=pnctable;

    format Percent 6.0;

    vbar cpc / response=Percent
                datalabel
                fillattrs=(color=blue)
                barwidth=0.3;

    yaxis label="Prevalence (%)";
    xaxis label="Postnatal care";
    title "Postnatal care uptake (PNC)";
run;

/** DESCRIPTIVE TABLE*****/
ods excel file="/home/u64055448/Table1.xlsx";

proc surveyfreq data=trial17;
    weight wt;
    tables
        age1*cpc
        educ*cpc
        marital*cpc
        wealth*cpc
        residence_place*cpc
        media1*cpc
        delivery*cpc
        Antenatal*cpc
        parity1*cpc
        mode_delivery*cpc
        Occupation*cpc
        Husband_occupation1*cpc
        Heduc*cpc
        Distance*cpc
        Pregnancy_outcome1*cpc
        szone*cpc/row;
run;

ods excel close;


/*****MISSING COMPLETELY AT RANDOM(MCAR)****************/
/** COMPLETE CASE ANALYSIS******************************/

data trial18;
    set trial17;

    if cmiss(of _all_) then delete;
run;


/**Crude logistic model(P-VALUE<0.20, will be included in multiple)*****/
/* AGE, not significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  age1 (ref='20-34') / param=ref;

    model cpc(event='Yes') = age1;

run;

/* EDUCATION ATTAINMENT, significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  educ(ref='No education') / param=ref;

    model cpc(event='Yes') = educ;

run;

/* occupation status, not significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  occupation(ref='Not working') / param=ref;

   model cpc(event='Yes') = occupation;

run;       
    
/* marital status, not significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  marital(ref='Never married') / param=ref;

    model cpc(event='Yes') =  marital;

run;       

/* Wealth index, it is significant at 20% level of significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  wealth(ref='Poor') / param=ref;

    model cpc(event='Yes') =  wealth;

run;  

/* Residence, not significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  residence_place(ref='rural') / param=ref;        

   model cpc(event='Yes') =  residence_place;

run;   


/* Zone, it is significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class szone / param=ref;

    model cpc(event='Yes') =  szone;

run; 

/* Media, it is significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class media1(ref='No') / param=ref;

    model cpc(event='Yes')=  media1;

run; 

/* place of delivery, it is significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  delivery(ref='Elsewhere') / param=ref;

    model cpc(event='Yes') =   delivery;

run; 

/* Antenatal care, it is significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  Antenatal(ref='< 4') / param=ref;

    model cpc(event='Yes') =   Antenatal;

run; 
 
/* parity, not significant*/
data trial17_new;
    set WORK.TRIAL18;

    if cpc_c = "Yes" then cpc_bin = 1;
    else if cpc_c = "No" then cpc_bin = 0;
    else cpc_bin = .;  /* NA becomes missing */
run;

 proc surveylogistic data=trial17_new;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  parity1(ref='1') / param=ref;

    model cpc_bin(event='1') =   parity1;

run;   

/* delivery mode, it is significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  mode_delivery(ref='Vagina') / param=ref;

    model cpc(event='Yes') =   mode_delivery;

run;        
    
/* husband occupation, it is not significant*/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class Husband_occupation1(ref='Not working')/ param=ref;

    model cpc(event='Yes')= Husband_occupation1;

run;        

/* husband education, it is significant*/         
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  Heduc(ref='No education')/ param=ref;

    model cpc(event='Yes') =  Heduc;

run;        

/* Distance from health facility, it is not significant*/         
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  Distance(ref='Not a problem')/ param=ref;

    model cpc(event='Yes') =  Distance;

run; 


/*****MULTIPLE, AIC= 3867.284***********************/


proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  educ(ref='No education') wealth(ref='Poor')  media1(ref='No') 
    delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
    Heduc(ref='No education') szone/ param=ref;

    model cpc(event='Yes') =  educ wealth  media1 delivery mode_delivery  
    Antenatal Heduc szone;

run;

/*****MULTIPLE, wealth REMOVED, AIC=3865.528***********************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  educ(ref='No education')  media1(ref='No') delivery(ref='Elsewhere') 
    mode_delivery(ref='Vagina')  Antenatal(ref='< 4') Heduc(ref='No education') 
    szone/ param=ref;

    model cpc(event='Yes') =  educ  media1 delivery mode_delivery  
    Antenatal Heduc szone;

run;


/*now put back variables which were not significant from univariate, one by one***/

/************age, age not significant,REMOVE**********************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  age1 (ref='20-34')  educ(ref='No education') szone media1(ref='No') 
    delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
    Heduc(ref='No education')/ param=ref;

    model cpc(event='Yes') = age1  educ szone media1 delivery mode_delivery  
    Antenatal Heduc;

run;


/************occupation, occupation not significant,REMOVE********************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class    educ(ref='No education')  occupation(ref='Not working') 
    szone media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education')/ param=ref;

    model cpc(event='Yes') =   educ  occupation szone media1 delivery 
    mode_delivery  Antenatal Heduc;

run;

/************residence_place, residence_place not significant,REMOVE*************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  educ(ref='No education') residence_place(ref='rural') szone 
    media1(ref='No') delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education')/ param=ref;

    model cpc(event='Yes') = educ residence_place szone media1 delivery 
    mode_delivery  Antenatal Heduc;

run;

/************Parity, not significant, REMOVE***********************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  parity1(ref='1') educ(ref='No education') szone media1(ref='No') 
    delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
    Heduc(ref='No education')/ param=ref;

    model cpc(event='Yes') =  parity1 educ szone media1 delivery 
    mode_delivery  Antenatal Heduc;

run;


/************ Husband_occupation1, not significant,remove*********************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  Husband_occupation1(ref='Not working') educ(ref='No education') 
    szone media1(ref='No') delivery(ref='Elsewhere') 
    mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
    Heduc(ref='No education')/ param=ref;

    model cpc(event='Yes') =  Husband_occupation1  educ szone media1 
    delivery mode_delivery  Antenatal Heduc;

run;


/************ Distance, not significant,remove*****************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  Distance(ref='Not a problem') educ(ref='No education') 
    szone media1(ref='No') delivery(ref='Elsewhere') 
    mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
    Heduc(ref='No education')/ param=ref;

    model cpc(event='Yes') =  Distance  educ szone media1 delivery 
    mode_delivery  Antenatal Heduc;

run;


/************Marital, not significant,REMOVE**********************************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class   marital(ref='Never married') educ(ref='No education') 
    szone media1(ref='No') delivery(ref='Elsewhere') 
    mode_delivery(ref='Vagina') Antenatal(ref='< 4') 
    Heduc(ref='No education')/ param=ref;

    model cpc(event='Yes') =  marital educ szone media1 delivery 
    mode_delivery  Antenatal Heduc;

run;


/************Final model fixed effect, 7 VARIABLES********************/
proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class   educ(ref='No education') media1(ref='No') 
    delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education') 
    szone/ param=ref;

    model cpc(event='Yes') = educ media1 delivery mode_delivery  
    Antenatal Heduc szone;

run; 


 
/***********INTERACTION TEST(for 7 variables, 21 two-way interaction to test)*/

/**educ and zone, significant*****************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education')  szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

 model cpc(event='Yes') =
       educ szone media1 delivery mode_delivery Antenatal Heduc
       educ*szone;

run;

/*educ and media1*/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education')  szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

 model cpc(event='Yes') =
       educ szone media1 delivery mode_delivery Antenatal Heduc
       educ*media1;

run;

/****educ and delivery*/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education')  szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

 model cpc(event='Yes') =
       educ szone media1 delivery mode_delivery Antenatal Heduc
       educ*delivery;

run;

/*********educ and mode***************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education')  szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      educ*mode_delivery;
      run;
      
      
/**********educ and antenatal******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education')  szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      educ*Antenatal;
      run;
      
      
/**********educ and Heduc******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      educ*Heduc;
      run;
      
    
/**********szone and media1, significant******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      szone*media1;
      run;
      
/**********szone and delivery, significant******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      szone*delivery;
      run;
      
/**********szone and mode_delivery, significant******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education')  szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      szone*mode_delivery;
      run;
      
/**********szone and Antenatal******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      szone*Antenatal;
      run;
      
/**********szone and Heduc, it is significant******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      szone*Heduc;
      run;
      
/**********media1 and delivery, sign******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      media1*delivery;
      run;
      
/**********media1 × mode_delivery******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education')  szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      media1*mode_delivery;
      run;
      
/**********media1 and Antenatal,******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      media1*Antenatal;
      run;
      
/**********media1 and Heduc******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education')  szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      media1*Heduc;
      run;
      
/**********delivery and mode_delivery(these variables are correlated toeach other
so the interaction adds no information******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') wealth(ref='Poor') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ wealth szone media1 delivery mode_delivery Antenatal Heduc
      delivery*mode_delivery;
      run;
      
/**********delivery and Antenatal******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education')  szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      delivery*Antenatal;
      run;
      
/**********delivery and Heduc******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      delivery*Heduc;
      run;
      
/**********mode_delivery and Antenatal******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      mode_delivery*Antenatal;
      run;
      
/**********mode_delivery and Heduc******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      mode_delivery*Heduc;
      run;
      
/**********Antenatal and Heduc******************/
proc surveylogistic data=trial18;
 strata urban_rural;
 cluster HID;
 weight wt;

 class educ(ref='No education') szone media1(ref='No')
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')
       Antenatal(ref='< 4') Heduc(ref='No education') / param=ref;

model cpc(event='Yes') =
      educ szone media1 delivery mode_delivery Antenatal Heduc
      Antenatal*Heduc;
      run;

/*****MULTIPLE,includes all significant interaction effects at 5%*****/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  educ(ref='No education') szone media1(ref='No') 
    delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education')
    / param=ref;

    model cpc(event='Yes') =  educ szone media1 delivery 
    mode_delivery  Antenatal Heduc szone*delivery szone*media1 
    szone*Heduc szone*mode_delivery media1*delivery 
    educ*szone ;

run;


/*****FINAL MULTIPLE, with only significant interaction effects************/

proc surveylogistic data=trial18;
    strata urban_rural;
    cluster HID;
    weight wt;

    class  educ(ref='No education') szone media1(ref='No') 
    delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  
    Antenatal(ref='< 4') Heduc(ref='No education')
    / param=glm;

    model cpc(event='Yes') =  educ szone media1 delivery 
    mode_delivery  Antenatal Heduc szone*delivery/ link=logit clparm;

run;




/*********GEE MODEL BUILDING****************************************************/
/***************Univariate analysis for GEE, exchangeable working correlation***/
/*AGE, not significant**********************************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID age1 (ref='20-34') / param=ref;
 model cpc(event='Yes') =  age1 / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;


/*EDU, significant*****************************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID age1 (ref='20-34')  educ(ref='No education') / param=ref;
 model cpc(event='Yes') =  educ / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*OCCUPATION, not significant******************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID occupation(ref='Not working')  / param=ref;
 model cpc(event='Yes') =  occupation  / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*MARITAL STATUS, not significant***************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID marital(ref='Never married')/ param=ref;
 model cpc(event='Yes') =  marital/ dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*wealth index, significant*********************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID wealth(ref='Poor')/ param=ref;
 model cpc(event='Yes') =  wealth / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*residence, not significant********************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID residence_place(ref='rural')  / param=ref;
 model cpc(event='Yes') = residence_place  / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*zone, significant******************************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID szone / param=ref;
 model cpc(event='Yes') =  szone/ dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*media, significant***************************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID  media1(ref='No') / param=ref;
 model cpc(event='Yes') =   media1 / dist=b link=logit type3;
repeated subject = HID/ type=exch modelse;
run;quit;


/*place of delivery,significant******************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID delivery(ref='Elsewhere')/ param=ref;
 model cpc(event='Yes') =  delivery / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;


/*antenatal care, significant*********************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID Antenatal(ref='< 4') / param=ref;
 model cpc(event='Yes')= Antenatal / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*parity, not significant***********************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID parity1(ref='1') / param=ref;
model cpc(event='Yes') = parity1 / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*delivery mode, significant**********************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID age1 mode_delivery(ref='Vagina')/ param=ref;
model cpc(event='Yes') = mode_delivery / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*husband occupation, not significant************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID Husband_occupation1(ref='Not working')/ param=ref;
 model cpc(event='Yes') =  Husband_occupation1/ dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*husband education, significant*****************************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID Heduc(ref='No education')/ param=ref;
model cpc(event='Yes')= Heduc/ dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/*distance from health facility, not significant**************************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID Distance(ref='Not a problem') / param=ref;
 model cpc(event='Yes') =  Distance / dist=b link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/**********Multivariate logistic regression model************************/
/************GEE, exchangeable working correlation, QIC=3883.2614********/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') wealth(ref='Poor') szone media1(ref='No') 
       delivery(ref='Elsewhere') mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') = educ wealth szone media1 delivery mode_delivery  
       Antenatal Heduc / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/***GEE, exchangeable working correlation, WEALTH REMOVED, QIC=3879.2948*******/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education')  szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
        Antenatal Heduc / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;


/**********INTERACTIONS TEST****************************/

/************educ*szone*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
      Antenatal Heduc educ*szone / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************educ*media1*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
 model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  Antenatal 
       Heduc educ*media1 / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************educ*delivery*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
       Antenatal Heduc educ*delivery / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************educ*mode_delivery*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
       Antenatal Heduc educ*mode_delivery / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************educ*Antenatal*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  Antenatal 
       Heduc educ*Antenatal / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************educ*Heduc*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ  szone media1 delivery mode_delivery  
       Antenatal Heduc educ*Heduc / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;


/************  szone*media1,SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  Antenatal 
      Heduc  szone*media1 / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit; 

/************  szone*delivery, SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
       Antenatal Heduc  szone*delivery / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;  

/************  szone*mode_delivery*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
       Antenatal Heduc  szone*mode_delivery / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************   szone*Antenatal*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  Antenatal 
       Heduc   szone*Antenatal / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit; 

/************ szone*Heduc,SIGN*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
       Antenatal Heduc szone*Heduc / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;
  
/************ media1*delivery, SIGNIFICANT*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
       Antenatal Heduc media1*delivery / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ media1*mode_delivery*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
       Antenatal Heduc media1*mode_delivery / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************ media1*Antenatal*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
       Antenatal Heduc media1*Antenatal / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************  media1*Heduc*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education')  szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ  szone media1 delivery mode_delivery  
       Antenatal Heduc  media1*Heduc / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/***  delivery*mode_delivery, THESE ARE COLLINEAR*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education')  szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ  szone media1 delivery mode_delivery  
       Antenatal Heduc  delivery*mode_delivery / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;  

/************  delivery*Antenatal*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education')  szone media1(ref='No') delivery(ref='Elsewhere')
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ  szone media1 delivery mode_delivery  
       Antenatal Heduc  delivery*Antenatal / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************  delivery*Heduc*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ szone media1 delivery mode_delivery  
      Antenatal Heduc  delivery*Heduc / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;
  
/************  mode_delivery*Antenatal*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ  szone media1 delivery mode_delivery  
       Antenatal Heduc  mode_delivery*Antenatal / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************  mode_delivery*Heduc*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education')  szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ  szone media1 delivery mode_delivery  
       Antenatal Heduc  mode_delivery*Heduc / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************  Antenatal*Heduc*********************/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') szone media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education')/ param=ref;
model cpc(event='Yes') =  educ  szone media1 delivery mode_delivery  
       Antenatal Heduc  Antenatal*Heduc / dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit; 


/***GEE, exchangeable working correlation, with all significant interactions******/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') media1(ref='No') delivery(ref='Elsewhere') 
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model cpc(event='Yes') =  educ media1 delivery mode_delivery  
       Antenatal Heduc  szone  media1*delivery szone*delivery szone*media1 
      szone*Heduc/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;

/************GEE, exchangeable working correlation, INCLUDE ONLY ZONE*DELIVERY****/
proc genmod data=trial18 descending;
title 12. GEE logistic regression, for Tanzania;
title2 weighted + clustered;
weight wt;
class  HID educ(ref='No education') media1(ref='No') delivery(ref='Elsewhere')
       mode_delivery(ref='Vagina')  Antenatal(ref='< 4') 
       Heduc(ref='No education') szone/ param=ref;
model cpc(event='Yes') =  educ media1 delivery mode_delivery  
       Antenatal Heduc  szone szone*delivery/ dist=b
link=logit type3;
repeated subject = HID / type=exch modelse;
run;quit;



/****** MULTIPLE IMPUTATION ******************************************************
/***discriminant analysis, it is less affected by the spacity of the data*****/
proc mi data=trial17 out=mi_data4 nimpute=5 seed=12345;

   class cpc HID age1 occupation marital wealth parity1
         Distance Pregnancy_outcome1 educ residence_place
         media1 delivery mode_delivery Antenatal
         Heduc Husband_occupation1 szone;

   /* Binary outcome */
   fcs logistic(
      cpc =
      age1 occupation marital wealth Distance
      Pregnancy_outcome1 parity1 educ residence_place
      media1 delivery mode_delivery Antenatal szone
   );

   /* Husband education */
   fcs discrim(
      Heduc =
      cpc age1 occupation marital wealth Distance
      Pregnancy_outcome1 parity1 educ residence_place
      media1 delivery mode_delivery Antenatal szone
      / classeffects=include
   );

   /* Husband occupation */
   fcs discrim(
      Husband_occupation1 =
      cpc parity1 age1 Heduc occupation marital wealth Distance
      Pregnancy_outcome1 educ residence_place
      media1 delivery mode_delivery Antenatal szone
      / classeffects=include
   );

   var cpc age1 occupation marital wealth parity1
       Distance Pregnancy_outcome1 educ residence_place
       media1 delivery mode_delivery Antenatal
       Heduc Husband_occupation1 szone
       wt HID urban_rural;

run;

PROC PRINT DATA=mi_data4(obs=100);
run;

/****STATA EXPORT OF IMPUTED DATASET FOR GOODNESS OF FIT TEST*******/
proc export data=mi_data4
    outfile="~/mi_data41.dta"
    dbms=dta replace;
run;


/********MODEL BUILDING**********************************************/

/***SURVEY BASED, UNIVARIATE ANALYSIS*****************/
/*macro to combine type3 results**********************************/

/*Macro for chisq_test********************************************/

%macro MIAnalyze_Chisq_test(data_imp_chisqtest);
data data_imp_chisqtest;
set &data_imp_chisqtest;
A=(1/ChiSq) * DF;
B=1/(ChiSq**2) * DF;
run;

proc means data=data_imp_chisqtest noprint;
class Source;
output out=MIanalyze mean(A B)=ave_A ave_B var(A)=ave_C max(_Imputation_)=M;
run;

data MIanalyze;
set MIanalyze;
r=2* ave_A**2 /( 2*ave_B+(M+1)*ave_C/M );
Chisq=(1/ave_A) * r;
p_value=1-PROBCHI(Chisq,r);
run;

data finaloutput;
set MIanalyze;
where Source ~= ' ';
keep Source M r Chisq p_value;
label M=Imputation_number r=DF;
run;

proc print data= finaloutput label;
run;
%mend;

/****************************************************
Macro for Combining survey based Type-III test
Require running macro %MIAnalyze_Chisq_test() first
*****************************************************/
%macro MIAnalyze_type3_Chisq_approx(data_imp);
data data_imp;
set &data_imp;

/*drop ProbF;*/
lambda = (2* DenDF + NumDF * FValue/3 + NumDF - 2)/
(2* DenDF + 4 * NumDF * FValue/3);
ChisqValue = lambda * NumDF * FValue;
DF = NumDF;
ProbChisq = 1-PROBCHI(ChisqValue,DF);
diff_p = abs(ProbChisq - ProbF);
run;

data data_imp_sub;
set data_imp;
keep _Imputation_ Effect ChisqValue DF;
rename Effect = Source ChisqValue = Chisq;
run;

%MIAnalyze_Chisq_test(data_imp_sub);
%mend;


/***********MACRO FOR SURVEY BASED UNIVARIATE*****************/
%macro run_univariate(var=, ref=);

proc surveylogistic data=mi_data4;
    by _Imputation_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class &var (ref=&ref) / param=ref;

    model cpc(event='Yes') = &var;

    ods output
        ParameterEstimates = mi_est
        ModelANOVA        = type3table;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/* Pool parameter estimates */
proc sort data=mi_est;
    by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;

proc mianalyze data=mi_est;
    by Variable ClassVal0;
    modeleffects Estimate;
    stderr StdErr;
run;

/* Compute adjusted ORs */
data final_results;
    set final_estimates;
        AOR       = exp(Estimate);
        Lower_AOR = exp(LCLMean);
        Upper_AOR = exp(UCLMean);
run;

title "Results for &var";

proc print data=final_results noobs;
run;

%mend;

%run_univariate(var=age1, ref='20-34');

%run_univariate(var=educ, ref='No education');

%run_univariate(var=occupation, ref='Not working');

%run_univariate(var=marital, ref='Never married');

%run_univariate(var=wealth, ref='Poor');

%run_univariate(var=residence_place, ref='rural');

%run_univariate(var=media1, ref='No');      
    
%run_univariate(var=delivery, ref= 'Elsewhere');        

%run_univariate(var=Antenatal, ref= '< 4'); 

%run_univariate(var=parity1, ref= '1');  

%run_univariate(var=mode_delivery, ref= 'Vagina'); 

%run_univariate(var=Husband_occupation1, ref= 'Not working');
 
%run_univariate(var=Heduc, ref= 'No education'); 
   
%run_univariate(var=Distance, ref= 'Not a problem');    
        
%run_univariate(var=szone, ref= 'Zanzibar');
        

/******* Multiple model including all significant variables*************/
/*******Mean AIC= 4731.879******/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          wealth (ref='Poor')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ wealth media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/************combining the results****************************/
proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */

proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;

/*****MULTIPLE, wealth REMOVED, AIC=4730.559***********************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/************combining the results****************************/
proc sort data=mi_est;
   by Variable ClassVal0 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */

proc means data=fitstats mean noprint;

    class Criterion;

    var InterceptAndCovariates;

    where Criterion in ('AIC','SC','-2 Log L');

    output out=fitstats_summary
        mean=Mean_Value;

run;

proc print data=fitstats_summary noobs;
    where Criterion ne '';
    var Criterion Mean_Value;
run;



/*now put back variables which were not significant from univariate, one by one***/

/************age, age not significant,REMOVE**********************************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          age1 (ref='20-34')
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          age1 educ media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/************occupation, occupation not significant,REMOVE*********/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          occupation(ref='Not working')
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          occupation educ media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/******residence_place, residence_place not significant,REMOVE******/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          residence_place(ref='rural')
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          residence_place educ media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/************Parity, not significant, REMOVE****************************/


proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          parity1(ref='1')
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          parity1 educ media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/************ Husband_occupation1, not significant,remove**************/.

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          Husband_occupation1(ref='Not working') 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          Husband_occupation1 educ media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/************ Distance, not significant,remove*********************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          Distance(ref='Not a problem')
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          Distance educ media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/************Marital, not significant,REMOVE****************/
proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          marital(ref='Never married')
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          marital educ media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/************Final model fixed effect, 7 VARIABLES******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table); 


 
/****INTERACTION TEST(for 7 variables, 21 two-way interaction to test)*/

/**educ and zone, significant*****************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          educ*szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/*educ and media1. not significant*/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          educ*media1
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;
/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/****educ and delivery, not significant*/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          educ*delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*********educ and mode, not significant***************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          educ*mode_delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

     
/**********educ and antenatal, not significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          educ*Antenatal
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

      
/**********educ and Heduc, not significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          educ*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

   
/**********szone and media1, significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          szone*media1
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

     
/**********szone and delivery, significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
         szone*delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

      
/**********szone and mode_delivery, significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          szone*mode_delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

     
/**********szone and Antenatal, not significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          szone*Antenatal
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

    
/**********szone and Heduc, it is significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          szone*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


      
/**********media1 and delivery, it is significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          media1*delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);



/**********media1 × mode_delivery, not significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          media1*mode_delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;
    
/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/**********media1 and Antenatal, not significant*****************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          media1*Antenatal
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

      
/**********media1 and Heduc, not significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          media1*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

      
/**********delivery and mode_delivery(these variables are correlated to each other
so the interaction adds no information******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          delivery*mode_delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

      
/**********delivery and Antenatal, not significant********/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          delivery*Antenatal
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

     
/**********delivery and Heduc, not significant**********/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          delivery*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);
      
/**********mode_delivery and Antenatal, not significant*******/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          mode_delivery*Antenatal
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

    
/**********mode_delivery and Heduc, not significant*****/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          mode_delivery*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/**********Antenatal and Heduc, not significant******************/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          Antenatal*Heduc
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*****MULTIPLE,includes all significant interaction effects**********/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          szone*delivery szone*media1 szone*Heduc 
          szone*mode_delivery media1*delivery educ*szone
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*****MULTIPLE,remove unsignificant interaction effects*******/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          szone*delivery szone*media1 
          szone*mode_delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*****MULTIPLE,remove unsignificant interaction effects*******/

proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          szone*delivery szone*media1 
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);


/*****MULTIPLE,remove unsignificant interaction effects*********/
proc sort data=mi_data4;
    by _IMPUTATION_;
run;

proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ(ref='No education')
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education')
          szone/ param=ref;

    model cpc(event='Yes') =
          educ media1 delivery
          mode_delivery Antenatal Heduc szone
          szone*delivery
          ;

    ods output ParameterEstimates=mi_est  
                ModelANOVA = type3table  
                FitStatistics = fitstats;
run;

/* Combine Type III tests */
%MIAnalyze_type3_Chisq_approx(type3table);

/**************Final survey based logistic*******************/
proc surveylogistic data=mi_data4;
    by _IMPUTATION_;

    strata urban_rural;
    cluster HID;
    weight wt;

    class 
          educ (ref='No education')
          szone
          media1 (ref='No')
          delivery (ref='Elsewhere')
          mode_delivery (ref='Vagina')
          Antenatal (ref='< 4')
          Heduc (ref='No education') / param=ref;

    model cpc(event='Yes') =
          educ szone media1 delivery
          mode_delivery Antenatal Heduc szone*delivery;

    ods output ParameterEstimates=mi_est;
run;

/**********dataset after running MI survey logistic ***********/
proc print data=mi_est(obs=50);
run;

/************combining the results****************************/
proc sort data=mi_est;
   by Variable ClassVal0 ClassVal1 _Imputation_;
run;

ods output ParameterEstimates=final_estimates;
proc mianalyze data=mi_est;
   by Variable ClassVal0 ClassVal1;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final_estimates;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;




/************ GEE, UNIVARIATE ANALYSIS****************/
/**Crude logistic model, USING IMPUTED DATASET(P-VALUE<0.20)****************/

/**GEE univariate multiple imputation, exchangeable working correlation***/

/***macro to combine the type3 test results, GEE***********************/


%macro MIAnalyze_Chisq_test(data_imp_chisqtest);
data data_imp_chisqtest;
set &data_imp_chisqtest;
A=(1/ChiSq) * DF;
B=1/(ChiSq**2) * DF;
run;

proc means data=data_imp_chisqtest noprint;
class Source;
output out=MIanalyze mean(A B)=ave_A ave_B var(A)=ave_C max(_Imputation_)=M;
run;

data MIanalyze;
set MIanalyze;
r=2* ave_A**2 /( 2*ave_B+(M+1)*ave_C/M );
Chisq=(1/ave_A) * r;
p_value=1-PROBCHI(Chisq,r);
run;

data finaloutput;
set MIanalyze;
where Source ~= ' ';
keep Source M r Chisq p_value;
label M=Imputation_number r=DF;
run;

proc print data= finaloutput label;
run;
%mend;



/********GEE MACROS FOR UNIVARIATE ANALYSIS*************************/
/* Macro for univariate GEE logistic regression */

%macro run_gee_univariate(var=, ref=);

/* Fit GEE model */

proc genmod data=mi_data4 descending;

    title "GEE logistic regression, Tanzania";
    title2 "Weighted + clustered (Multiple Imputation)";

    by _Imputation_;

    weight wt;

    class HID
          &var (ref=&ref) / param=ref;

    model cpc = &var / dist=bin link=logit type3;

    repeated subject=HID / type=exch modelse;

    ods output
        GEEEmpPEst = gee_mi_est_&var
        Type3      = tests3_&var;

run;


/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3_&var);


/* Pool parameter estimates */

proc sort data=gee_mi_est_&var;
   by Parm Level1 _Imputation_;
run;

ods output ParameterEstimates=final_est_&var;

proc mianalyze data=gee_mi_est_&var;

   by Parm Level1;

   modeleffects Estimate;

   stderr StdErr;

run;


/* Compute pooled adjusted odds ratios */

data final_result_&var;

   set final_est_&var;

      AOR       = exp(Estimate);

      Lower_AOR = exp(LCLMean);

      Upper_AOR = exp(UCLMean);

run;


/* Print final pooled results */

title "Final pooled GEE results for &var";

proc print data=final_result_&var noobs;
run;

%mend;


/* Run models */

%run_gee_univariate(var=age1, ref='20-34');

%run_gee_univariate(var=educ, ref='No education');

%run_gee_univariate(var=occupation, ref='Not working');

%run_gee_univariate(var=marital, ref='Never married');

%run_gee_univariate(var=wealth, ref='Poor');

%run_gee_univariate(var=residence_place, ref='rural');

%run_gee_univariate(var=media1, ref='No');      
    
%run_gee_univariate(var=delivery, ref= 'Elsewhere');        

%run_gee_univariate(var=Antenatal, ref= '< 4'); 

%run_gee_univariate(var=parity1, ref= '1');  

%run_gee_univariate(var=mode_delivery, ref= 'Vagina'); 

%run_gee_univariate(var=Husband_occupation1, ref= 'Not working');
 
%run_gee_univariate(var=Heduc, ref= 'No education'); 
   
%run_gee_univariate(var=Distance, ref= 'Not a problem');    
        
%run_gee_univariate(var=szone, ref= 'Zanzibar');


/********MODEL BUILDING********************************************/
/**** MULTIPLE GEE REGRESSION**************************************/
/***GEE, exchangeable working correlation, WITH ALL 20% SIGNIFICANT*/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      wealth(ref='Poor')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ wealth media1 delivery
      mode_delivery Antenatal Heduc szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/*********combining the results of the imputations***************/
proc sort data=gee_mi_est;
   by Parm Level1 _Imputation_;
run;

ods output ParameterEstimates=final;
proc mianalyze data=gee_mi_est;
   by Parm Level1;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */
proc means data=gee_fit mean noprint;

    class Criterion;

    var Value;

    where Criterion in ('QIC','QICu');

    output out=gee_fit_summary
        mean = Mean_Value;

run;

proc print data=gee_fit_summary noobs;

    where Criterion ne '';

    var Criterion Mean_Value;

run;


/****GEE, exchangeable working correlation, WEALTH REMOVED, QIC= 4744.0764***/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/*********combining the results of the imputations***************/
proc sort data=gee_mi_est;
   by Parm Level1 _Imputation_;
run;

ods output ParameterEstimates=final;
proc mianalyze data=gee_mi_est;
   by Parm Level1;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run;

/* Average fit statistics across imputations */
proc means data=gee_fit mean noprint;

    class Criterion;

    var Value;

    where Criterion in ('QIC','QICu');

    output out=gee_fit_summary
        mean = Mean_Value;

run;

proc print data=gee_fit_summary noobs;

    where Criterion ne '';

    var Criterion Mean_Value;

run;


/**********INTERACTIONS TEST************************/

/************educ*szone*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      educ*szone
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************educ*media1*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      educ*media1
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************educ*delivery*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      educ*delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************educ*mode_delivery*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      educ*mode_delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************educ*Antenatal*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      educ*Antenatal
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************educ*Heduc*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      educ*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************  szone*media1,SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      szone*media1
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************  szone*delivery, SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      szone*delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************  szone*mode_delivery*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      szone*mode_delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************   szone*Antenatal*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      szone*Antenatal
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************ szone*Heduc,SIGN*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      szone*Heduc 
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);
  
/************ media1*delivery, SIGNIFICANT***************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      media1*delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************ media1*mode_delivery*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      media1*mode_delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************ media1*Antenatal*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      media1*Antenatal
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************  media1*Heduc*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      media1*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/**** delivery*mode_delivery, THESE ARE COLLINEAR***************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      delivery*mode_delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);  

/************  delivery*Antenatal*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      delivery*Antenatal
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

/************  delivery*Heduc*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      delivery*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);
  
/************  mode_delivery*Antenatal*********************/


proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      mode_delivery*Antenatal
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************  mode_delivery*Heduc*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      mode_delivery*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************  Antenatal*Heduc*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      Antenatal*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);

 
/************with all significant interactions*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      media1*delivery szone*delivery szone*media1 
      szone*Heduc
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/************remove unsignificant interactions*********************/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      szone*delivery szone*media1 
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/***GEE,INCLUDE ONLY ZONE*DELIVERY(significant interaction)********/

proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ(ref='No education')
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') 
      szone/ param=ref;

model cpc =
      educ media1 delivery
      mode_delivery Antenatal Heduc szone
      szone*delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est
           Type3      = tests3
           GEEFitCriteria = gee_fit;
run;
quit;

/* Combine Type III tests */

%MIAnalyze_Chisq_test(tests3);


/**************Final, GEE model**************/
proc genmod data=mi_data4 descending;
title "GEE logistic regression, Tanzania";
title2 "Weighted + clustered (Multiple Imputation)";

by _Imputation_;

weight wt;

class HID
      educ (ref='No education')
      szone
      media1 (ref='No')
      delivery (ref='Elsewhere')
      mode_delivery (ref='Vagina')
      Antenatal (ref='< 4')
      Heduc (ref='No education') / param=ref;

model cpc =
      educ szone media1 delivery
      mode_delivery Antenatal Heduc szone*delivery
      / dist=bin link=logit type3;

repeated subject=HID / type=exch modelse;

ods output GEEEmpPEst = gee_mi_est;

run;
quit;

proc print data=gee_mi_est(obs=50);
run;

/*********combining the results of the imputations***************/
proc sort data=gee_mi_est;
   by Parm Level1 Level2 _Imputation_;
run;

ods output ParameterEstimates=final;
proc mianalyze data=gee_mi_est;
   by Parm Level1 Level2;
   modeleffects Estimate;
   stderr StdErr;
run;

data final_results;
   set final;

   AOR = exp(Estimate);
   Lower_AOR = exp(LCLMean);
   Upper_AOR = exp(UCLMean);

run;

proc print data=final_results noobs;
run; 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
