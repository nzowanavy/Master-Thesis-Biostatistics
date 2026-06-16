library(haven)
library(dplyr)
library(survey)
library(labelled)
library(ggplot2)
library(scales)
library(expss)
library(maditr)
library(rJava)
library(openxlsx)
library(data.table)
library(purrr)
library(ResourceSelection)
library(car)


#*****************************************NR DATAFILE***************************************#
data <- read_sas(
"C:/Users/nzowa/Documents/2nd year Master/2nd semester/Master thesis/My thesis/TZ_2022_DHS_02052026_1036_240437/TZNR82SD/TZNR82FL.SAS7BDAT"
)
dim(data)


# Weight variable 
data$wt <-data$V005/1000000


#***************Required Sample size (data filtering)***************************************#
####Mothers dataset
data1<-data %>%
  filter( P19<59 , M80 %in% c(1,3)) %>% select(CASEID,V013,V149,V501,V190,V025,
                                               V729,V705,V717,SZONE,V024,V120,V121,V201,V467D,
                                               M15,M14,M17,P32,V022,V002,V021,V005,M66,wt,M80,M67,M68)
dim(data1)
View(data1)
data1$HID <- paste(data1$V021, data1$V002)

table(data1$HID)[table(data1$HID) > 1]



#*******************************************************************************************#
#*****independent variable for analysis*****************************************************#
#*V013,V149,V501,V190,V025,SZONE,V024,V120,V121,M15,M14,V208,M017
#V013 (AGE)
data1$V013
data1 <- data1 %>%
  mutate(age = case_when(
    V013 == 1 ~ "15-19",                 
    V013 %in% 2:4 ~ "20-34",             
    V013 %in% 5:7 ~ "35+"                
  ))

# Convert to factor 
data1$age <- factor(data1$age,
                     levels = c("15-19", "20-34", "35+"))

# check result
table(data1$age)

#V149(EDUCATION)
data1$V149
data1 <- data1 %>%
  mutate(Education_attainment = case_when(
    V149 %in% c(0,1,98) ~ "No education",                 
    V149 %in% c(2,3) ~ "Primary",           
    V149 %in% c(4,5) ~ "Secondary/Higher"
    ))

# Convert to factor
data1$Education_attainment<- factor(data1$Education_attainment,
                     levels = c("No education", "Primary", "Secondary/Higher"))

# check result
table(data1$Education_attainment)

#V149(MARITAL STATUS)
data1$V501
data1 <- data1 %>%
  mutate(marital_status = case_when(
    V501 == 0 ~ "Never married",
    V501%in% c(1,2) ~ "Married/Partened",                 
    V501 %in% c(4,5) ~ "Divorced/Separated",           
    V501 ==3 ~ "Widowed"
  ))

# Convert to factor 
data1$marital_status<- factor(data1$marital_status,
                        levels = c("Never married", "Married/Partened", "Divorced/Separated","Widowed"))

# Check result
table(data1$marital_status)


#V190(WEALTH INDEX)
data1$V190
data1 <- data1 %>%
  mutate(wealth_index = case_when(
    
    V190%in% c(1,2) ~ "Poor", 
    V190 ==3 ~ "Middle",
    V190 %in% c(4,5) ~ "Rich",           
   
  ))

# Convert to factor 
data1$wealth_index<- factor(data1$wealth_index,
                          levels = c("Poor", "Middle", "Rich"))

# Check result
table(data1$wealth_index)



#V025(PLACE OF RESIDENCE)
data1$V025
table(data1$V025)
data1 <- data1 %>%
  mutate(residence = factor(
    V025,
    levels = c( 1, 2),
    labels = c("Urban", "rural")
  ))
table(data1$residence)

#V467D(DISTANCE TO HEALTH FACILITY)
data1$V467D
data1 <- data1 %>%
  mutate(Distance_to_health_facility = case_when(
    V467D %in% c(0,2) ~ "Not a problem",                 
    V467D == 1 ~ "problem",          
  ))

