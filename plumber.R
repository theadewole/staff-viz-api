library(plumber)
library(ggplot2)
library(jsonlite)

#* @apiTitle Staff Visualization API

#* Plot salary by department
#* @post /plot_salary
#* @serializer png
function(req) {
  tryCatch({
    body <- fromJSON(req$postBody)
    df <- as.data.frame(body)
    
    # Print column names to logs for debugging
    message("Received columns: ", paste(names(df), collapse=", "))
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
