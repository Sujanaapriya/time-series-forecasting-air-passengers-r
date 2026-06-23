library(forecast)
library(tseries)
library(Kendall)



data("AirPassengers")
ap <- AirPassengers

head(ap)

ap <- ts(                            #ts conversion
  as.numeric(AirPassengers),
  start = c(1949, 1),
  frequency = 12
)

head(ap)

plot(ap,                              #plot ts
     main="AirPassengers Time Series",
     xlab="Year",
     ylab="Passengers")

head(ap, 10)                         #head and summary
tail(ap, 10)
summary(ap)

ma12<-rollmean(                     #moving avg
  ap,
  k=12,
  fill =NA,
  align = "center"
)
ma12

add_dec <- decompose(ap,type = "additive")  #decomposition
plot(add_dec)

mul_dec <- decompose(ap,type = "multiplicative")
plot(mul_dec)


mk_test <- MannKendall(ap)    #mankendall test
mk_test

mk_test$sl


if(mk_test$sl < 0.05){       #hypothesis test
  print("Reject H0")
  print("Significant trend exists")
} else {
  print("Fail to Reject H0")
  print("No significant trend")
}

#t12
month_group <- factor(cycle(ap))
head(month_group)

season_df <- data.frame(
  Passengers = as.numeric(ap),
  Month = month_group
)
head(season_df)

# Non-parametric test for seasonal variation across months
kw_test <- kruskal.test(        #Kruskal Wallis test
  Passengers ~ Month,
  data = season_df
)
kw_test

#p value
kw_test$p.value

if(kw_test$p.value < 0.05){
  print("Reject H0")
  print("Seasonality exists")
} else {
  print("Fail to Reject H0")
  print("No seasonality")
}

#month avg
aggregate(
  Passengers ~ Month,
  data = season_df,
  mean
)

#boxplot 
boxplot(
  Passengers ~ Month,
  data = season_df,
  main = "Passenger Counts by Month",
  xlab = "Month",
  ylab = "Passengers"
)


train <- window(ap, end = c(1959, 12))
test <- window(ap, start = c(1960, 1))

train
test

length(train)
length(test)

ses_model <- ses(train, h = 12)         #SES method
ses_model

#plot
plot(ses_model,
     main = "Simple Exponential Smoothing Forecast")


ses_model$mean

accuracy(ses_model, test)

ses_acc <- accuracy(ses_model, test)
ses_acc

holt_model <- holt(train, h = 12)      #Holt Linear method
holt_model
plot(holt_model,
     main = "Holt Linear Trend Forecast")


holt_model$mean
holt_acc <- accuracy(holt_model, test)
holt_acc


hw_model <- hw(           #Holt Winter method
  train,
  seasonal = "multiplicative",
  h = 12
)

hw_model
plot(hw_model,
     main = "Holt-Winters Forecast")

hw_model$mean

hw_acc <- accuracy(hw_model, test)
hw_acc

comparison <- data.frame(
  Model = c(
    "SES",
    "Holt",
    "Holt-Winters"
  ),
  
  RMSE = c(
    ses_acc[2,"RMSE"],
    holt_acc[2,"RMSE"],
    hw_acc[2,"RMSE"]
  ),
  
  MAE = c(
    ses_acc[2,"MAE"],
    holt_acc[2,"MAE"],
    hw_acc[2,"MAE"]
  ),
  
  MAPE = c(
    ses_acc[2,"MAPE"],
    holt_acc[2,"MAPE"],
    hw_acc[2,"MAPE"]
  )
)

comparison

comparison[order(comparison$RMSE), ]

#allplot
plot(ap,
     xlim = c(1949, 1962),
     main = "Forecast Comparison")

lines(ses_model$mean, lwd = 2, col = "red")
lines(holt_model$mean, lwd = 2, col = "blue")
lines(hw_model$mean, lwd = 2, col = "darkgreen")

legend(
  "topleft",
  legend = c(
    "SES",
    "Holt",
    "Holt-Winters"
  ),
  col = c(
    "red",
    "blue",
    "darkgreen"
  ),
  lwd = 2
)

#Arima model
fit <- auto.arima(AirPassengers)    #Arima
summary(fit)

# Best model selection based on RMSE
best_model <- comparison[order(comparison$RMSE), ][1,]
best_model