# Convert to factor 
data1$Distance_to_health_facility<- factor(data1$Distance_to_health_facility,
                                    levels = c("Not a problem", "problem"))

# Check result
table(data1$Distance_to_health_facility)

#SZONE(Geographical zone)
data1$SZONE
table(data1$SZONE)
data1 <- data1 %>%
  mutate(zone = factor(
    SZONE,
    levels = c(1, 2, 3, 4, 5, 6, 7,8,9),
    labels = c("Western", "Northen", "Central", "Southern Highlands",
               "Sourthen", "South west Highlands", "Lake","Eastern","Zanzibar")
  ))
table(data1$zone)


# combined SZONE

data1 <- data1 %>%
  mutate(zone = case_when(
    SZONE %in% c(4, 5) ~ 4,  # Combine Southern + Southern Highlands
    SZONE == 6 ~ 5,
    SZONE == 7 ~ 6,
    SZONE == 8 ~ 7,
    SZONE == 9 ~ 8,
    TRUE ~ SZONE
  )) %>%
  mutate(zone = factor(zone,
                       levels = 1:8,
                       labels = c("Western", "Northen", "Central", "Southern",
                                  "South west Highlands", "Lake", "Eastern", "Zanzibar")
  ))

#V024(REGIONS)
data1$V024
table(data1$V024)
data1 <- data1 %>%
  mutate(region = factor(
    V024,
    levels = c(
      1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 
      21, 22, 23, 24, 25, 26, 51, 52, 53, 54, 55
    ),
    labels = c(
      "Dodoma", "Arusha", "Kilimanjaro", "Tanga", "Morogoro", "Pwani",
      "Dar es Salaam", "Lindi", "Mtwara", "Ruvuma", "Iringa", "Mbeya",
      "Singida", "Tabora", "Rukwa", "Kigoma", "Shinyanga", "Kagera",
      "Mwanza", "Mara", "Manyara", "Njombe", "Katavi", "Simiyu", "Geita",
      "Songwe", "Kaskazini Unguja", "Kusini Unguja", "Mjini Magharibi",
      "Kaskazini Pemba", "Kusini Pemba"
    )
  ))
table(data1$region)


#ACCESS TO MASS MEDIA
#V120 & V121  
data1$V120
table(data1$V120)
data1 <- data1 %>%
  mutate(
    media = case_when(
      (V120 %in% c(0, 7)) & (V121 %in% c(0, 7)) ~ 0,
      (V120 == 1) | (V121 == 1) ~ 1,
    ),
    media = factor(media, levels = c(0, 1), labels = c("No", "Yes"))
  )
table(data1$media)


#M15, PLACE OF DELIVERY
data1$M15
table(data1$M15)

data1 <- data1 %>%
  mutate(
    place_delivery = case_when(
      M15 %in% c(
        20:27, 30:36, 40:47      
      ) ~ 1,                       
      M15 %in% c(10:14, 96) ~ 0,  
    ),
    place_delivery = factor(
      place_delivery,
      levels = c(0, 1),
      labels = c("Elsewhere", "Health facility")
    )
  )
table(data1$place_delivery)

#M14, ANTENATAL CARE
data1$M14
table(data1$M14)  
data1 <- data1 %>%
  mutate(Antenatal_care = case_when(
    
    M14 < 4 | M14== 98  ~ "< 4", 
    M14 >= 4  ~ "≥ 4",
    
  ))

# Convert to factor
data1$Antenatal_care<- factor(data1$Antenatal_care,
                                    levels = c("< 4", "≥ 4"))

# Check result
table(data1$Antenatal_care)

#V201 (PARITY, Total number of children ever born)
data1$V201
table(data1$V201)
data1 <- data1 %>%
  mutate(parity = case_when(
    V201 == 1 ~ 0,
    V201  %in% c(2,3) ~ 1,
    V201  >= 4 ~ 2 
  ), parity = factor(
    parity,
    levels = c(0, 1,2),
    labels = c("1", "2-3", "4+")
  ))
table(data1$parity)

