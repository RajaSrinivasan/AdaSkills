# Use a base image with Ubuntu and pre-installed R
FROM eddelbuettel/r2u:latest

RUN R -e 'install.packages(c("knitr","rmarkdown","shiny"), repos="http://cran.r-project.org")'

# Install necessary packages
RUN apt-get update && apt-get install -y \
  curl \
  gdebi-core

# Download and install Quarto
RUN curl -OL https://github.com/quarto-dev/quarto-cli/releases/download/v1.6.41/quarto-1.6.41-linux-amd64.deb && \
    dpkg -i quarto-1.6.41-linux-amd64.deb && \
    apt-get install -f -y && \
    rm quarto-1.6.41-linux-amd64.deb


# Set the working directory
WORKDIR /app

# Copy the Quarto project files
COPY . /app

# Render the Quarto document 
# RUN quarto render intro.qmd

# Serve the content
# CMD ["quarto", "serve" ,"--port" , "8080" , "--host" , "0.0.0.0" , "intro.qmd"]
