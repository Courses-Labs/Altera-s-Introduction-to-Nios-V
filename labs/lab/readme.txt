Title: Nios V/m Hello World example design

Description: This simple Hello World design is targeting an Arria 10 SoC devkit.
The design contains a Nios V/m processor connected to a JTAG UART peripheral for stdout/stderr.

Prerequisites:
Note: The following utilities must be in the system PATH for the steps in "Directions" listed below to succeeed.
* GNU Make (if on Windows, Windows Build Tools is the recommended way to acquire GNU Make)
* Risc-V GCC Toolchain (8.3.0-1.1 or newer)
* CMake (3.14.10 or newer)

Directions: In order to compile the Quartus design to get a .sof and compile the .elf for the Nios V/m in this example,
please run the steps listed below in a niosv-shell in the example design folder:

 1. Launch niosv-shell (niosv-shell)
    > <ACDS>/niosv/niosv-shell

 2. Create Qsys System (qsys-script):
    > qsys-script --script=create_qsys.tcl --quartus-project=top.qpf

 3. Create BSP (niosv-bsp):
    > niosv-bsp -c --quartus-project=top.qpf --qsys=sys.qsys --type=hal software/bsp/settings.bsp

 4. Create App (niosv-app):
    > niosv-app --bsp-dir=software/bsp --app-dir=software/app --srcs=software/app --elf-name=hello.elf    

 5. Compile App (cmake, make):
    a. > cmake -G "Unix Makefiles" -S software/app -B software/app/build
    b. > make -C software/app/build

 6. Create HEX file (elf2hex):
    > elf2hex software/app/build/hello.elf -o ram.hex -b 0x0 -w 32 -e 0x1FFFF

 7. Compile SOF (quartus_sh):
    > quartus_sh --flow compile top

 8. Program SOF to FPGA <Note: The cable, and device position settings may differ on your board and require adjustment> (quartus_pgm):
    > quartus_pgm -c 1 -m JTAG -o p\;top.sof@1 (Linux-only)
    > quartus_pgm -c 1 -m JTAG -o p;top.sof@1  (Windows-only)

 9. *[Optional]* Download the .elf.  This step isn't necessary if using the default .elf since it's converted to a .hex file (Step 6)
    and used to initialize the CPU's memory during Quartus compilation (Step 7).
    > niosv-download software/app/build/hello.elf

 10. Reset the design via ISSP (quartus_stp):
    > quartus_stp -t toggle_issp.tcl

 11. Run terminal to view stdout / stderr of Nios V application (juart-terminal):
    > juart-terminal

Tips:
* To modify the default hello world program, edit software/app/hello.c and then re-run steps:
  5b, 9, 10, 11

* To port this design to a different board, the DEVICE, FAMILY, and clock pin assignment in the Quartus Settings File (.qsf)
  will need to be updated accordingly.