#M017 (MODE OF DELIVERY)  
data1$M17 
table(data1$M17)
data1 <- data1 %>%
  mutate(delivery_mode = factor(
    M17,
    levels = c( 0, 1),
    labels = c("Vagina", "Caesarian section")
  ))
table(data1$delivery_mode)

#MP32 (PREGNANCY OUTCOME)  
data1$M80 
table(data1$M80)
data1 <- data1 %>%
  mutate(Pregnancy_outcome = factor(
    M80,
    levels = c( 1, 3),
    labels = c("Live birth", "Still birth")
  ))
table(data1$Pregnancy_outcome)


#V717 (OCCUPATION STATUS)  
data1$V717 
table(data1$V717)
data1 <- data1 %>%
  mutate(Occupation_status = case_when(
    V717 %in% c(0,98) ~ "Not working",
    V717%in% 1:96 ~ "Working"                 
  ))

# Convert to factor 
data1$Occupation_status<- factor(data1$Occupation_status,
                              levels = c("Not working", "Working"))

# Check result
table(data1$Occupation_status)

#V717 (HUSBAND'S OCCUPATION STATUS)  
data1$V705
table(data1$V705)
data1 <- data1 %>%
  mutate(Husband_occupation = case_when(
    V705 == 0 ~ "Not working",
    V705 %in% c(1,2,3,5,7,8,9,96) ~ "Working"
    
  ))

# Convert to factor 
data1$Husband_occupation<- factor(data1$Husband_occupation,
                                levels = c("Not working", "Working"))

# Check result
table(data1$Husband_occupation)

#V729(PARTNER'S EDUCATION)
data1$V729
table(data1$V729)
data1 <- data1 %>%
  mutate(Husband_Education = factor(case_when(
    V729 %in% c(0,1) ~ "No education",                 
    V729 %in% c(2,3) ~ "Primary",           
    V729 %in% c(4,5) ~ "Secondary/Higher"
  ),
  levels = c("No education", "Primary", "Secondary/Higher")))

# Check result
table(data1$Husband_Education)


#*****************dependent variables************************************************#

### OUTCOME VARIABLE
data1 <- data1 %>%
  mutate(
    
    # valid postnatal check AFTER discharge by health personnel (10–22)
    check_after_42 = if_else(
      M66 == 1 & M68 >= 10 & M68 <= 22,
      M67,
      NA_real_
    ),
    
    # indicator: postnatal care within 42 days
    cpc_w = case_when(
      
      # YES cases 
      check_after_42 %in% c(298, 299) ~ 1,
      
      # NA cases 
      check_after_42 %in% c(398, 399, 998, 999) ~ NA_real_,
      
      # hours (always within 42 days)
      check_after_42 >= 100 & check_after_42 <= 199 ~ 1,
      
      # days ≤ 42
      check_after_42 >= 200 & check_after_42 <= 242 ~ 1,
      
      # weeks ≤ 6
      check_after_42 >= 300 & check_after_42 <= 306 ~ 1,
      
      # everything else
      TRUE ~ 0
    ),
    
    # labelled factor 
    cpc_w = factor(
      cpc_w,
      levels = c(0,1),
      labels = c("No","Yes")
    )
  )





# EXPLORATORY ANALYSIS
# Survey design
mysurvey<-svydesign(id=data1$HID, data=data1, strata=data1$V022,  weight=data1$wt, nest=T)
options(survey.lonely.psu="adjust")


#*********************frequency of women with live and still baby*********************#
#****************Unweighted sample size***********************************************#
table(data1$Pregnancy_outcome)

#***************Weighted sample size***************************************************#
svytable(~Pregnancy_outcome, mysurvey)

# prevalence of pnc for mothers after discharged
# to get frequencies
svytable(~ cpc_w, mysurvey)

# to get proportions
prop.table(svytable(~  cpc_w, mysurvey))

pnc_prev <- svymean(~ M66, mysurvey)
pnc_prev

#table of proportions
table1 <- prop.table(svytable(~ cpc_w, mysurvey))
table1

## bar plot
# Weighted proportions
pnc_prop <- prop.table(svytable(~ cpc_w, mysurvey))

