---
title: "decisions"
output: html_document
---

1) You have Opioid_* and Opioid_LA_*. What does "LA" stand for, and why would CMS track it separately? (Hint: it's a type of opioid formulation, and it's considered higher risk.)
From my research, LA means "Long Acting", which means that they are set to last longer than normal pills.

2) Opioid_Prscrbr_Rate: a rate of what out of what? Look at the other columns. Which one do you think is the denominator? This answers the "what do I divide by?" question from earlier.
Prscrbr_NPI
Prscrbr_Last_Org_Name
Prscrbr_First_Name
Prscrbr_MI
Prscrbr_Crdntls
Prscrbr_Ent_Cd
Prscrbr_St1
Prscrbr_St2
Prscrbr_City
Prscrbr_State_Abrvtn
Prscrbr_State_FIPS
Prscrbr_Zip5
Prscrbr_RUCA
Prscrbr_RUCA_Desc
Prscrbr_Cntry
Prscrbr_Type
Prscrbr_Type_Src
Tot_Clms
Tot_30day_Fills
Tot_Drug_Cst
Tot_Day_Suply
Tot_Benes
GE65_Sprsn_Flag
GE65_Tot_Clms
GE65_Tot_30day_Fills
GE65_Tot_Drug_Cst
GE65_Tot_Day_Suply
GE65_Bene_Sprsn_Flag
GE65_Tot_Benes
Brnd_Sprsn_Flag
Brnd_Tot_Clms
Brnd_Tot_Drug_Cst
Gnrc_Sprsn_Flag
Gnrc_Tot_Clms
Gnrc_Tot_Drug_Cst
Othr_Sprsn_Flag
Othr_Tot_Clms
Othr_Tot_Drug_Cst
MAPD_Sprsn_Flag
MAPD_Tot_Clms
MAPD_Tot_Drug_Cst
PDP_Sprsn_Flag
PDP_Tot_Clms
PDP_Tot_Drug_Cst
LIS_Sprsn_Flag
LIS_Tot_Clms
LIS_Drug_Cst
NonLIS_Sprsn_Flag
NonLIS_Tot_Clms
NonLIS_Drug_Cst
Opioid_Tot_Clms
Opioid_Tot_Drug_Cst
Opioid_Tot_Suply
Opioid_Tot_Benes
Opioid_Prscrbr_Rate
Opioid_LA_Tot_Clms
Opioid_LA_Tot_Drug_Cst
Opioid_LA_Tot_Suply
Opioid_LA_Tot_Benes
Opioid_LA_Prscrbr_Rate
Antbtc_Tot_Clms
Antbtc_Tot_Drug_Cst
Antbtc_Tot_Benes
Antpsyct_GE65_Sprsn_Flag
Antpsyct_GE65_Tot_Clms
Antpsyct_GE65_Tot_Drug_Cst
Antpsyct_GE65_Bene_Suprsn_Flag
Antpsyct_GE65_Tot_Benes
Bene_Avg_Age
Bene_Age_LT_65_Cnt
Bene_Age_65_74_Cnt
Bene_Age_75_84_Cnt
Bene_Age_GT_84_Cnt
Bene_Feml_Cnt
Bene_Male_Cnt
Bene_Race_Wht_Cnt
Bene_Race_Black_Cnt
Bene_Race_Api_Cnt
Bene_Race_Hspnc_Cnt
Bene_Race_Natind_Cnt
Bene_Race_Othr_Cnt
Bene_Dual_Cnt
Bene_Ndual_Cnt
Bene_Avg_Risk_Scre

3) Clms vs. Suply vs. Benes: these are three different ways to measure "how much opioid prescribing." What does each one count, and which would you use as your main measure?
Clms (Claims), Supply (Services/Supplies), and Benes (Beneficiaries)
Benes (Beneficiaries). The number of unique Medicare enrollees who received a specific service, medication, or supply. Each person is counted only once per row or category, regardless of how many times they visited a doctor or filled a prescription.
Clms (Claims). The total number of billing transactions or invoices submitted by providers or suppliers to Medicare. One claim can include multiple line items, or a single beneficiary might generate multiple claims over a year.
Supply (or Services / Day Supply). The total volume or quantity of items, units, or days dispensed. Depending on the specific dataset, this appears as Tot_Srvcs (total services/supplies rendered, such as individual test strips or pills) or Tot_Day_Suply (total days' supply for Part D prescription drugs).

Your grouping columns
4. Prscrbr_State_Abrvtn: your state column, easy.

5. Prscrbr_Type vs. Prscrbr_Type_Src: what does the _Src column tell you, and why might it matter?
Prscrbr_Type_Src (Source of Provider Specialty) is a flag variable in Centers for Medicare & Medicaid Services (CMS) Part D prescriber datasets that indicates how a prescriber's specialty type (Prscrbr_Type) was determined.

6. Prscrbr_RUCA: look up what RUCA means. It could add an urban vs. rural angle for free.
Prscrbr_RUCA is the Prescriber Rural-Urban Commuting Area (RUCA) code, which classifies the geographic location of a healthcare provider's practice—ranging from metropolitan cores to isolated rural areas—based on U.S. Census tract population density, urbanization, and daily work-commuting patterns.

Suppression, a trap to check
7. Many column groups have a _Sprsn_Flag (Brnd, Gnrc, GE65…), but the opioid columns don't. So how does CMS handle a prescriber with very few opioid claims? Read the definitions for Opioid_Tot_Clms and look for the note. It will matter when you calculate state totals.
"Micropolitan area core: primary flow within an urbanized area of 50,000 or greater"


12/19/26: The file has been loaded, everything has been put in place, try to find out arrow or duckdb for your data