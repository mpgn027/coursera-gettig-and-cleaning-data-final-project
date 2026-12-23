# coursera-gettig-and-cleaning-data-final-project
Coursera "Getting And Cleaning Data" course Final Project


==================================================================
Getting and Cleaning Data
Final assessment Project
==================================================================
Massimiliano Pugno
==================================================================

`run_analysis.R` processes the raw files through the following steps:

0) Download and Unzip the files of the input dataset into the working directory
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
14) Save the output dataset into the working directory as "tidy_ds.txt"

