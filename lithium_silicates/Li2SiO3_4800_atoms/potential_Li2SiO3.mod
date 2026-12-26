pair_style      hybrid/overlay buck/coul/long 10.0 lj/cut 1.4595
pair_coeff      1 1 buck/coul/long 6720.0     0.14642 5.13
pair_coeff      1 2 buck/coul/long 239343.0   0.10606 10.93
pair_coeff      1 3 buck/coul/long 2391.0     0.24887 33.21
pair_coeff      2 2 buck/coul/long 8.734e8    0.06570 23.33
pair_coeff      2 3 buck/coul/long 10734.0    0.20851 70.82
pair_coeff      3 3 buck/coul/long 1759.0     0.35132 215.00
pair_coeff      1 1 lj/cut 20.0 0.8908987181 1.0
pair_coeff      1 2 lj/cut 20.0 0.8908987181 1.0
pair_coeff      2 2 lj/cut 20.0 0.8908987181 1.0
pair_coeff      1 3 lj/cut 20.0 0.9839976342 1.1045
pair_coeff      2 3 lj/cut 20.0 0.9592306498 1.0767
pair_coeff      3 3 lj/cut 20.0 1.3002666791 1.4595
pair_modify     pair lj/cut shift yes
pair_modify     pair buck/coul/long shift no
kspace_style    pppm 1.0e-5
compute         patch all pair lj/cut
