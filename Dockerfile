FROM rstudio/plumber
RUN R -e "install.packages(c('ggplot2', 'jsonlite'))"
COPY plumber.R /app/plumber.R
EXPOSE 8000
CMD ["/app/plumber.R"]
