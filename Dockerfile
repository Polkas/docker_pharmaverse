# Pharmaverse Docker Image
# Based on rocker/tidyverse with additional pharmaverse packages

FROM rocker/tidyverse:latest

LABEL maintainer="your-email@example.com"
LABEL description="R environment with tidyverse and pharmaverse packages"

# Set working directory
WORKDIR /home/rstudio

# Install pharmaverse packages using install2.r
# This script is included in the rocker image and handles system dependencies
RUN install2.r --error --skipinstalled -n -1 \
    admiral \
    admiralmetabolic \
    admiralneuro \
    admiralonco \
    admiralophtha \
    admiralpeds \
    admiralvaccine \
    cards \
    cardx \
    chevron \
    clinify \
    connector \
    covtracer \
    datacutr \
    datasetjson \
    diffdf \
    ggsurvfit \
    gridify \
    gtsummary \
    logrx \
    metacore \
    metatools \
    pharmaRTF \
    pharmaverseadam \
    pharmaverseraw \
    pharmaversesdtm \
    pkglite \
    rhino \
    riskmetric \
    rlistings \
    rtables \
    sdtmchecks \
    teal \
    tern \
    tfrmt \
    tfrmtbuilder \
    tidyCDISC \
    tidytlg \
    Tplyr \
    whirl \
    xportr

# Clean up
RUN rm -rf /var/lib/apt/lists/* /tmp/downloaded_packages

# Verify installation
RUN R -e "installed_packages <- installed.packages()[,1]; \
    pharmaverse_packages <- c('admiral', 'admiralmetabolic', 'admiralneuro', 'admiralonco', \
    'admiralophtha', 'admiralpeds', 'admiralvaccine', 'cards', 'cardx', 'chevron', \
    'clinify', 'connector', 'covtracer', 'datacutr', 'datasetjson', 'diffdf', \
    'ggsurvfit', 'gridify', 'gtsummary', 'logrx', 'metacore', 'metatools', \
    'pharmaRTF', 'pharmaverseadam', 'pharmaverseraw', 'pharmaversesdtm', 'pkglite', \
    'rhino', 'riskmetric', 'rlistings', 'rtables', 'sdtmchecks', 'teal', 'tern', \
    'tfrmt', 'tfrmtbuilder', 'tidyCDISC', 'tidytlg', 'Tplyr', 'whirl', 'xportr'); \
    missing <- setdiff(pharmaverse_packages, installed_packages); \
    if(length(missing) > 0) { \
        cat('Missing packages:', paste(missing, collapse=', '), '\n'); \
        quit(status=1); \
    } else { \
        cat('All pharmaverse packages installed successfully!\n'); \
    }"

# Set default command
CMD ["/init"]