# Convert to data frame
pnc_df <- as.data.frame(pnc_prop)
colnames(pnc_df) <- c("PNC", "proportion")

ggplot(pnc_df, aes(x = PNC, y = proportion * 100)) +
  geom_col(fill = "blue", width = 0.4) +
  geom_text(
    aes(label = scales::number(proportion * 100, accuracy = 1)),
    vjust = -0.4,
    size = 5
  ) +
  scale_y_continuous(
    limits = c(0, 100)
  ) +
  labs(
    title = "Mothers postnatal care uptake",
    x = "Postnatal care",
    y = "Prevalence (%)"
  ) +
  theme_classic()


# MCAR , ANALYSIS IGNORING MISSING DATA
data1 <- data1%>%select( residence,Education_attainment,media, place_delivery, delivery_mode, Antenatal_care,
                         Husband_Education, Husband_occupation, parity, zone, V002, V022, wt, cpc_w,HID)

data1 <- na.omit(data1)
dim(data1)

## STATA DATASET
write_dta(data1, "C:/Users/nzowa/Documents/2nd year Master/2nd semester/Master thesis/My thesis/data1.dta")


# to reset the reference level of the zone
levels(factor(data1$zone))
data1$zone <- relevel(factor(data1$zone), ref = "Zanzibar")


## Model without interaction
# Survey design
design <- svydesign(
  id = ~HID,
  strata = ~V022,
  weights = ~wt,
  data = data1,
  nest = TRUE
)

model1 <- svyglm(
  cpc_w ~ Education_attainment + residence + media + place_delivery + delivery_mode + Antenatal_care +
    Husband_Education + zone,
  design = design,
  family = quasibinomial()
)

summary(model1)
## multicollinearity (GVIF)
vif(model1)

## with interaction
# Survey design
design <- svydesign(
  id = ~HID,
  strata = ~V022,
  weights = ~wt,
  data = data1,
  nest = TRUE
)

model <- svyglm(
  cpc_w ~ Education_attainment + residence + media + place_delivery + delivery_mode + Antenatal_care +
    Husband_Education + zone + place_delivery*zone + delivery_mode*zone + Antenatal_care*zone  ,
  design = design,
  family = quasibinomial()
)

summary(model)


## multicollinearity(GVIF)
vif(model)




##*******************************CHILDREN**************************************************#
####NEW
data2<-data %>%
  filter( P19<59 , M80==1)%>%select(CASEID,V013,V149,V501,V190,V025,V729,V705,V717,SZONE,V024,V120,
                                  V121,V467D,M15,M14,V201,M17,P32,V022,V002,V021,V005,M70,wt,M80,M71,M72)
data2$HID <- paste(data2$V021, data2$V002)
table(data2$HID)[table(data2$HID) > 1]

dim(data2)


#*****independent variable for analysis***************************************************#
#*V013,V149,V501,V190,V025,SZONE,V024,V120,V121,M15,M14,V208,M017
#V013 (AGE)
data2$V013
data2 <- data2 %>%
  mutate(age = case_when(
    V013 == 1 ~ "15-19",                 
    V013 %in% 2:4 ~ "20-34",             
    V013 %in% 5:7 ~ "35+"                
  ))

# Convert to factor 
data2$age <- factor(data2$age,
                    levels = c("15-19", "20-34", "35+"))

# Check result
table(data2$age)

#V149(EDUCATION)
data2$V149
data2 <- data2 %>%
  mutate(Education_attainment = case_when(
    V149 %in% c(0,1,98) ~ "No education",                 
    V149 %in% c(2,3) ~ "Primary",           
    V149 %in% c(4,5) ~ "Secondary/Higher"
  ))

# Convert to factor 
data2$Education_attainment<- factor(data2$Education_attainment,
                                    levels = c("No education", "Primary", "Secondary/Higher"))

# Check result
table(data2$Education_attainment)

