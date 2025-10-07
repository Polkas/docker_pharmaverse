# Pharmaverse Docker Image

A Docker image based on [rocker/tidyverse](https://rocker-project.org/) with additional R packages from the [Pharmaverse](https://pharmaverse.org/) ecosystem.

## What's Included

This image includes:
- **Base**: rocker/tidyverse (R, RStudio Server, tidyverse packages)
- **Pharmaverse Packages**: 41+ packages for pharmaceutical data analysis and reporting

### Pharmaverse Packages

- admiral, admiralmetabolic, admiralneuro, admiralonco, admiralophtha, admiralpeds, admiralvaccine
- cards, cardx
- chevron, clinify, connector, covtracer
- datacutr, datasetjson, diffdf
- ggsurvfit, gridify, gtsummary
- logrx, metacore, metatools
- pharmaRTF, pharmaverseadam, pharmaverseraw, pharmaversesdtm, pkglite
- rhino, riskmetric, rlistings, rtables
- sdtmchecks, teal, tern, tfrmt, tfrmtbuilder
- tidyCDISC, tidytlg, Tplyr
- whirl, xportr

## Quick Start

### Pull from GitHub Container Registry

```bash
docker pull ghcr.io/<your-username>/docker_pharmaverse:latest
```

### Run RStudio Server

```bash
docker run -d \
  -p 8787:8787 \
  -e PASSWORD=yourpassword \
  -v $(pwd):/home/rstudio/workspace \
  ghcr.io/<your-username>/docker_pharmaverse:latest
```

Then access RStudio Server at `http://localhost:8787`
- Username: `rstudio`
- Password: `yourpassword` (or whatever you set)

### Run R in Terminal

```bash
docker run -it --rm ghcr.io/<your-username>/docker_pharmaverse:latest R
```

## Building Locally

```bash
docker build -t pharmaverse:latest .
```

## Docker Compose

Use the included `docker-compose.yml` for easier setup:

```bash
docker-compose up -d
```

## GitHub Actions

This repository includes GitHub Actions workflows for:
- Building and testing the Docker image
- Publishing to GitHub Container Registry (ghcr.io)

## Configuration

### Environment Variables

- `PASSWORD`: Set the RStudio Server password (required)
- `USERID`: Match your user ID for volume permissions (optional)
- `GROUPID`: Match your group ID for volume permissions (optional)

### Volume Mounts

Mount your local directory to persist work:

```bash
docker run -d \
  -p 8787:8787 \
  -e PASSWORD=yourpassword \
  -v /path/to/your/project:/home/rstudio/project \
  ghcr.io/<your-username>/docker_pharmaverse:latest
```

## Use Cases

This image is ideal for:
- Pharmaceutical data analysis and reporting
- CDISC ADaM/SDTM dataset creation
- Clinical trial data management
- Reproducible research in pharma/biotech
- Teaching and training in pharmaceutical programming

## Updates

The image is automatically rebuilt weekly to incorporate the latest package updates.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Support

For issues related to:
- This Docker image: Open an issue in this repository
- Specific R packages: Refer to the individual package repositories
- RStudio Server: See [Rocker Project documentation](https://rocker-project.org/)

## Acknowledgments

- [Rocker Project](https://rocker-project.org/) for the base images
- [Pharmaverse](https://pharmaverse.org/) community for the excellent R packages
