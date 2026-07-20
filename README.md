# EV Cell Balancing MPC 
This MATLAB project reproduces the paper's nonlinear cell model, online LPV linearization, three MPC strategies, constant-current study, FTP study, and throughput benchmark.

The complete artifact pipeline generates:

- Figures 1-11 as PNG, vector PDF and editable FIG files
- Tables I-IV as CSV, PNG and MAT files
- MAT/CSV source data proving that result plots come from simulation
- A separate numerical error audit against the published tables

## Required run sequence

```matlab
START_HERE
run_all_tests
calibration = calibrate_paper_targets('full');
output = main_reproduce_all_figures_tables;
```

Results are written to:

```text
results/generated/
```

