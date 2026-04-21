@REM compile the source code
iverilog -o ROmaK.vvp ROmaK.v ROmaK_tb.v

@REM run the code
vvp ROmaK.vvp