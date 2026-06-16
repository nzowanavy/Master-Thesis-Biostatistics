** installation setup, direct from the journal since it is not a built in function
findit svylogitgof

**** setting working directory 
cd "C:\Users\nzowa\Documents\2nd year Master\2nd semester\Master thesis\My thesis"
 
**** GOODNESS OF FIT FOR COMPLETE CASE DATASETS
***MOTHERS DATASET
use "data1.dta", clear

**setting survey design
svyset HID [pweight=wt], strata(V022)

***generate numeric coding for outcome variable
tab cpc_w, nolabel
gen cpc_bin = .
replace cpc_bin = 1 if cpc_w == 2   // Yes
replace cpc_bin = 0 if cpc_w == 1   // No
tab cpc_bin

svy: logistic cpc_bin i.Education_attainment i.residence i.media i.place_delivery i.delivery_mode i.Antenatal_care i.Husband_Education ib8.zone  i.Antenatal_care##ib8.zone i.delivery_mode##ib8.zone ib8.zone##i.place_delivery
 svylogitgof


***CHILDREN DATASET
use "data2.dta", clear

**setting survey design
svyset HID [pweight=wt], strata(V022)

***generate numeric coding for outcome variable
tab cpc_c, nolabel
gen cpc_bin = .
replace cpc_bin = 1 if cpc_c == 2   // Yes
replace cpc_bin = 0 if cpc_c == 1   // No
tab cpc_bin

svy: logistic cpc_bin i.Education_attainment i.media i.place_delivery i.delivery_mode i.Antenatal_care i.Husband_Education ib8.zone ib8.zone##i.place_delivery
svylogitgof



**** GOODNESS OF FIT FOR IMPUTED DATASETS
***MOTHERS DATASET

forvalues m = 1/5 {

    di "===================================="
    di " Archer-Lemeshow Test: Imputation `m'"
    di "===================================="

    use "mi_data4.dta", clear

    encode zone, gen(Szone)

    keep if _Imputation_ == `m'

    svyset HID [pweight=wt], strata(urban_rural)

    svy: logistic wpc ///
        i.educ ///
        i.residence_place ///
        i.media1 ///
        i.delivery ///
        i.mode_delivery ///
        i.Antenatal ///
        i.Heduc ///
        ib8.Szone ///
        i.Antenatal##ib8.Szone ///
        i.mode_delivery##ib8.Szone ///
        ib8.Szone##i.delivery

    svylogitgof

}


***CHILDREN DATASET

forvalues m = 1/5 {

    di "===================================="
    di " Archer-Lemeshow Test: Imputation `m'"
    di "===================================="

    use "mi_data41.dta", clear

    encode zone, gen(Szone)

    keep if _Imputation_ == `m'

    svyset HID [pweight=wt], strata(urban_rural)

    svy: logistic cpc ///
        i.educ ///
        i.media1 ///
        i.delivery ///
        i.mode_delivery ///
        i.Antenatal ///
        i.Heduc ///
        ib8.Szone ///
        ib8.Szone##i.delivery

    svylogitgof

}
