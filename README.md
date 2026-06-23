# time-series-forecasting-air-passengers-r
Time Series Forecasting of Air Passenger Traffic using Mann-Kendall Trend Analysis, Seasonality Testing, and Exponential Smoothing Models in R.
# 📊 Air Passengers Time Series Forecasting (R)

## Project Overview
This project performs **time series analysis and forecasting** on the classic AirPassengers dataset using statistical models in R.

The goal is to analyze:
- Trend behavior
- Seasonality patterns
- Forecast future values
- Compare forecasting models


## Dataset
- Source: AirPassengers dataset (R built-in)
- Period: 1949–1960
- Frequency: Monthly airline passenger data


## Methods Used

###  Statistical Analysis
- Mann-Kendall Trend Test
- Kruskal-Wallis Seasonality Test

###  Forecasting Models
- Simple Exponential Smoothing (SES)
- Holt’s Linear Trend Model
- Holt-Winters Seasonal Model


##  Workflow
1. Data preprocessing
2. Trend detection
3. Seasonality detection
4. Train-test split
5. Model training
6. Forecasting
7. Performance evaluation


##  Results
- Strong upward trend detected
- Significant seasonality present
- Holt-Winters performed best based on RMSE


## 🏆 Key Insight
The dataset shows **exponential growth with strong seasonality**, making Holt-Winters the most suitable forecasting model.


## Future Work
- ARIMA/SARIMA modeling
- LSTM deep learning forecasting
- External feature integration (GDP, tourism, fuel price)
- Deployment as dashboard (Shiny App)

---

## Author
Sujana Priya P  
M.Sc Data Science  
