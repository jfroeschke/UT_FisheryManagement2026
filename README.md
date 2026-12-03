

# Gag Grouper: Fisheries Management

An interactive Shiny application for teaching economic considerations in fisheries management, using Gulf of Mexico Gag Grouper as a case study.

The application is designed to support a 70-minute university environmental studies lecture. Students work in pairs to evaluate how fisheries management decisions affect biological, economic, and social outcomes over different time horizons.

## Learning Objectives

By working through the case study, students will:

- Examine the tradeoffs involved in fisheries management decisions.
- Consider how biological, economic, and social outcomes are interconnected.
- Evaluate how management actions can distribute costs and benefits differently among stakeholders.
- Consider how the effects of a management action may change over time.
- Recognize that biological recovery does not necessarily guarantee economic or social recovery.

## Case Study

The application focuses on three management issues involving Gulf of Mexico Gag Grouper.

### 1. Rebuilding Plan and Harvest Restrictions

Gag Grouper has been the subject of rebuilding measures following stock assessment findings of overfishing and an overfished status.

Students consider the potential effects of rebuilding measures and harvest restrictions on:

- Biological sustainability and stock recovery.
- Commercial and recreational fishing opportunities.
- Fishing businesses, communities, and recreational anglers.

### 2. Red Tide and Natural Mortality

Red tide events can cause substantial natural mortality in marine fish populations. This introduces an important distinction between fishing-related mortality and mortality from environmental factors.

Students consider how natural mortality affects:

- Stock rebuilding and biological recovery.
- The effectiveness and perceived fairness of fishing restrictions.
- Commercial and recreational fishing opportunities.
- Fishing communities and businesses.

### 3. Recreational Season Length and Bag Limits

Recreational Gag Grouper seasons can be short when harvest limits are reached quickly.

Students consider the tradeoffs associated with different approaches to recreational management, including shorter seasons and potential changes to bag limits.

Discussion topics include:

- Total recreational harvest.
- Angler access and catch per trip.
- Fishing-related businesses and charter operations.
- Distribution of fishing opportunities throughout the season.

## Classroom Exercise

The intended class structure is approximately 70 minutes:

| Activity | Time |
|---|---:|
| Introduction and background | 10 minutes |
| Interactive group exercise | 50 minutes |
| Discussion and wrap-up | 10 minutes |

Students work in pairs and evaluate a selected management issue.

Each pair assigns an impact score for three dimensions:

- Biological
- Economic
- Social

Scores range from **-5 to +5**:

| Score | Interpretation |
|---:|---|
| -5 | Very negative impact |
| -3 | Moderately negative impact |
| 0 | No meaningful impact |
| +3 | Moderately positive impact |
| +5 | Very positive impact |

Students evaluate impacts over three time horizons:

- Short term: 1 year
- Medium term: 4 years
- Long term: 10 years

Pairs should discuss and document the reasoning behind their scores. The scores are subjective assessments intended to encourage discussion, not quantitative estimates of actual impacts.

## Using the Application

### Background Tab

Provides background information on the three Gag Grouper management issues, along with links to additional resources.

### Class Exercise Tab

Students select a management issue and assign scores for biological, economic, and social impacts over the three time horizons.

The application displays the scores in an interactive impact chart.

Students can also:

- Enter a written rationale for their assessment.
- Reset the scores.
- Download their assessment as a CSV file.

### National Standards Tab

Provides a summary of the ten National Standards established under the Magnuson-Stevens Fishery Conservation and Management Act.

The standards provide a framework for considering the biological, economic, and social dimensions of fisheries management.

## Project Structure

The application uses the traditional multi-file Shiny structure.

```text
UT_Fishery_Discussion/
│
├── global.R
├── ui.R
├── server.R
├── README.md
├── renv.lock
│
├── R/
│   ├── scenarios.R
│   └── plotting.R
│
├── renv/
│
└── www/
    ├── styles.css
    └── gag_grouper.jpg
```

### File Descriptions

| File | Purpose |
|---|---|
| `global.R` | Loads packages and sources helper functions and data |
| `ui.R` | Defines the user interface and navigation tabs |
| `server.R` | Defines application behavior and reactive calculations |
| `R/scenarios.R` | Contains scenario descriptions, background information, and National Standards |
| `R/plotting.R` | Contains the impact chart function |
| `www/styles.css` | Defines custom application styling |
| `www/gag_grouper.jpg` | Gag Grouper photograph |
| `renv.lock` | Records package versions used by the project |

## Running the Application

Open the project in RStudio and set the working directory to the project folder.

Run:

```r
shiny::runApp()
```

The application uses the standard Shiny multi-file structure. Do not combine the files into a single `app.R`.

## R Package Dependencies

The application uses the following R packages:

- `shiny`
- `bslib`
- `ggplot2`
- `dplyr`
- `tidyr`

Package versions are managed using `renv`.

To restore the project environment on another computer:

```r
install.packages("renv")
renv::restore()
```

## Reproducibility

This project uses `renv` to record package dependencies and versions.

After making changes to package dependencies, update the lockfile with:

```r
renv::snapshot()
```

The `renv.lock` file should be committed to version control so that other users can recreate the project environment.

## Data and Interpretation

The application is an educational exercise. Student scores represent subjective judgments about potential impacts and are not model outputs, economic estimates, stock projections, or official management evaluations.

The exercise is intentionally open-ended. Students should consider uncertainty, stakeholder differences, and the possibility that biological, economic, and social outcomes may not move in the same direction.

## Additional Resources

- [Gulf of Mexico Fishery Management Council](https://gulfcouncil.org/)
- [Reef Fish Amendment 56](https://gulfcouncil.org/amendments/reef-fish-amendment-56/)
- [SEDAR 72 – Gulf of Mexico Gag Grouper](https://sedarweb.org/assessments/sedar-72/)
- [NOAA Fisheries – Magnuson-Stevens Act](https://www.fisheries.noaa.gov/topic/laws-policies/magnuson-stevens-act)
- [NOAA Fisheries – National Standard Guidelines](https://www.fisheries.noaa.gov/national/laws-policies/national-standard-guidelines)

