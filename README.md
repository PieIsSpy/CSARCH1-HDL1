# CSARCH1 HDL1
This is a Hardware Description of the boolean function `F(W, X, Y, Z) = Y' + X'Z`, which is implemented through dataflow modelling.

### Prerequisites

To run the compiled project, you will need to install `iverilog`

### Compilling and Running
To compile and run the project, you may run the `make.bat` file or alternatively run these lines into the CLI:
```
iverilog -o ROmaK.vvp ROmaK.v ROmaK_tb.v

vvp ROmaK.vvp
```