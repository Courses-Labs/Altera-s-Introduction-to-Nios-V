// (C) 2001-2024 Intel Corporation. All rights reserved.
// Your use of Intel Corporation's design tools, logic functions and other 
// software and tools, and its AMPP partner logic functions, and any output 
// files from any of the foregoing (including device programming or simulation 
// files), and any associated documentation or information are expressly subject 
// to the terms and conditions of the Intel Program License Subscription 
// Agreement, Intel FPGA IP License Agreement, or other applicable 
// license agreement, including, without limitation, that your use is for the 
// sole purpose of programming logic devices manufactured by Intel and sold by 
// Intel or its authorized distributors.  Please refer to the applicable 
// agreement for further details.


// $Id: //acds/main/ip/pgm/altera_nd_mailbox_avst_adap/altera_nd_mailbox_avst_adap.sv#2 $
// $Revision: #2 $
// $Date: 2015/10/19 $
// $Author: tgngo $


`timescale 1ns / 1ns

module  altera_s10_configuration_clock
    ( 
    clkout
    );

    parameter DEVICE_FAMILY   = " Stratix 10";
    
    output   clkout;
    
    localparam CLOCK_PERIOD = 4;
    localparam HALF_CLOCK_PERIOD = CLOCK_PERIOD/2;

    reg  wire_clkout;
    
    assign clkout = wire_clkout;
    
    initial begin
        wire_clkout <= 1'b1;
        forever #HALF_CLOCK_PERIOD wire_clkout <= ~wire_clkout; // most efficient method for sim speed      
    end
    
endmodule //altera_int_osc
//VALID FILE
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "KXWLruwW0Fhn5GzNhZTU5NIGt7ecoxF0j8rmYLnPOcxqc6T8URgl0lWrcTQ3mM6Jb9Zgl8s4UuaijiPFo5BKE3e2XM9570YiOKoRbnJTW6l8J0AEj5hjt/n/eLK/v0STjD26JbKYJHq9EEMnbnHCof6rPbb2AZNJpenflSkpMs5RsvJEGBBrwh9iidlpVIo9yxx1XIeMM+QJn4h86OOGzl0JZXN81/M7fKLvSwEVFyWEi4N/rQVK4nCCWPaqK/1at6yIKCS2Ad+tQyRNBtt/34hiOn4avl0Z4CDo5wSwy2GKa9F/U55ACZYdkDVnRQo5LDt+vz9fmBsYyPaoL/xpjkoHDzLofZn52KUEhSt6MEJOr8Kf/OzAVbMyBY5P4PD/zqD0qWZAGGfulHmb0iaIzldzbwv/7BEZuomVMbDA0GJ+hztNTCwT6GLYfXl1SrNAp/1rO+voQ8t59h1rvalfBVvq8SaMlCUiIfxDAjvbAVaDUUmokTVgqSQoEmqGp6EGr/0YUj+UDJgSQqpiC5jUVLU4NwTybjWNdL0959rJpi5PeyjgYltU8fs38DB8/sAycRDdZau2uh2CS3g+4Clevyu7h5X3tRYUxOJk1h6W0sB00MI6syeY5oMElSIVNgux752X3JBRnNQDnHC28Y4d8qHIlZD6yRorCsI+1jVerrHte5Neqcgg2Bm440Uhk3Q2D2AzXcvgkSwZa7PdfkGFEUcMkHvcdFNCWpPwP8z54SbUSBv7UeCSJE6EiNxXIS58xpWvA3NwJMwhV0rTc6am9/aYb7mSJY8zgPBoX5RGSYjeudXRf9XM0yk41/ZxVmZtDCBLdbmfTjF0SSvKAG93y5uRGfnZSqMTQ7IwxGEYhyUhgfmBGcdFpqUmSenwMGdDcYz2t2KJTpQ80RSZ5BUp5f/kGTZHRl73JuuXpvZtZ7yOC8OMGYb84hgKB+r/2jWe+d7HWaZXd7uNqBX0fZ9S6+0MByV0tBXGp2XG+x8DrlQUge7lD3DVhFJeakHZqUPz"
`endif