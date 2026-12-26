# Vacancy relays suppress backward hopping in ion-conducting glasses

Zhimin Chen and James A. Dawson

This folder contains the glass structures, the starting configurations of the isoconfigurational runs, and the LAMMPS input files used in the article.

## Contents

| Folder | Contents |
|---|---|
| `glass_structures` | Glasses quenched to 300 K |
| `starting_configurations` | Starting configurations for the isoconfigurational runs, taken at 1, 3, 5, 7, and 9 ns of the trajectories (a-Li₃PS₄ and a-Li₇La₃Zr₂O₁₂ at 600 K; a-Li₆PS₅Cl at 300 K and 400 K) |
| `lammps_inputs/glass_preparation` | Melt-quench inputs and starting crystal structures for each glass |
| `lammps_inputs/molecular_dynamics` | `in.nvt_10ns`: 10 ns trajectories; `in.nvt_9ns`: 9 ns trajectories for the independently prepared glasses |
| `lammps_inputs/isoconfigurational` | `in.iso`: isoconfigurational runs; `in.iso_a-Li3PS4_independent`: isoconfigurational runs for the independently prepared a-Li₃PS₄ glass; `in.iso_blocked`: runs with refilling blocked (the selected sites for each starting configuration are in `blocked_sites`); `in.iso_large_cell`: runs for the a-Li₇La₃Zr₂O₁₂ cell doubled in each direction |
| `lithium_silicates` | Lithium silicate glasses (Supplementary Note 15), with a separate README |

There are two glasses for each composition. Files named with only the composition belong to the glass used for the 10 ns trajectories. Files with `_independent` in the name belong to the independently prepared glass.

## Units and atom types

All files use LAMMPS `metal` units.

| | 1 | 2 | 3 | 4 |
|---|---|---|---|---|
| a-Li₃PS₄ | Li | P | S | |
| a-Li₇La₃Zr₂O₁₂ | Li | La | Zr | O |
| a-Li₆PS₅Cl | Li | P | S | Cl |

## Interatomic potentials

The potential files are not in this folder. In the input files, `pot.pb` stands for the potential of the corresponding composition. All three potentials are Deep Potential models with the se_e2_a descriptor and a cutoff radius of 6.0 Å (Supplementary Note 1). Their sources are:

- a-Li₃PS₄: network architecture from Chen, Z., Du, T., Krishnan, N. M. A., Yue, Y. & Smedskjaer, M. M. Disorder-induced enhancement of lithium-ion transport in solid-state electrolytes. *Nat. Commun.* **16**, 1057 (2025). The potential was trained for 10⁷ steps. The glass used for the 10 ns trajectories was prepared with an earlier version of this potential (`LiPS.pb` in `glass_preparation/a-Li3PS4/in.glass`).
- a-Li₇La₃Zr₂O₁₂: network architecture and training settings from You, Y. et al. Principal component analysis enables the design of deep learning potential precisely capturing LLZO phase transitions. *npj Comput. Mater.* **10**, 57 (2024).
- a-Li₆PS₅Cl: local-descriptor model distilled from the pre-trained DPA-SSE potential of Wang, R. et al. A pre-trained deep potential model for sulfide solid electrolytes with broad coverage and high accuracy. *npj Comput. Mater.* **11**, 266 (2025). The distilled model was trained for 4 × 10⁵ steps.

## Running the input files

The simulations were run with LAMMPS (29 August 2024) and DeePMD-kit 3.0.2. The a-Li₃PS₄ and a-Li₇La₃Zr₂O₁₂ glasses used for the 10 ns trajectories were prepared with LAMMPS (29 September 2021) and DeePMD-kit 2.1.1.

Each input is run in its own folder. The structure file, temperature, random seed, and number of steps are defined as variables at the top of the input and can be set on the command line, for example:

```
lmp -in in.iso -var DATA ../../starting_configurations/a-Li6PS5Cl/3ns.data -var T 300 -var SEED 3300201 -var NSTEPS 740000
```