#V149(MARITAL STATUS)
data2$V501
data2 <- data2 %>%
  mutate(marital_status = case_when(
    V501 == 0 ~ "Never married",
    V501%in% c(1,2) ~ "Married/Partened",                 
    V501 %in% c(4,5) ~ "Divorced/Separated",           
    V501 ==3 ~ "Widowed"
  ))

# Convert to factor 
data2$marital_status<- factor(data2$marital_status,
                            levels = c("Never married", "Married/Partened", "Divorced/Separated","Widowed"))

# Check result
table(data2$marital_status)


#V190(WEALTH INDEX)
data2$V190
data2 <- data2 %>%
  mutate(wealth_index = case_when(
    
    V190%in% c(1,2) ~ "Poor", 
    V190 ==3 ~ "Middle",
    V190 %in% c(4,5) ~ "Rich",           
    
  ))

# Convert to factor 
data2$wealth_index<- factor(data2$wealth_index,
                            levels = c("Poor", "Middle", "Rich"))

# Check result
table(data2$wealth_index)



#V025(PLACE OF RESIDENCE)
data2$V025
table(data2$V025)
data2 <- data2 %>%
  mutate(residence = factor(
    V025,
    levels = c( 1, 2),
    labels = c("Urban", "rural")
  ))
table(data2$residence)

#V467D(DISTANCE TO HEALTH FACILITY)
data2$V467D
data2 <- data2 %>%
  mutate(Distance_to_health_facility = case_when(
    V467D %in% c(0,2) ~ "Not a problem",                 
    V467D == 1 ~ "problem",          
  ))

# Convert to factor
data2$Distance_to_health_facility<- factor(data2$Distance_to_health_facility,
                                          levels = c("Not a problem", "problem"))

# Check result
table(data2$Distance_to_health_facility)


# combined SZONE
data2 <- data2 %>%
  mutate(zone = case_when(
    SZONE %in% c(4, 5) ~ 4,  # Combine Southern + Southern Highlands
    SZONE == 6 ~ 5,
    SZONE == 7 ~ 6,
    SZONE == 8 ~ 7,
    SZONE == 9 ~ 8,
    TRUE ~ SZONE
  )) %>%
  mutate(zone = factor(zone,
                       levels = 1:8,
                       labels = c("Western", "Northen", "Central", "Southern",
                                  "South west Highlands", "Lake", "Eastern", "Zanzibar")
  ))
table(data2$zone)

#V024(REGIONS)
data2$V024
table(data2$V024)
data2 <- data2 %>%
  mutate(region = factor(
    V024,
    levels = c(
      1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 
      21, 22, 23, 24, 25, 26, 51, 52, 53, 54, 55
    ),
    labels = c(
      "Dodoma", "Arusha", "Kilimanjaro", "Tanga", "Morogoro", "Pwani",
      "Dar es Salaam", "Lindi", "Mtwara", "Ruvuma", "Iringa", "Mbeya",
      "Singida", "Tabora", "Rukwa", "Kigoma", "Shinyanga", "Kagera",
      "Mwanza", "Mara", "Manyara", "Njombe", "Katavi", "Simiyu", "Geita",
      "Songwe", "Kaskazini Unguja", "Kusini Unguja", "Mjini Magharibi",
      "Kaskazini Pemba", "Kusini Pemba"
    )
  ))
table(data2$region)


#ACCESS TO MASS MEDIA
#V120 & V121  
data2$V120
table(data2$V120)  
data2 <- data2 %>%
  mutate(
    media = case_when(
      (V120 %in% c(0, 7)) & (V121 %in% c(0, 7)) ~ 0,
      (V120 == 1) | (V121 == 1) ~ 1,
    ),
    media = factor(media, levels = c(0, 1), labels = c("No", "Yes"))
  )
table(data2$media)


#M15, PLACE OF DELIVERY
data2$M15                                                     
table(data2$M15)     

data2 <- data2 %>%
  mutate(
    place_delivery = case_when(
      M15 %in% c(
        20:27, 30:36, 40:47      
      ) ~ 1,                       
      M15 %in% c(10:14, 96) ~ 0,  
    ),
    place_delivery = factor(
      place_delivery,
      levels = c(0, 1),
      labels = c("Elsewhere", "Health facility")
    )
  )
