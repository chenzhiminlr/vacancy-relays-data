# Lithium silicate glasses

This folder contains the structures and LAMMPS input files for the Li₂SiO₃ and Li₂Si₂O₅ glasses (Supplementary Note 15). The simulations were run with LAMMPS (29 August 2024, update 1) in `metal` units. The atom types are 1 (Li), 2 (Si), and 3 (O).

## Interatomic potentials

Parameters are given in the `.mod` files.

- Li₂SiO₃: Habasaki, J. & Okada, I. Molecular dynamics simulation of alkali silicates based on the quantum mechanical potential surfaces. *Mol. Simul.* **9**, 319–326 (1992). Parameters for the Buckingham plus Coulomb form are taken from Banhatti, R. D. & Heuer, A. Structure and dynamics of lithium silicate melts: molecular dynamics simulations. *Phys. Chem. Chem. Phys.* **3**, 5104–5108 (2001). A short-range repulsive term is added to prevent unphysical attraction between atoms at very short distances.
- Li₂Si₂O₅: Pedone, A., Malavasi, G., Menziani, M. C., Cormack, A. N. & Segre, U. A new self-consistent empirical interatomic potential model for oxides, silicates, and silica-based glasses. *J. Phys. Chem. B* **110**, 11780–11795 (2006).

## Structures

File names give the temperature and, for Li₂SiO₃, the seed for the initial velocities (`s_v` below). `Li2SiO3_1152_atoms` contains eight glasses at 640 K. `Li2SiO3_4800_atoms` contains two glasses, one at 640 K (25813) and the other at 700 K (77141), and glass 25813 cooled ten times faster, at 1 K/ps, to 700 K (`fast_cooling`). The Li₂Si₂O₅ glass is provided at 300 K. To start a run from one of the Li₂SiO₃ structures, replace the `read_restart` line in `in.production` with `read_data` and the name of the structure file.

## Li₂SiO₃, 1,152 atoms

```
lmp -in in.prepare -var tag 30841 -var s_si 11807 -var s_li 52943 -var s_o 73519 -var s_v 30841
lmp -in in.cool -var tag 30841 -var rate 0.1
lmp -in in.production -var tag 30841 -var rate 0.1 -var T 750 -var dt 0.001 -var nprod 16000000 -var label 750K_30841
lmp -in in.production_new_velocities -var startfile final_750K_30841.restart -var T 750 -var vseed 41101 -var nequil 500000 -var nprod 16000000 -var label 750K_41101
```

`in.prepare` melts the system at 3000 K, cools it to 1500 K, and holds it there for 12 ns. `in.cool` cools it at 0.1 K/ps to 640 K and writes a restart file at each temperature. `in.production` is run for 16 ns at 750 and 700 K and for 26 ns (`nprod` = 26000000) at 640 K. `in.production_new_velocities` starts from the final state of the 750 K run and repeats it with new initial velocities.

## Li₂SiO₃, 4,800 atoms

```
lmp -in in.prepare -var tag 25813 -var s_si 71531 -var s_li 64823 -var s_o 93119 -var s_v 25813
lmp -in in.extend1500 -var tag 25813
lmp -in in.cool -var tag 25813 -var rate 0.1
lmp -in in.production -var tag 25813 -var rate 0.1 -var T 640 -var nprod 8000000
lmp -in in.extend_prod -var tag 25813 -var T 640
```

`in.extend1500` extends the hold at 1500 K to 12 ns. `in.production` is run at 1500, 1240, 980, 750, and 700 K for both glasses and at 640 K for glass 25813. The value of `nprod` is 2000000 at 1500 K, 4000000 at 1240 and 980 K, and 8000000 at 750, 700, and 640 K. `in.extend_prod` continues the runs of glass 25813 at 750 and 640 K and of glass 77141 at 700 K for a further 16 ns. For the faster cooling of glass 25813, `rate` is 1.0, and `in.production` is run at 980 and 700 K with `nprod` = 4000000.

## Li₂Si₂O₅

```
lmp -in in.prepare
lmp -in in.production -var T 600 -var seed 40600
```

`in.production` starts from the 300 K structure and is run at 600, 700, 800, and 900 K.
