---
title: "decisions"
output: html_document
---

1) switched from opioids to Open Payments × brand share, since it felt more fruitful topic-wise and provided much more valuable analysis
also thought it would be better engineering-wise since i'd be cleaning, munging, and then combining two different datasets

12/19/26: The file has been loaded, everything has been put in place, try to find out arrow or duckdb for your data

## Brand claim suppression (2024 Part D, By Provider)

Counts of `Brnd_Sprsn_Flag` (from `count()`):

| Flag | Prescribers | Meaning |
|------|------------:|---------|
| `*`  | 346,041 | Brand claims were 1–10, so CMS hid the value |
| `#`  | 276,237 | Not small, but hidden so a `*` value can't be worked out by subtraction |
| NA   | 794,605 | Not suppressed; `Brnd_Tot_Clms` has a real value |
| **Total** | **1,416,883** | Matches the CMS row count |

- 43.9% of prescribers have suppressed brand claims, so brand share
  can only be calculated for 56.1%.
- Possible selection bias: suppression hits low-volume prescribers, so
  the usable group leans toward higher-volume prescribers.
- To check next: is suppression concentrated in certain specialties?

(TODO: confirm the exact `*` / `#` definitions in the CMS data dictionary.)

12/27/26:
- Load only 7 of 84 columns: Prscrbr_NPI, Prscrbr_Type, Prscrbr_Type_Src,
  Prscrbr_State_Abrvtn, Tot_Clms, Brnd_Tot_Clms, Brnd_Sprsn_Flag.
  Why: memory dropped from ~795 MB to ~162 MB, so 12 years (~2 GB) fits on a laptop.
- Switched from read.csv to read_csv. Why: faster, and shows column types.
- Prscrbr_NPI stored as text. Why: it's the join key for Open Payments,
  and IDs are labels, not numbers.
- Kept Prscrbr_Type_Src to check later whether results hold across
  specialty sources (NPPES vs. claims).
  
12/29/26:
## Brand share distribution (2024)
- `brand_share = Brnd_Tot_Clms / Tot_Clms`, calculated for the 794,605
  prescribers whose brand claims aren't suppressed (622,278 are NA).
- Summary: median 0.116, mean 0.174, range 0–1. The mean is above the
  median, so the distribution is right-skewed.
- Histogram: big spike at 0 (~180K prescribers with no brand claims),
  main hump around 0.08–0.15, long right tail, and a spike at 1.00
  (~25K prescribers with only brand claims).
- The 1.00 spike is mostly low-volume prescribers: the most common
  brand claim counts there are 11–20. (11 is the smallest value CMS
  shows; 1–10 are suppressed.) A brand share of 1.0 from 11 claims is
  much less meaningful than one from 1,000 claims.
- Next step: consider a minimum total-claims cutoff before comparing
  prescribers, and check which specialties make up the 0 and 1.00 spikes.
  
12/30/26:
- Analysis limited to Open Payments covered recipients. Excluded pharmacists, 
pharmacies, and students/residents, because they can't appear in Open Payments. 
Source: CMS Open Payments Glossary.
- Filtered to Open Payments covered recipients (101 types): 1,416,883 → 1,310,633 
prescribers (106,250 dropped). The brand_share = 1.00 spike disappears after filtering. 
740,003 covered prescribers have an unsuppressed brand share.