table(data2$place_delivery)

#M14, ANTENATAL CARE(there is missing values here)
data2$M14
table(data2$M14)  
data2 <- data2 %>%
  mutate(Antenatal_care = case_when(
    
    M14 < 4 | M14== 98  ~ "< 4", 
    M14 >= 4  ~ "≥ 4",
    
  ))

# Convert to factor (optional but better for analysis)
data2$Antenatal_care<- factor(data2$Antenatal_care,
                              levels = c("< 4", "≥ 4"))

# Check result
table(data2$Antenatal_care)

#V201 (PARITY, Total number of children ever born)
data2$V201
table(data2$V201)
data2 <- data2 %>%
  mutate(parity = case_when(
    V201 == 1 ~ 0,
    V201  %in% c(2,3) ~ 1,
    V201  >= 4 ~ 2 
  ), parity = factor(
    parity,
    levels = c(0, 1,2),
    labels = c("1", "2-3", "4+")
  ))
table(data2$parity)


#M017 (MODE OF DELIVERY)  
data2$M17 
table(data2$M17)
data2 <- data2 %>%
  mutate(delivery_mode = factor(
    M17,
    levels = c( 0, 1),
    labels = c("Vagina", "Caesarian section")
  ))
table(data2$delivery_mode)

#MP32 (PREGNANCY OUTCOME)  
data2$M80 
table(data2$M80)
data2 <- data2 %>%
  mutate(Pregnancy_outcome = factor(
    M80,
    levels = c( 1, 3),
    labels = c("Live birth", "Still birth")
  ))
table(data2$Pregnancy_outcome)


#V717 (OCCUPATION STATUS)  
data2$V717 
table(data2$V717)
data2 <- data2 %>%
  mutate(Occupation_status = case_when(
    V717 %in% c(0,98) ~ "Not working",
    V717%in% 1:96 ~ "Working"                 
  ))

# Convert to factor (optional but better for analysis)
data2$Occupation_status<- factor(data2$Occupation_status,
                                 levels = c("Not working", "Working"))

# Check result
table(data2$Occupation_status)

#V717 (HUSBAND'S OCCUPATION STATUS)  
data2$V705
table(data2$V705)
data2 <- data2 %>%
  mutate(Husband_occupation = case_when(
    V705 == 0 ~ "Not working",
    V705 %in% 1:96 ~ "Working"
    ))

# Convert to factor (optional but better for analysis)
data2$Husband_occupation<- factor(data2$Husband_occupation,
                                  levels = c("Not working", "Working"))

# Check result
table(data2$Husband_occupation)

#V729(PARTNER'S EDUCATION)
data2$V729
table(data2$V729)
data2 <- data2 %>%
  mutate(Husband_Education = case_when(
    V729 %in% c(0,1) ~ "No education",                 
    V729 %in% c(2,3) ~ "Primary",           
    V729 %in% c(4,5) ~ "Secondary/Higher"
  ))

# Convert to factor (optional but better for analysis)
data2$Husband_Education<- factor(data2$Husband_Education,
                          levels = c("No education", "Primary", "Secondary/Higher"))

# Check result
table(data2$Husband_Education)


#*****************dependent variables***********************************************

data2 <- data2 %>%
  mutate(
    
    # valid postnatal check AFTER discharge by health personnel (10–22)
    check_after_42 = if_else(
      M70 == 1 & M72 >= 10 & M72 <= 22,
      M71,
      NA_real_
    ),
    
    # indicator: postnatal care within 42 days
    cpc_c = case_when(
      
      # YES cases 
      check_after_42 %in% c(298, 299) ~ 1,
      
      # NA cases
      check_after_42 %in% c(398, 399, 998, 999) ~ NA_real_,
      
      # hours (always within 42 days)
      check_after_42 >= 100 & check_after_42 <= 199 ~ 1,
      
      # days ≤ 42
      check_after_42 >= 200 & check_after_42 <= 242 ~ 1,
      
      # weeks ≤ 6
      check_after_42 >= 300 & check_after_42 <= 306 ~ 1,
      
      # everything else
      TRUE ~ 0
    ),
    
    # labelled factor
    cpc_c = factor(
      cpc_c,
      levels = c(0,1),
      labels = c("No","Yes")
    )
  )
