library(plumber)
library(ggplot2)
library(jsonlite)

#* @apiTitle Staff Visualization API

#* Plot salary by department
#* @post /plot_salary
#* @param Intial_Department:[string] Department names
#* @param Initial_Salary:[number] Salary values
#* @serializer png
function(Intial_Department, Initial_Salary) {
  tryCatch({
    df <- data.frame(
      Intial_Department = Intial_Department,
      Initial_Salary = as.numeric(Initial_Salary)
    )
    message("Columns: ", paste(names(df), collapse=", "))
    message("Rows: ", nrow(df))
    
    ggplot(df, aes(x = Intial_Department, y = Initial_Salary, fill = Intial_Department)) +
      geom_bar(stat = "identity") +
      theme_minimal() +
      labs(title = "Salary by Department", x = "Department", y = "Salary") +
      theme(legend.position = "none")
  }, error = function(e) {
    stop(paste("Error:", conditionMessage(e)))
  })
}
