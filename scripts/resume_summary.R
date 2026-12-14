suppressPackageStartupMessages({
    library(readr)
    library(dplyr)
})

#1 Read raw CSV files
education  <- read_csv("data/raw/education.csv", show_col_types = FALSE)
experience <- read_csv("data/raw/experience.csv", show_col_types = FALSE)
projects   <- read_csv("data/raw/projects.csv", show_col_types = FALSE)
skills     <- read_csv("data/raw/skills.csv", show_col_types = FALSE)

#2 Check for missing values in each dataset
datasets <- list(
  education  = education,
  experience = experience,
  projects   = projects,
  skills     = skills
)

cat("=== Missing Value Audit ===\n")
for (name in names(datasets)) {
  na_counts <- colSums(is.na(datasets[[name]]))
  total_na  <- sum(na_counts)
  cat(sprintf("- %s: %d missing value(s)\n", name, total_na))
  if (total_na > 0) {
    print(na_counts[na_counts > 0])
  }
}

#3 Sort skills by category & project, plus Experience
cat("\n=== Skills Summary (Category & Proficiency) ===\n")
skills_summary <- skills %>%
  count(category, proficiency_level, name = "skill_count", sort = TRUE)
print(skills_summary)

cat("\n=== Skills per Project ===\n")
skills_by_project <- skills %>%
  left_join(projects, by = "project_id") %>%
  count(project_id, project_name, name = "linked_skills", sort = TRUE)
print(skills_by_project)

cat("\n=== Experience by Category ===\n")
experience_summary <- experience %>%
  count(category, name = "role_count", sort = TRUE)
print(experience_summary)