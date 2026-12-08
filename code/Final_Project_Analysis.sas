libname final "/home/u64551227/Final_Project/data";

ods graphics on;

ods html
path="/home/u64551227/Final_Project/output"
file="Final_Project_Report.html"
style=htmlblue;

ods text= "Research Question:";

ods text=
"Are rural patients less likely than urban patients to be up-to-date on breast cancer screening after adjusting for age, insurance type, annual wellness visit completion, primary care provider assignment, reminder status, and no-show history?";
ods text=
"Hypothesis:
Rural patients will have lower odds of being up-to-date on breast cancer screening compared with urban patients.";
ods text=
"Methods:";

ods text=
"This analysis included 500 patients aged 40 to 74 years. The primary outcome was Up_To_Date_Screening. The primary predictor was Rural_Urban residence status. Descriptive statistics, chi-square testing, crude logistic regression, and adjusted logistic regression were performed.";

title1 "Table 1. Study Population Characteristics";
proc freq data=final."DATA.BC"n;

tables

race_ethnicity
insurance
rural_urban
annual_wellness_visit
no_show_history
pcp_assigned
reminder_sent
up_to_date_screening;

run;

ods text=
"Table 1 summarizes the study population. The sample consisted of 500 patients with a mean age of 57.8 years (SD=10.4). Overall, 76.4 percent of patients were up-to-date on breast cancer screening.";

title1 "Table 2. Rural and Urban Breast Cancer Screening Status";
proc freq data=final."DATA.BC"n;

tables rural_urban*up_to_date_screening / chisq;

run;

ods text=
"Screening completion differed significantly between rural and urban patients. Among rural patients, 70.6 percent were up-to-date on breast cancer screening compared with 79.4 percent of urban patients (Chi-square=4.83, p=0.028).";

title1 "Age Summary Statistics";

proc means data=final."DATA.BC"n;

var age;

run;

title1 "Figure 1. Breast Cancer Screening Completion by Rural and Urban Residence";

proc sgplot data=final."DATA.BC"n;

vbar rural_urban /
group=up_to_date_screening
groupdisplay=cluster;

run;

ods text=
"Figure 1 demonstrates higher screening completion rates among urban patients compared with rural patients.";

title1 "Figure 2. Breast Cancer Screening Completion by Annual Wellness Visit Status";

proc sgplot data=final."DATA.BC"n;

vbar annual_wellness_visit /
group=up_to_date_screening
groupdisplay=cluster;

run;

ods text=
"Figure 2 suggests that patients who completed annual wellness visits were more likely to be up-to-date on breast cancer screening.";


ods text= "Crude Logistic Regression"; 

title1 "Crude Logistic Regression Model";

proc logistic data=final."DATA.BC"n descending; 

class rural_urban(ref="Urban") / param=ref; 

model up_to_date_screening = rural_urban; 

run; 

ods text= "Crude logistic regression demonstrated that rural patients had significantly lower odds of being up-to-date on breast cancer screening compared with urban patients (OR=0.623, 95% CI: 0.408-0.952, p=0.0287).";

ods text="Adjusted Logistic Regression";

title1 "Adjusted Logistic Regression Model";

proc logistic data=final."DATA.BC"n descending;

class
rural_urban(ref="Urban")
insurance(ref="Commercial")
annual_wellness_visit(ref="No")
pcp_assigned(ref="No")
reminder_sent(ref="No")
/ param=ref;

model up_to_date_screening =

rural_urban
age
insurance
annual_wellness_visit
pcp_assigned
reminder_sent
no_show_history;

run;

ods text=
"After adjustment for age, insurance type, annual wellness visit completion, PCP assignment, reminder status, and no-show history, rural residence remained significantly associated with lower screening completion. Rural patients demonstrated approximately 41 percent lower odds of being up-to-date on breast cancer screening compared with urban patients. (OR=0.593, 95% CI: 0.384-0.916, p=0.0185).";

ods text=
"No-show history was also significantly associated with screening completion (p=0.0286). Annual wellness visit completion approached statistical significance (p=0.0601).";

ods text="Conclusion";

ods text=
"Overall, rural patients were significantly less likely to be up-to-date on breast cancer screening than urban patients. This disparity remained significant after adjustment for demographic and healthcare utilization factors, suggesting that targeted interventions may be needed to improve screening rates among rural populations.";


ods html close;