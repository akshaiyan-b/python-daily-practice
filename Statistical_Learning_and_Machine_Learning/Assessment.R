# Load Libraries 
library(caret)
library(randomForest)
library(kernlab) 

# Load and Clean Data 
load("data_assignment.RData")

if(any(is.na(data))){
  data <- na.omit(data)
}

# Preprocessing (Standardisation) 
# We scale the data to keep the system stable
preProcValues <- preProcess(data[, -1], method = c("center", "scale"))
train_data <- predict(preProcValues, data)
train_test <- predict(preProcValues, test)

# Setting the Framework 
set.seed(25203646) 

fitControl <- trainControl(method = "cv",
                           number = 10,
                           classProbs = TRUE,
                           summaryFunction = twoClassSummary)

# Model 1: SVM (The Boundary Philosophy) 
# We tune 'sigma' and 'C' automatically using tuneLength
model1_svm <- train(y ~ ., data = train_data,
                    method = "svmRadial",
                    trControl = fitControl,
                    tuneLength = 5,
                    metric = "ROC")

# Model 2: Random Forest (The Ensemble Logic) 
rfGrid <- expand.grid(mtry = c(2, 5, 10, 15))

model2_rf <- train(y ~ ., data = train_data,
                   method = "rf",
                   trControl = fitControl,
                   tuneGrid = rfGrid,
                   metric = "ROC")

# Compare Performance 
results <- resamples(list(SVM = model1_svm, RandomForest = model2_rf))
summary(results)

# 8. Final Predictions 
y_hat <- predict(model2_rf, newdata = train_test)
p_hat <- predict(model2_rf, newdata = train_test, type = "prob")[, "pos"]

save(y_hat, p_hat, file = "25203646.RData")