table(data2$cpc_c)


# EXPLORATORY DATA ANALYSIS
## SURVEY DESIGN
design <- svydesign(
  id = ~HID,
  strata = ~V022,
  weights = ~wt,
  data = data2,
  nest = TRUE
)
#*********************frequency of women with live and still baby*********************#
#****************Unweighted sample size***********************************************#
table(data2$Pregnancy_outcome)

#***************Weighted sample size***************************************************#
svytable(~Pregnancy_outcome, design)

# to get frequencies
svytable(~ cpc_c, design)

## bar plot
# Weighted proportions
prop.table(svytable(~  cpc_c, design))
pnc_prop <- prop.table(svytable(~ cpc_c, design))

# Convert to data frame
pnc_df <- as.data.frame(pnc_prop)
names(pnc_df) <- c("PNC", "proportion")

ggplot(pnc_df, aes(x = PNC, y = proportion * 100)) +
  geom_col(fill = "blue", width = 0.4) +
  geom_text(
    aes(label = scales::number(proportion * 100, accuracy = 1)),
    vjust = -0.4,
    size = 5
  ) +
  scale_y_continuous(
    limits = c(0, 100)
  ) +
  labs(
    title = "Children postnatal care uptake",
    x = "Postnatal care",
    y = "Prevalence (%)"
  ) +
  theme_classic()

##### using minimal theme
ggplot(pnc_df, aes(x = PNC, y = proportion)) +
  geom_col(fill = "blue", width = 0.4) +
  geom_text(
    aes(label = percent(proportion, accuracy = 1)),
    vjust = -0.4,
    size = 5
  ) +
  scale_y_continuous(
    labels = scales::percent_format(accuracy = 1),
    limits = c(0, 1)
  ) +
  labs(
    title = "Children postnatal care uptake",
    x = "Postnatal care",
    y = "Prevalence(%)"
  ) +
  theme_minimal()


# MCAR , ANALYSIS IGNORING MISSING DATA
data2 <- data2%>%select(Education_attainment,media, place_delivery, delivery_mode, Antenatal_care,
                        Husband_Education, Husband_occupation, zone, V002, V022, wt, cpc_c,HID, wealth_index)
data2 <- na.omit(data2)
dim(data2)

## STATA DATASET
write_dta(data2, "C:/Users/nzowa/Documents/2nd year Master/2nd semester/Master thesis/My thesis/data2.dta")


# to reset the reference level of the zone
levels(factor(data2$zone))
data2$zone <- relevel(factor(data2$zone), ref = "Zanzibar")


# MODEL WHICH ACCOUNT FOR THE DESIGN, WITH ALL INTERACTIONS
# Survey design
design <- svydesign(
  id = ~HID,
  strata = ~V022,
  weights = ~wt,
  data = data2,
  nest = TRUE
)

model2 <- svyglm(
  cpc_c ~ Education_attainment + media + place_delivery + delivery_mode + Antenatal_care +
    Husband_Education + zone + zone*place_delivery,
  design = design,
  family = quasibinomial()
)

summary(model2)

### MULTICOLLINEARITY TEST(GVIF)
vif(model2)


# MODEL WHICH ACCOUNT FOR THE DESIGN, NO INTERACTION
# Survey design
design <- svydesign(
  id = ~HID,
  strata = ~V022,
  weights = ~wt,
  data = data2,
  nest = TRUE
)

model3 <- svyglm(
  cpc_c ~ Education_attainment + media + place_delivery + delivery_mode + Antenatal_care +
    Husband_Education + zone,
  design = design,
  family = quasibinomial()
)

summary(model3)

## MULTICOLINEARITY TEST(GVIF)
vif(model3)


















































