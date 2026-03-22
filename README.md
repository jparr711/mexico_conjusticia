# Mexico ConJusticia — Social Network Analysis

Survey instrument design and social network analysis for the USAID
**Programa para el Fortalecimiento de las Instituciones de Justicia Penal
Estatal (ConJusticia)**, a rule-of-law strengthening program operating
across multiple Mexican states.

Developed by James Parr, Center for Digital Acceleration - DAI 

---

## Program Context

ConJusticia aimed to reduce impunity in high-priority crimes, strengthen
accountability, and increase citizen confidence in state-level criminal
justice institutions. A core component of the program was mapping the
inter-organizational relationships among actors working in each state's
criminal justice ecosystem — NGOs, government agencies, universities, and
private sector bodies — to identify gaps, coalition opportunities, and
influential actors.

This repository contains the survey instrument and analysis pipeline used
to collect and analyze that network data across six Mexican states:
Coahuila, Hidalgo, Nayarit, San Luis Potosi, Sonora, and
Zacatecas.

---

## Survey Instrument

The instrument is a **roster-based network elicitation survey** designed
in XLSForm and deployed on DAI Collect (ODK-based). Respondents were
senior representatives of key organizations in each state's criminal
justice system — approximately 30–60 per state — and were asked to
nominate organizations across four functional network dimensions, plus a
general familiarity module with dyadic follow-up questions.

### Network elicitation questions (q7–q11)

| Question | Network dimension |
|---|---|
| q7 | Organizations providing direct information to potential victims on accessing the justice system |
| q8 | Organizations providing mediation services to individuals in legal disputes |
| q9 | Organizations/individuals providing ongoing legal assistance |
| q10 | Organizations supporting access to justice for women, children, and vulnerable groups |
| q11 | Organizations the respondent knows best (familiarity network) |

For each question, respondents selected from a pre-loaded state-specific
roster of organizations (the `cy9in25` choice list in the XLSForm) and
could add write-in nominations via open-text fields.

### Dyadic follow-up module (q12a–q12e)

For up to five organizations selected in the familiarity question (q11),
the instrument dynamically asked five relationship-quality items per
organization:

- **q12a** — Interaction frequency
- **q12b** — Relationship type (formal partnership, informal collaboration, etc.)
- **q12c** — Familiarity with the organization's work
- **q12d** — Open description of the organization's work
- **q12e** — Level of alignment with the organization's objectives

This dyadic module uses XLSForm `calculate` fields with dynamic label
references (`${q_11_org_1}` etc.) to loop through selected organizations
without repeating static question blocks — a pattern suitable for
ego-network data collection in programmatic contexts.

### Instrument files

```
xlsform/
  conjusticia_survey_coahuila-full.xlsx    ← complete instrument with survey/choices/settings
  conjusticia_survey_coahuila-hidden.xlsx  ← version with hidden fields for enumerator use
```

The state-specific organization rosters differ across states; the Coahuila
version is provided as the reference instrument.

---

## Analysis Pipeline

The R script (`R/mx_conjusticia_sna.R`) is a **Shiny dashboard** that loads
state-level survey data, constructs directed networks using `igraph`, and
computes a suite of network-level and node-level metrics. The dashboard
allows the user to select state and network dimension interactively.

### Network construction

For each (state, question) combination:

1. Survey responses are reshaped to long format (one row per
   respondent–organization nomination pair)
2. Organization names are standardized against the state reference frame
3. A directed graph is constructed where an edge from A → B means
   respondent from organization A nominated organization B as active in
   that dimension
4. Node attributes (organization type: OSC, Government, Academia,
   Private Sector) are attached for group-level analysis

### Network-level metrics

| Metric | Description |
|---|---|
| Density | Proportion of possible edges that exist |
| Average path length | Mean shortest path between all node pairs |
| Transitivity | Global clustering coefficient |
| Assortativity | Tendency of nodes to connect to others of the same type |
| Modularity | Community structure quality via walktrap algorithm |

### Node-level metrics

| Metric | Description |
|---|---|
| In-degree | Number of times an organization was nominated |
| Eigenvector centrality | Influence weighted by the influence of neighbors |
| Betweenness centrality | Frequency of appearing on shortest paths (normalized) |

### Visualization

Networks are rendered as interactive visualizations using `visNetwork`,
with:
- Node size proportional to in-degree
- Node color by organization type (OSC = red, Government = blue,
  Academia = green, Private Sector = purple)
- Hover tooltips showing all node metrics
- Nearest-neighbor highlighting on click
- Kamada-Kawai layout

### Dependencies

```r
tidyverse, igraph, visNetwork, shinydashboard, shinydashboardPlus,
readxl, haven, KoboconnectR, RColorBrewer, ggrepel, magrittr
```

---

## Repository Structure

```
mexico-conjusticia-sna/
├── README.md
├── DAI_Collect-XLSForms/
│   ├── conjusticia_survey_coahuila-hidden_fin.xlsx
│   └── conjusticia_survey_hidalgo-hidden_fin_esp.xlsx
│   └── conjusticia_survey_nayarit-hidden_fin.xlsx
│   └── conjusticia_survey_nayarit-hidden_fin_esp.xlsx
│   └── conjusticia_survey_slp-hidden_fin.xlsx
│   └── conjusticia_survey_slp-hidden_fin_esp.xlsx
│   └── conjusticia_survey_sonora-hidden_fin_esp.xlsx
│   └── conjusticia_survey_zacatecas-hidden_fin_esp.xlsx
├── Mexico_CJ_USAID_SNA-Shiny_app/
└── server.R/
└── ui.R/
└── rsconnect/
└── data/
└── src/
    └── mx_conjusticia_sna.R
```

---

## Data

Survey data is not included in this repository. Data was collected under
a USAID project data agreement and is not available for public release.
To run the analysis, place state-level CSV exports from DAI Collect in
a `data/` directory following the naming convention used in the script
(`coahuila_df.csv`, `chihuahua_df.csv`, etc.).

---

*Developed as part of the USAID ConJusticia program, implemented by DAI.*
*Contact: jparr7@gmail.com | [jparr711.github.io](https://jparr711.github.io)*
