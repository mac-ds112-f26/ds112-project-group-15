# Cats vs. Dogs: Adoption at the Long Beach Animal Shelter

**Team:** Daniel Deng, Minna, Ruige A (COMP/STAT 112, Fall 2026, Group 15)

**Data story:** <https://mac-ds112-f26.github.io/ds112-project-group-15/>

## What is this repository about?

This repository contains the code, data, and report for our COMP/STAT 112 final project. We ask:

1. Are cats or dogs more likely to be adopted at the Long Beach animal shelter?
2. How do intake type, age, and season affect adoption?
3. Why did adoption peak in 2022, and did it happen only in Long Beach?

We use two raw datasets:

- **Long Beach Animal Care Services** intake and outcome records (2017–2024), from the City of Long Beach via [TidyTuesday](https://github.com/rfordatascience/tidytuesday/tree/main/data/2025/2025-03-04).
- **Austin Animal Center** outcome records for cats and dogs, from the [City of Austin Open Data Portal API](https://data.austintexas.gov/d/9t4d-g238).

### Repository structure

| Folder / file | Contents |
|---|---|
| `index.qmd` | The data story report (landing page of the website) |
| `data/get_data.R` | Script that downloads both raw datasets |
| `data/raw/` | Raw CSV files (`longbeach.csv`, `austin_outcomes.csv`) |
| `eda/` | Each member's exploratory data analysis |
| `appx/` | Proposal and case study |
| `wa/` | Work area for trying out code |
| `assets/` | Images used by the website and this README |
| `_quarto.yml` | Quarto website settings |
| `renv.lock` | Package versions used in the project |

## Software requirements

- [R](https://cran.r-project.org/) version 4.5.1 or later
- [RStudio](https://posit.co/download/rstudio-desktop/) 2025.05 or later
- [Quarto](https://quarto.org/docs/get-started/) 1.6 or later (bundled with recent RStudio)
- R package [`renv`](https://rstudio.github.io/renv/) 1.1.5; all other packages (e.g., `tidyverse`, `knitr`) are listed in `renv.lock`
- [GitHub Desktop](https://desktop.github.com/) or Git, to clone the repository

## How to run the code

1. **Clone the repository**

   ```bash
   git clone https://github.com/mac-ds112-f26/ds112-project-group-15.git
   ```

2. **Open the project** by double-clicking `project.Rproj`, so RStudio uses the project folder as the working directory.

3. **Install the packages.** In RStudio, go to the *Packages* pane → *Restore*, or run:

   ```r
   renv::restore()
   ```

4. **Get the data (optional).** The raw CSV files are already in `data/raw/`. To download fresh copies, run:

   ```r
   source("data/get_data.R")
   ```

5. **Render the report.** Open `index.qmd` and click *Render*, or render the whole website from the terminal:

   ```bash
   quarto render
   ```

   The rendered site is written to the `docs/` folder. Pushing to GitHub re-publishes the website automatically through GitHub Actions; to publish manually, run `quarto publish gh-pages --no-browser`.

## Expected output

Rendering produces a website with the data story on the landing page and the EDA, proposal, and case study as extra pages. Code is hidden; the report shows only charts and text. Two example charts from the report:

**How cats and dogs left the shelter.** Adoption rates are similar, but dogs are far more often returned to their owners.

![How cats and dogs left the shelter](assets/readme-outcomes.png)

**Long Beach vs. Austin.** Adoption in Long Beach jumped to a peak in 2022, while Austin rose slowly with no 2022 peak.

![Adoption rates in Long Beach and Austin](assets/readme-peak.png)
