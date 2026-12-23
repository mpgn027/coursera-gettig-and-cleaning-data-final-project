# Code Book — UCI HAR Tidy Averages Dataset

This files contains the Codebook for the final project of the course "Getting and Cleaning data".

The aim of this project is to create an R script that operates on a source dataset so to create a second tidy dataset for further processing.

The R script, called run_analysis.R, does the following.

1. Merges the training and the test sets to create one data set.
2. Extracts only the measurements on the mean and standard deviation for each measurement.
3. Uses descriptive activity names to name the activities in the data set
4. Appropriately labels the data set with descriptive variable names.
5. From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject.

This file describes 
the source data,
the transformations implemented in `run_analysis.R`, and every variable in the final output dataset (`tidy_ds.txt`).

---

## 1. Source Dataset

- **Dataset:** Human Activity Recognition Using Smartphones Dataset (Version 1.0)
- **Authors:** Jorge L. Reyes-Ortiz, Davide Anguita, Alessandro Ghio, and Luca Oneto (Smartlab:  Non Linear Complex Systems Laboratory)

## 2. Requested output

The R script run_analysis.R:
1. Merges the training and the test sets to create one data set.
2. Extracts only the measurements on the mean and standard deviation for each measurement.
3. Named the activities in the data set using descriptive activity names
4. Appropriately labels the data set with descriptive variable names.
5. From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject.
## 3. Transformations & Cleaning Pipeline

`run_analysis.R` processes the raw files through the following steps:

1) load file features.txt to obtain the names of the variables
2) load file activity_labels.txt to obtain the complete name of the activities
3) load train data: loads the files subject_tran.txt (for the ID codes of the participants) y_train.txt (activities performed by the participants) x_train.txt (variables measured for every participant)
4) bind the columns obtaind at step 4 so to obtain a single dataset for the train set
5) load train data: loads the files subject_test.txt (for the ID codes of the participants) y_test.txt (activities performed by the participants) x_test.txt (variables measured for every participant)
6) bind the columns obtaind at step 4 so to obtain a single dataset for the test set
7) merge train dataset and test dataset to obtain the single dataset merged_data
8) using a regular expression, extract the names of the requested variables, i.e. the variables whose name contains the strings -mean() or -std()
9) use the variabels names extracted in step (8) to extract the requested columns from merged-data into the new dataset extracted_data
10) properly format the name of the activities
11) replace the activity code in the dataset extracted_data so to assign a name to the activities
12) modify the name of the variables so to Assign descriptive names to columns avoid unnecessary abbreviations
13) Creates the second, tidy data set with the average of each variable for each activity and each subject.
14) Save the output dataset into the working directory


## 4. Naming & Abbreviation Key

All 66 measurement variables are **unitless averages** per `(subject_id, activity)` pair of normalized, bounded ($[-1, 1]$) features from the original dataset:

- `time_` — Time-domain signal (raw prefix `t`).
- `frequency_` — Frequency-domain signal obtained via FFT (raw prefix `f`).
- `Body` — Body motion component (includes correction of raw `BodyBody` typos).
- `Gravity` — Gravitational acceleration component.
- `Acc` — Linear acceleration from the accelerometer.
- `Gyro` — Angular velocity from the gyroscope.
- `Jerk` — Jerk signal (time derivative of linear acceleration or angular velocity).
- `Mag` — Euclidean magnitude of a 3-axial signal.
- `_Mean` — Mean value (`-mean()`).
- `_StandardDeviation` — Standard deviation (`-std()`).
- `_X`, `_Y`, `_Z` — 3-axial signal directions.

---

## 5. Measurement Variables (66 Columns)

### Time-Domain Accelerometer (`time_`)
- `time_BodyAcc_Mean_X`, `time_BodyAcc_Mean_Y`, `time_BodyAcc_Mean_Z`
- `time_BodyAcc_StandardDeviation_X`, `time_BodyAcc_StandardDeviation_Y`, `time_BodyAcc_StandardDeviation_Z`
- `time_GravityAcc_Mean_X`, `time_GravityAcc_Mean_Y`, `time_GravityAcc_Mean_Z`
- `time_GravityAcc_StandardDeviation_X`, `time_GravityAcc_StandardDeviation_Y`, `time_GravityAcc_StandardDeviation_Z`
- `time_BodyAccJerk_Mean_X`, `time_BodyAccJerk_Mean_Y`, `time_BodyAccJerk_Mean_Z`
- `time_BodyAccJerk_StandardDeviation_X`, `time_BodyAccJerk_StandardDeviation_Y`, `time_BodyAccJerk_StandardDeviation_Z`
- `time_BodyAccMag_Mean`, `time_BodyAccMag_StandardDeviation`
- `time_GravityAccMag_Mean`, `time_GravityAccMag_StandardDeviation`
- `time_BodyAccJerkMag_Mean`, `time_BodyAccJerkMag_StandardDeviation`

### Time-Domain Gyroscope (`time_`)
- `time_BodyGyro_Mean_X`, `time_BodyGyro_Mean_Y`, `time_BodyGyro_Mean_Z`
- `time_BodyGyro_StandardDeviation_X`, `time_BodyGyro_StandardDeviation_Y`, `time_BodyGyro_StandardDeviation_Z`
- `time_BodyGyroJerk_Mean_X`, `time_BodyGyroJerk_Mean_Y`, `time_BodyGyroJerk_Mean_Z`
- `time_BodyGyroJerk_StandardDeviation_X`, `time_BodyGyroJerk_StandardDeviation_Y`, `time_BodyGyroJerk_StandardDeviation_Z`
- `time_BodyGyroMag_Mean`, `time_BodyGyroMag_StandardDeviation`
- `time_BodyGyroJerkMag_Mean`, `time_BodyGyroJerkMag_StandardDeviation`

### Frequency-Domain Signals (`frequency_`)
- `frequency_BodyAcc_Mean_X`, `frequency_BodyAcc_Mean_Y`, `frequency_BodyAcc_Mean_Z`
- `frequency_BodyAcc_StandardDeviation_X`, `frequency_BodyAcc_StandardDeviation_Y`, `frequency_BodyAcc_StandardDeviation_Z`
- `frequency_BodyAccJerk_Mean_X`, `frequency_BodyAccJerk_Mean_Y`, `frequency_BodyAccJerk_Mean_Z`
- `frequency_BodyAccJerk_StandardDeviation_X`, `frequency_BodyAccJerk_StandardDeviation_Y`, `frequency_BodyAccJerk_StandardDeviation_Z`
- `frequency_BodyGyro_Mean_X`, `frequency_BodyGyro_Mean_Y`, `frequency_BodyGyro_Mean_Z`
- `frequency_BodyGyro_StandardDeviation_X`, `frequency_BodyGyro_StandardDeviation_Y`, `frequency_BodyGyro_StandardDeviation_Z`
- `frequency_BodyAccMag_Mean`, `frequency_BodyAccMag_StandardDeviation`
- `frequency_BodyAccJerkMag_Mean`, `frequency_BodyAccJerkMag_StandardDeviation`
- `frequency_BodyGyroMag_Mean`, `frequency_BodyGyroMag_StandardDeviation`
- `frequency_BodyGyroJerkMag_Mean`, `frequency_BodyGyroJerkMag_StandardDeviation`