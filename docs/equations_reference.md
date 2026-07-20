# Equation-to-code map

- Eq. (3): `model/battery_cell_nonlinear.m`
- OCV polynomial below Fig. 3: `model/voc_from_soc.m`
- Eq. (5): `model/battery_pack_step.m`
- Eqs. (7)-(9): `linearization/linearize_cell_model.m`
- Constant-input horizon prediction, Remark 1: `linearization/build_affine_voltage_prediction.m`
- Eq. (10), tracking MPC: `mpc/build_qp_tracking.m`
- Eq. (12), max-min MPC: `mpc/build_qp_maxmin.m`
- Eq. (14), minimum-spread MPC: `mpc/build_qp_spread.m`
- Eq. (15), soft output constraint: implemented by the `softVoltage` argument in each QP builder.
- Receding-horizon application: `mpc/mpc_step.m`
