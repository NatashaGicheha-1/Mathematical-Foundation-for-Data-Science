# Who Shares What? Social Media Influence Analysis

**An agent-based model of information spread on a real Facebook network, built in MATLAB.**


---

## Table of Contents

1. [Overview](#overview)
2. [Team and Contributions](#team-and-contributions)
3. [Dataset](#dataset)
4. [How the Model Works](#how-the-model-works)
5. [Scenarios](#scenarios)
6. [Results](#results)
7. [Visualisations](#visualisations)
8. [Repository Structure](#repository-structure)
9. [Getting Started](#getting-started)
10. [Limitations](#limitations)
11. [Future Work](#future-work)
12. [Acknowledgements and References](#acknowledgements-and-references)

---

## Overview

How far does a single post travel on a social network, and what decides it?

This project simulates the spread of information through a social network where every user is an **agent**. Each agent has three attributes:

| Attribute | Meaning |
|---|---|
| **Information exposure** | Whether the user has seen the information yet |
| **Trust levels** | How much the user trusts each of their friends |
| **Sharing behaviour** | The user's own tendency to pass information on |

We run the model on a real Facebook friendship network of **4,039 users** and test how **user trust** and **content virality** change the reach of a post.

**Main findings (one run per scenario):**

- Lowering either trust or virality sharply reduces reach (down to about 66–73% of users).
- Cutting virality from 0.5 to 0.2 costs more reach (about 30.8 percentage points) than cutting trust by the same amount (about 24.6 points).
- Raising either dial above the baseline adds very little, because the baseline already reaches about 97% of users.
- The network's well-connected hubs help even weak content travel far.

---

## Team and Contributions

This project was completed by a group of three Data Science students. The work was split into three parts so each member owns a clear section of the code and the presentation.

| Member | Student ID | Role | Responsibilities |
|---|---|---|---|
| **Naomi W Karanja** | 675287 | Network and agents | Loading and exploring the Facebook edge list, building the graph, finding the highest-degree user, creating the agents, building each user's connection list, and assigning trust and sharing values |
| **Natasha Gicheha** | 675691 | Propagation engine, scenario experiments and report | Designing the propagation rule, writing the simulation loop, defining the five trust and virality scenarios, running the experiments, and storing and printing the results. Creating presentation slides. Uploading work to Github |
| **Yasir Elmi** | 676134 | Visualisations, simulation curves and analysis | Producing the summary comparison, the exposure-over-time plot, the reach and saturation subplots, the trust × virality surface and contour plots, and interpreting the findings |

### Where each member's work lives in `Project5_codes.m`

| Section of the script | Owner |
|---|---|
| Viewing the dataset, counting users and connections | Naomi |
| Building the `graph`, plotting the network, degree and hub analysis | Naomi |
| Creating agents (`AgentClass`) | Naomi |
| `BUILD CONNECTION LIST` | Naomi |
| `ASSIGN TRUST & SHARING BEHAVIOR` | Naomi |
| `SIMULATION SETTINGS` (source user, steps, scenarios) | Natasha |
| `RUN SCENARIOS` (propagation loop) | Natasha |
| `STORE RESULTS` and `DISPLAY RESULTS` | Natasha |
| `1. SUMMARY TABLE IN COMMAND WINDOW` | Yasir |
| `2. COMPARE ALL SCENARIOS ON ONE 2D PLOT` | Yasir |
| `3. SUBPLOTS: FINAL REACH & SATURATION SPEED` | Yasir |
| `4. TRUST FACTOR VS VIRALITY` (surface and contour) | Yasir |

All three members contributed to the report and the presentation slides, each covering their own part.

---

## Dataset

- **File:** `facebook_combined.txt`
- **Source:** Stanford SNAP ego-Facebook dataset (see [References](#acknowledgements-and-references))
- **Format:** an **edge list**, where each row holds two user IDs that are friends
- **Size:** 4,039 users and 88,234 friendships
- **Type:** undirected (friendship goes both ways)

User IDs in the file start at 0, so the code adds 1 to every ID to match MATLAB's 1-based indexing.

---

## How the Model Works

### 1. Network representation

The edge list is read with `readmatrix` and turned into an undirected MATLAB `graph`. A per-user connection list is then built so that each agent knows all of its friends.

### 2. Agents

Each user is an `AgentClass` object with these properties:

| Property | Description | Initial value |
|---|---|---|
| `ID` | The user's identifier | From the dataset |
| `ConnectedIDs` | The user's friends | From the edge list |
| `InformationExposure` | Has the user seen the information? | `0` |
| `TrustLevels` | Trust in each friend | `0.5` for every friendship |
| `SharingBehavior` | Propensity to share | Random in [0, 1] |

During the simulation, these values are held in arrays (`connections`, `trustLevels`, `sharingBehavior`) for speed.

### 3. Propagation rule

At every time step, each exposed user attempts to expose each unexposed friend with probability:

```
P(share) = Trust × TrustFactor × Virality × SharingBehavior
```

The result is capped at 1. A friend becomes exposed if a random number `rand < P`.

| Term | Meaning |
|---|---|
| `Trust` | Trust level on that friendship (0.5 baseline) |
| `TrustFactor` | Scenario setting that scales trust across the network |
| `Virality` | Scenario setting for how shareable the content is |
| `SharingBehavior` | The sharer's own random habit |

### 4. Simulation loop

1. **Seed:** user 1 is the only exposed user.
2. **Scan:** every exposed user looks at their friends.
3. **Roll:** compute `P` and compare with `rand`.
4. **Update:** newly exposed users are added together at the end of the step.
5. **Record:** store the number of exposed users; stop after **30 steps**, or earlier if the count does not change between two steps.

---

## Scenarios

One setting changes at a time, with *Medium Trust* as the baseline.

| Scenario | Trust factor | Virality |
|---|---|---|
| Low Trust | 0.2 | 0.5 |
| Medium Trust (baseline) | 0.5 | 0.5 |
| High Trust | 0.8 | 0.5 |
| High Virality | 0.5 | 0.9 |
| Low Virality | 0.5 | 0.2 |

These are defined in the `SIMULATION SETTINGS` section (`scenarioNames`, `scenarioTrustFactors`, `scenarioVirality`) and can be edited to explore other values.

---

## Results

Output from one run of the script (source user = 1, maximum 30 steps):

| Scenario | Users reached | Reach (%) | Saturation step |
|---|---:|---:|---:|
| Low Trust | 2,935 | 72.67 | 30 |
| Medium Trust | 3,927 | 97.23 | 30 |
| High Trust | 4,010 | 99.28 | 30 |
| High Virality | 3,975 | 98.42 | 30 |
| Low Virality | 2,684 | 66.45 | 30 |

> **Note:** the model is stochastic, so numbers will differ slightly between runs. A saturation step of 30 means the run reached the step limit, so a true saturation point was not measured. See [Limitations](#limitations).

---

## Visualisations

The script produces the following figures. Save your own images into a `figures/` folder and update the paths below.

| Figure | Description | Author |
|---|---|---|
| <img width="1200" height="600" alt="image" src="https://github.com/user-attachments/assets/eb15857e-84d0-4a41-a667-d1e23bc43694" />| Undirected Facebook network structure | Naomi |
|<img width="1200" height="600" alt="image" src="https://github.com/user-attachments/assets/3bc5a310-1bc5-42a1-bfc5-19468174eebd" />| Influence spread over time, all five scenarios on one plot | Yasir |
| <img width="1200" height="600" alt="image" src="https://github.com/user-attachments/assets/c2c3b549-25fa-4b5f-8df8-0c66b2a6d83d" />| Final reach by scenario and time to saturation (two subplots) | Yasir |
| <img width="1200" height="600" alt="image" src="https://github.com/user-attachments/assets/fa6029ce-4198-4cfb-a9ec-d347e6cbcecd" />| Trust × virality: 3D surface and filled contour reach map | Yasir |

```markdown
![Network](figures/network_plot.png)
![Spread over time](figures/fig1_spread_over_time.png)
![Reach and saturation](figures/fig2_reach_saturation.png)
![Trust vs virality](figures/fig3_trust_virality.png)
```

Figure 3 is an analytical estimate (`N × (1 − (1 − p)^10)` with `p = trust × virality × 0.25`), not a full simulation.

---

## Repository Structure

```
.
├── code/              Project5_codes.m, AgentClass.m
├── data/              facebook_combined.txt
├── visualisations/    network_plot.png, fig1_..., fig2_..., fig3_...
├── report/            presentation slides 
├── plan/              distribution of work
└── README.md
```

-----------

## Getting Started

### Requirements

- MATLAB (a recent release; the script uses `readmatrix`, `graph`, `degree`, and `surf`/`contourf`)
- No additional toolboxes beyond base MATLAB are required for the code as written

### Run the project

1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/<your-repo>.git
   cd <your-repo>
   ```
2. Open MATLAB and set the repository folder as the current folder.
3. Confirm `facebook_combined.txt` and `AgentClass.m` are in that folder.
4. Run the script:
   ```matlab
   Project5_codes
   ```

### Customise the experiments

Edit the settings near the top of the `SIMULATION SETTINGS` section:

```matlab
sourceUser = 1;     % user who starts the information
maxSteps   = 30;    % maximum number of time steps
```

To add a scenario, append an entry to `scenarioNames`, `scenarioTrustFactors` and `scenarioVirality`. If you add one, also add a style to `styles` in the plotting section.

### Tips

- **Reproducible results:** add `rng(1)` at the top of the script to fix the random seed.
- **Better network plot:** `plot(Structure,'Layout','force','MarkerSize',2)` shows clusters and hubs more clearly than the default layout.
- **Figure windows:** the network plot and Figure 1 both use figure number 1 by default. Give the network plot its own window (for example `figure(4)`) and save it before running the rest, so it is not overwritten.
- **Speed:** the simulation loops over all users and neighbours in every step. The 30-step runs for five scenarios can take some time.

---

## Limitations

- **Saturation not measured.** All five scenarios ran to the 30-step limit, so the saturation point was not observed.
- **Single run per scenario.** Results come from one random run each; no averaging over many runs.
- **Static trust.** Trust is fixed at 0.5 per friendship and does not evolve with interactions.
- **One network structure.** Only the real Facebook graph is tested; random and small-world networks are not compared.
- **No cascade tracking.** The model records how many users are exposed, but not who passed the information to whom.
- **Estimated surface.** The trust × virality surface is a formula-based estimate, not simulated output.

---

## Future Work

- Average results over many runs and extend the step limit to find true saturation.
- Compare random, small-world and scale-free networks (for example with `WattsStrogatz`-style generators).
- Record the cascade tree (who exposed whom) and visualise it.
- Make trust dynamic, changing with past interactions or reputation.
- Test different source users, such as a hub versus an average user.

---

## Acknowledgements and References

- Course: *Computer Simulation using MATLAB*, USIU-Africa, Capstone Project 5 (Social Media Influence Analysis).
- Dataset: J. McAuley and J. Leskovec, *Learning to Discover Social Circles in Ego Networks*, NIPS 2012. Available from the [Stanford SNAP collection](https://snap.stanford.edu/data/ego-Facebook.html).

---

## Authors

- Naomi W Karanja - 675287
- Natasha Gicheha - 675691
- Yasir Elmi - 676134
