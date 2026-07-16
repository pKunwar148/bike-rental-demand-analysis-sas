# 🚲 Bike Rental Demand Analysis Using SAS

![SAS](https://img.shields.io/badge/SAS-Statistical%20Analysis-1F77B4)
![Business Analytics](https://img.shields.io/badge/Business-Analytics-2CA02C)
![Regression](https://img.shields.io/badge/Model-General%20Linear%20Model-F39C12)
![Dataset](https://img.shields.io/badge/Data-731%20Daily%20Observations-lightgrey)

> An end-to-end business analytics project using SAS, statistical visualization, hypothesis testing, ANOVA, and multivariable regression to identify the key drivers of daily bike-rental demand and support operational decision-making.

---

## 📌 Project Overview

This project analyzes **731 daily bike-sharing observations** from Washington, D.C. and Arlington, Virginia.

The analysis follows the complete analytics lifecycle:

**Business Problem → Data Preparation → Visualization → Statistical Analysis → Model Validation → Business Decision**

The objective was to identify the factors influencing daily bike-rental demand and translate the results into recommendations for capacity planning, staffing, maintenance, and bike redistribution.

---

## 🎯 Business Questions

This project addresses the following questions:

1. What is the average daily bike-rental demand?
2. Is average demand significantly higher than 4,000 rentals per day?
3. Does demand differ between weekdays and weekends?
4. Does rental demand vary significantly across seasons?
5. How do season, weather, temperature, humidity, and windspeed jointly influence demand?
6. How can the findings support business and operational decisions?

---

## 🔄 Analytics Lifecycle

```text
Business Problem
       ↓
Data Preparation and Validation
       ↓
Exploratory Data Analysis
       ↓
Statistical Analysis and Modeling
       ↓
Model Diagnostics
       ↓
Business Interpretation
       ↓
Operational Recommendations
```

---

## 🗂️ Dataset

The dataset contains **731 daily observations** and includes:

- Casual rentals
- Registered rentals
- Total daily rentals
- Season
- Month
- Working-day status
- Weather condition
- Temperature
- Humidity
- Windspeed

A new response variable, `total_rentals`, was created by combining casual and registered rentals.

---

## 🧹 Data Preparation and Validation

The data-preparation process included:

- Importing the dataset into SAS
- Examining the data structure using `PROC CONTENTS`
- Creating the `total_rentals` variable
- Creating weekday and weekend categories
- Relabeling seasonal categories
- Checking for missing values
- Validating calculated variables
- Preparing categorical and continuous predictors for analysis

No missing values were found in the primary variables used in the analysis.

---

## 📊 Exploratory Data Analysis

### Seasonal Demand

![Total daily rentals by season](assets/seasonal_demand.png)

Fall had the highest average and median rental demand, while spring had the lowest. These visible differences supported further testing using one-way ANOVA.

---

### Weather and Rental Demand

![Average rentals by weather condition](assets/weather_demand.png)

Clear-weather days generated the highest average demand. Light rain or snow generated the lowest demand, showing that unfavorable weather conditions significantly reduce bike usage.

---

### Customer Mix by Season

![Casual and registered rentals by season](assets/customer_mix.png)

Registered users generated substantially more rentals than casual users across every season, indicating that repeat customers form the company’s core customer base.

---

## 🧪 Statistical Methods

The following analytical methods were applied:

- One-sample inference
- Two-sample hypothesis testing
- One-way ANOVA
- General Linear Modeling
- Confidence-interval estimation
- Parameter interpretation
- Residual diagnostics
- Observed-versus-predicted analysis

---

## 1️⃣ One-Sample Inference

A one-sample t-test evaluated whether average daily rental demand differed from a benchmark of **4,000 rentals per day**.

### Result

- Sample mean: approximately **4,504 rentals per day**
- Sample size: **731 days**
- The average was statistically significantly different from 4,000 rentals per day.

This indicates strong overall utilization of the bike-sharing system.

---

## 2️⃣ Weekday vs. Weekend Demand

A two-sample t-test compared average rental demand between weekdays and weekends or holidays.

### Result

- Weekday average: approximately **4,585 rentals**
- Weekend/holiday average: approximately **4,330 rentals**
- The difference was not statistically significant.

This suggests that both commuting and recreational activity contribute meaningfully to total rental demand.

---

## 3️⃣ Seasonal Demand Analysis

A one-way ANOVA tested whether average rental demand differed across spring, summer, fall, and winter.

### Result

- Rental demand differed significantly across seasons.
- Fall had the highest demand.
- Spring had the lowest demand.
- Season alone explained approximately **34.7% of the variation** in total rentals.

---

## 4️⃣ Multivariable General Linear Model

A General Linear Model was developed to examine how multiple factors jointly influence total daily rentals.

### Predictors

- Season
- Weather condition
- Temperature
- Humidity
- Windspeed

### Model Performance

The model explained approximately **55.6% of the variation** in daily bike-rental demand.

### Model Findings

- Higher temperature was associated with increased rental demand.
- Higher humidity was associated with reduced demand.
- Higher windspeed was associated with reduced demand.
- Light rain or snow substantially reduced rental activity.
- Season remained important after controlling for daily weather conditions.

![Observed versus predicted bike rentals](assets/observed_vs_predicted.png)

---

## ✅ Model Diagnostics

Model performance and assumptions were evaluated using:

- Histograms
- Q-Q plots
- Residual analysis
- Residuals-versus-predicted plots
- Observed-versus-predicted comparisons
- Confidence intervals
- Statistical significance tests
- Model \(R^2\)

![Residual diagnostic plot](assets/residual_diagnostics.png)

The residuals were generally centered around zero, although the spread increased at higher predicted rental values. The diagnostics indicate that the model provides meaningful business insight while leaving some variation unexplained.

---

## 💡 Key Findings

| Finding | Business Meaning |
|---|---|
| Average demand was approximately 4,504 rentals per day | The system experienced strong daily utilization |
| Registered users represented approximately 81% of rentals | Regular customers are the core customer segment |
| Fall had the highest demand | Additional capacity may be required during fall |
| Spring had the lowest demand | Spring may be suitable for maintenance activities |
| Clear and warmer days increased demand | Weather forecasts can support capacity decisions |
| Rain, snow, humidity, and wind reduced demand | Poor weather can be used to anticipate lower usage |
| Weekday and weekend demand were not significantly different | Both commuter and recreational demand are important |
| The GLM explained approximately 55.6% of demand variation | The selected factors provide meaningful predictive information |

---

## 🏢 Business Recommendations

Based on the analysis, a bike-sharing company could:

- Increase bicycle availability during warmer and clear-weather periods.
- Prepare additional capacity during summer and fall.
- Use daily weather forecasts to guide bike redistribution.
- Schedule maintenance during historically lower-demand periods.
- Protect service reliability for registered customers.
- Target casual riders with promotions during favorable weather.
- Adjust staffing plans based on seasonal and environmental demand patterns.

---


## Relevant Predictive Analytics Competencies

This project demonstrates practical experience with several business analytics competencies:

| Competency | Evidence in This Project |
|---|---|
| Business problem definition | Framed bike-rental demand as an operational planning problem |
| Analytics lifecycle | Connected the business problem, data, analysis, interpretation, and decision |
| Data preparation | Created variables, validated data, and checked missing values |
| Data visualization | Used histograms, bar charts, boxplots, and diagnostic plots |
| Regression analysis | Developed and interpreted a multivariable General Linear Model |
| Real-data analysis | Analyzed 731 daily bike-sharing observations |
| Statistical software | Conducted the analysis using SAS |
| Model interpretation | Evaluated significance, predictor direction, residuals, and model performance |
| Business impact | Converted findings into capacity, staffing, and redistribution recommendations |

---

## 🔮 Future Improvements

Future extensions could include:

- Logistic regression for high-demand-day classification
- Classification and regression trees
- Bagging and boosting methods
- Clustering and demand segmentation
- Training and validation comparisons
- An interactive Tableau dashboard

---

## 🛠️ Skills Demonstrated

- SAS programming
- Data preparation and validation
- Exploratory data analysis
- Statistical visualization
- Hypothesis testing
- One-way ANOVA
- Multivariable regression
- Model diagnostics
- Statistical interpretation
- Business decision support

---

## 📁 Repository Structure

```text
STATS-PROJECT2/
│
├── README.md
│
├── assets/
│   ├── seasonal_demand.png
│   ├── weather_demand.png
│   ├── customer_mix.png
│   ├── observed_vs_predicted.png
│   └── residual_diagnostics.png
│
├── code/
│   └── ST513_Project2.sas
│
├── data/
│   └── day.csv
│
└── report/
    └── Bike_Rental_Demand_Analysis.pdf
```

---

## 👥 Project Attribution

This project was completed for **ST 513 – Statistical Methods** during Spring 2026.

### Team Members

- Poonam Kunwar
- Madeleine Hetzel

### My Contributions

- Data preparation and validation in SAS
- Exploratory data analysis and visualization
- Statistical testing and model development
- Model-diagnostic analysis
- Interpretation of analytical results
- Development of business recommendations
- Contribution to the final project report

---

## ⚠️ Academic and Data Notice

This repository is provided for educational and portfolio purposes.

The report, code, and dataset should only be made public when permitted by the course instructor, project teammate, and original data source.