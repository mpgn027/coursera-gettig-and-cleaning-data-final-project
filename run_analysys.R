# Coursera: getting and Cleaning Data
# Final Assignment
# Massimiliano Pugno

#=====================
# House keeping
#=====================
library(dplyr)

#=====================
# Download and unzip data
#=====================


zip_url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_file <- "UCI_HAR_Dataset.zip"
data_dir <- "UCI HAR Dataset"

if (!dir.exists(data_dir)) {
  if (!file.exists(zip_file)) {
    download.file(zip_url, destfile = zip_file, mode = "wb")
  }
  unzip(zip_file)
}

#=====================
# Load reference lookup tables
#=====================
# feature table
features <- read.table(
  file.path(data_dir, "features.txt"),
  col.names = c("index", "raw_name"),
  stringsAsFactors = FALSE
)

#Activity table
activity_labels <- read.table(
  file.path(data_dir, "activity_labels.txt"),
  col.names = c("activity_id", "activity_raw"),
  stringsAsFactors = FALSE
)


#=====================
# Load train data
#=====================

# Name of the train data  directory
split_dir <- file.path(data_dir, "train")

# load Subjects train table
subjects <- read.table(file.path(split_dir, "subject_train.txt"), 
                       col.names = "subject_id"
)

# load activitiy train table
activities <- read.table(file.path(split_dir, "y_train.txt"),
                         col.names = "activity_id"
)

# load measurements train table. We use make.names to prevent problems in reading col names
measurements <- read.table(file.path(split_dir, "X_train.txt"),
                           col.names = make.names(features$raw_name, unique = TRUE)
)

# restoring the original columns names to use regex expressions
colnames(measurements) <- features$raw_name

# Binding the subjects, activity and training datasets to create a single train dataset
train_data <- bind_cols(subjects, activities, measurements)

#=====================
# Load test data
#=====================

# Name of the train data  directory
split_dir <- file.path(data_dir, "test")

# load Subjects train table
subjects <- read.table(file.path(split_dir, "subject_test.txt"), 
                       col.names = "subject_id"
)

# load activitiy train table
activities <- read.table(file.path(split_dir, "y_test.txt"),
                         col.names = "activity_id"
)

# load measurements train table. We use make.names to prevent problems in reading col names
measurements <- read.table(file.path(split_dir, "X_test.txt"),
                           col.names = make.names(features$raw_name, unique = TRUE)
)

# restoring the original columns names to use regex expressions
colnames(measurements) <- features$raw_name

# Binding the subjects, activity and training datasets to create a single train dataset
test_data <- bind_cols(subjects, activities, measurements)


#=====================
# merge train data and test data
#=====================
merged_data <- bind_rows(train_data, test_data)

#=====================
# Extraction of measurements containing -mean() e -sdt()
#=====================
# Regular Expression 
strRegExp <- "-(mean|std)\\(\\)"

# Find indices to extract
ind_to_extract <- grep("-(mean|std)\\(\\)", features$raw_name)
selected_raw_names <- features$raw_name[ind_to_extract]

# Extraction of the data
extracted_data <- merged_data %>%
  select(subject_id, activity_id, all_of(selected_raw_names))

#=====================
# Creation of clean names:
# names are converted to lower case
# underscores are replaced by blanks
#=====================
clean_activity_names <- activity_labels %>%
  mutate(
    activity = activity_raw %>%
      tolower() %>%
      gsub("_", " ", .)
  ) %>%
  select(activity_id, activity)

#=====================
# Modify dataframe extracted_data so to replace activity_id 
# with  clean_activity_names$activity.
# use the left join to be sure that all ot the rows in extracted_data will be 
# considered.
# We use a select to reorder the columnes
#=====================

extracted_data <- extracted_data %>%
  left_join(clean_activity_names, by = "activity_id") %>%
  select(subject_id, activity, all_of(selected_raw_names))

#=====================
# Assign descriptive col names to columns
#=====================

# Create descriptive col names
descriptive_col_names <- selected_raw_names %>%
  gsub("^t", "time_", .) %>%
  gsub("^f", "frequency_", .) %>%
  gsub("BodyBody", "Body", .) %>%
  gsub("-mean\\(\\)", "_Mean", .) %>%
  gsub("-std\\(\\)", "_StandardDeviation", .) %>%
  gsub("-X$", "_X", .) %>%
  gsub("-Y$", "_Y", .) %>%
  gsub("-Z$", "_Z", .) %>%
  gsub("__+", "_", .)


# Assign new col names
colnames(extracted_data)[-(1:2)] <- descriptive_col_names

#=====================
# Creates a second, tidy data set with the average of each variable for each activity and each subject.
#=====================
tidy_ds <- extracted_data %>%
  group_by(subject_id, activity) %>%
  summarise(across(everything(), mean), .groups = "drop") %>%
  arrange(subject_id, activity)

# Write tydy dadaset head on disk
write.table(tidy_ds, file = "tidy_ds.txt", row.names = FALSE)


