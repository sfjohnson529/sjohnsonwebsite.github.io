df = read.csv('Data/BostonHousing.csv')

df$ISHIGHVAL = NULL
df$CHAS = as.factor(df$CHAS)
df$RAD = as.factor(df$RAD)


set.seed(1234)
N= nrow(df)
trainingSize = round(N*0.6)
caseNumbers = sample(N,trainingSize)
trainData = df[caseNumbers,]
testData = df[-caseNumbers,]

library(caret)
library(caretEnsemble)

#question 1
model = train(
  MEDV ~ .,
  data = trainData,
  method = "rpart",
  trControl = trainControl(method = "cv", number = 4),
  tuneGrid = data.frame(cp = 0.01)
)

print(model)

predictedValues = predict(model, newdata = testData)

actualValues = testData$MEDV

MAPE = mean(abs((actualValues - predictedValues) / actualValues))

round(MAPE, 2)


#question 2
model_rf = train(
  MEDV ~ .,
  data = trainData,
  method = "rf",
  trControl = trainControl(method = "cv", number = 4),
  ntree = 500
)

predictedValues_rf = predict(model_rf, newdata = testData)
MAPE_rf = mean(abs(
  (actualValues - predictedValues_rf) / actualValues
))

round(MAPE_rf, 2)

#question 3
model_rf1000 = train(
  MEDV ~ .,
  data = trainData,
  method = "rf",
  trControl = trainControl(method = "cv", number = 4),
  ntree = 1000
)

predictedValues_rf1000 = predict(model_rf1000, newdata = testData)

MAPE_rf1000 = mean(abs(
  (actualValues - predictedValues_rf1000) / actualValues
))

round(MAPE_rf1000, 2)


model_rf1500 = train(
  MEDV ~ .,
  data = trainData,
  method = "rf",
  trControl = trainControl(method = "cv", number = 4),
  ntree = 1500
)

predictedValues_rf1500 = predict(model_rf1500, newdata = testData)

MAPE_rf1500 = mean(abs(
  (actualValues - predictedValues_rf1500) / actualValues
))

round(MAPE_rf1500, 2)


model_gbm = train(
  MEDV ~ .,
  data = trainData, 
  method = "gbm",
  trControl = trainControl(method = "cv", number = 4)
)

predictedValues_gbm = predict(model_gbm, newdata = testData)
MAPE_gbm = mean(abs(
  (actualValues - predictedValues_gbm) / actualValues
))

round(MAPE_gbm, 2)


print(model_gbm)



#question 6
control = trainControl(
  method = "cv",
  number = 4,
  savePredictions = "final"
)

my_list = caretList(
  MEDV ~ .,
  data = trainData,
  trControl = control,
  methodList = c("rf", "gbm")
)
model_st = caretStack(
  my_list,
  method = "glm"
)

predictedValues_st = predict(model_st, newdata = testData)

predictedValues_st = predictedValues_st[[1]]

actualValues = testData$MEDV

MAPE_st = mean(abs(
  (actualValues - predictedValues_st) / actualValues
))

round(MAPE_st, 2)