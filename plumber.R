library(plumber)
library(ggplot2)
library(jsonlite)

#* @apiTitle Staff Visualization API

#* Plot salary by department
#* @post /plot_salary
#* @serializer png
function(req) {
  data <- fromJSON(req$postBody)
  df <- as.data.frame(data)
  ggplot(df, aes(x = Intial_Department, y = Initial_Salary, fill = Intial_Department)) +
    geom_bar(stat = "identity") +
    theme_minimal() +
    labs(title = "Salary by Department", x = "Department", y = "Salary") +
    theme(legend.position = "none")
}
