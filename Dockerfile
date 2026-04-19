FROM rstudio/plumber
RUN R -e "install.packages(c('ggplot2', 'jsonlite'), repos='https://cran.r-project.org')"
COPY plumber.R /app/plumber.R
COPY entrypoint.R /app/entrypoint.R
EXPOSE 8000
CMD ["Rscript", "/app/entrypoint.R"]
