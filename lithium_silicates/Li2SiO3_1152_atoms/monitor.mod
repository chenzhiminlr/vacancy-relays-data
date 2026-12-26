group           Li type 1
group           Si type 2
group           O  type 3

fix             patchavg all ave/time 1 1000 1000 c_patch

compute         cLiO  Li coord/atom cutoff 1.1045 3
compute         cSiO  Si coord/atom cutoff 1.0767 3
compute         cOO   O  coord/atom cutoff 1.4595 3
compute         cLiLi Li coord/atom cutoff 1.0 1
compute         cLiSi Li coord/atom cutoff 1.0 2
compute         cSiSi Si coord/atom cutoff 1.0 2
compute         nLiO  Li reduce sum c_cLiO
compute         nSiO  Si reduce sum c_cSiO
compute         nOO   O  reduce sum c_cOO
compute         nLiLi Li reduce sum c_cLiLi
compute         nLiSi Li reduce sum c_cLiSi
compute         nSiSi Si reduce sum c_cSiSi
fix             contacts all ave/time 1000 1 1000 c_nLiO c_nSiO c_nOO c_nLiLi c_nLiSi c_nSiSi file contacts_${stage}.txt

compute         zSiO  Si coord/atom cutoff 2.0 3
compute         zLiO  Li coord/atom cutoff 2.6 3
compute         mzSiO Si reduce ave c_zSiO
compute         mzLiO Li reduce ave c_zLiO
fix             structure all ave/time 10000 1 10000 c_mzSiO c_mzLiO c_patch file structure_${stage}.txt

thermo_style    custom step time temp pe ke etotal press c_patch f_patchavg
thermo_modify   flush yes
thermo          1000
