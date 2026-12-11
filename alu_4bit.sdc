# Virtual clock for combinational ALU timing analysis
create_clock -name VCLK -period 10.0

# Input timing constraints
set_input_delay 1.0 -clock VCLK [get_ports {A[0] A[1] A[2] A[3] B[0] B[1] B[2] B[3] S[0] S[1] S[2]}]

# Output timing constraints
set_output_delay 1.0 -clock VCLK [get_ports {Y[0] Y[1] Y[2] Y[3] Cout}]

# Input transition time (ns)
set_input_transition 0.1 [get_ports {A[0] A[1] A[2] A[3] B[0] B[1] B[2] B[3] S[0] S[1] S[2]}]

# Output load (pF)
set_load 0.01 [get_ports {Y[0] Y[1] Y[2] Y[3] Cout}]