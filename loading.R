library(tidyverse)
library(dplyr)


partd_2024 <- read_csv(
  "data/Medicare_Part_D_Prescribers_by_Provider_2024.csv",
  col_select = c(Prscrbr_NPI, Prscrbr_Type, Prscrbr_Type_Src, Prscrbr_State_Abrvtn,
                 Tot_Clms, Brnd_Tot_Clms, Brnd_Sprsn_Flag),
  col_types  = cols(Prscrbr_NPI = col_character())
)

covered_types <- c("Internal Medicine", "Hospitalist", "Pediatric Medicine", "Pediatrics",
                   "Family Practice", "Family Medicine", "General Practice", "Emergency Medicine",
                   "Physical Medicine and Rehabilitation", "Physical Medicine & Rehabilitation",
                   "General Surgery", "Surgery", "Neurology", "Cardiology", "Interventional Cardiology",
                   "Clinical Cardiac Electrophysiology", "Advanced Heart Failure and Transplant Cardiology",
                   "Adult Congenital Heart Disease", "Otolaryngology", "Orthopedic Surgery",
                   "Orthopaedic Surgery", "Allergy/ Immunology", "Gastroenterology",
                   "Psychiatry & Neurology", "Psychiatry", "Neuropsychiatry", "Geriatric Psychiatry",
                   "Obstetrics & Gynecology", "Gynecological Oncology", "Nephrology", "Dermatology",
                   "Micrographic Dermatologic Surgery", "Interventional Pain Management", "Pain Management",
                   "Sleep Medicine", "Endocrinology", "Ophthalmology", "Anesthesiology",
                   "Hematology-Oncology", "Hematology", "Medical Oncology", "Surgical Oncology",
                   "Radiation Oncology", "Hematopoietic Cell Transplantation and Cellular Therapy",
                   "Urology", "Rheumatology", "Osteopathic Manipulative Medicine", "Infectious Disease",
                   "Geriatric Medicine", "Plastic and Reconstructive Surgery", "Plastic Surgery",
                   "Hand Surgery", "Pulmonary Disease", "Critical Care (Intensivists)",
                   "Thoracic Surgery", "Thoracic Surgery (Cardiothoracic Vascular Surgery)",
                   "Cardiac Surgery", "Vascular Surgery", "Peripheral Vascular Disease", "Phlebology",
                   "Neurosurgery", "Neurological Surgery", "Colorectal Surgery (Proctology)",
                   "Colon & Rectal Surgery", "Hospice and Palliative Care", "Interventional Radiology",
                   "Diagnostic Radiology", "Radiology", "Nuclear Medicine", "Preventive Medicine",
                   "Addiction Medicine", "Sports Medicine", "Neuromusculoskeletal Medicine, Sports Medicine",
                   "Pathology", "Medical Genetics", "Medical Genetics and Genomics", "Clinical Pharmacology",
                   "Legal Medicine", "Medical Toxicology", "Epileptologists",
                   "Undersea and Hyperbaric Medicine", "Electrodiagnostic Medicine","Dentist", "Oral Surgery (Dentist only)", "Oral & Maxillofacial Surgery",
                   "Maxillofacial Surgery", "Prosthodontics", "Periodontics", "Oral Medicine",
                   "Oral Medicinist", "Oral and Maxillofacial Pathology", "Orofacial Pain","Podiatry", "Optometry", "Chiropractic",
                   "Podiatry", "Optometry", "Chiropractic","Physician Assistant", "Nurse Practitioner", "Certified Clinical Nurse Specialist",
                   "Certified Nurse Midwife", "Certified Registered Nurse Anesthetist (CRNA)",
                   "Anesthesiology Assistant")

partd_2024 %>% count(Brnd_Sprsn_Flag)

partd_2024 <- partd_2024 %>% mutate(brand_share = Brnd_Tot_Clms / Tot_Clms)

#ggplot(partd_2024, aes(x = brand_share)) + geom_histogram()
#main histogram breaking down brand share

summary(partd_2024$brand_share)

partd_2024 %>%
  filter(brand_share == 1) %>%
  count(Brnd_Tot_Clms, sort = TRUE)

partd_2024 %>%
  filter(brand_share == 1) %>%
  count(Prscrbr_Type_Src, sort = TRUE)

partd_2024 %>%
  filter(brand_share == 0 ) %>%
  count(Prscrbr_Type_Src, sort = TRUE)

partd_2024 %>%
  filter(brand_share == 1) %>%
  count(Prscrbr_Type, sort = TRUE)

partd_2024 %>%
  filter(brand_share == 0 ) %>%
  count(Prscrbr_Type, sort = TRUE)

partd_covered <- partd_2024 %>% filter(Prscrbr_Type %in% covered_types)

ggplot(partd_covered, aes(x = brand_share)) + geom_histogram()