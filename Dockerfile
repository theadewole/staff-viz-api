FROM rocker/plumber:latest
RUN R -e "install.packages(c('ggplot2', 'jsonlite'), repos='https://cran.r-project.org')"
COPY plumber.R /app/plumber.R
EXPOSE 8000
ENTRYPOINT ["R", "-e", "pr <- plumber::plumb('/app/plumber.R'); pr$run(host='0.0.0.0', port=8000)"]
