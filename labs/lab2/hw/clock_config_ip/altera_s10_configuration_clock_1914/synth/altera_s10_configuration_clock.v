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


`timescale 1 ps / 1 ps

module  altera_s10_configuration_clock
    ( 
    clkout
    );

    parameter DEVICE_FAMILY   = " Stratix 10";
    
    output   clkout;
    
    wire  wire_clkout;
    
    assign clkout = wire_clkout;
        
    // -------------------------------------------------------------------
    // Instantiate clock source end point
    // -------------------------------------------------------------------  
    altera_config_clock_source_endpoint s10_config_clk_inst (
        .clk        (wire_clkout)
    );

    
endmodule //altera_int_osc
//VALID FILE
`ifdef QUESTA_INTEL_OEM
`pragma questa_oem_00 "KXWLruwW0Fhn5GzNhZTU5NIGt7ecoxF0j8rmYLnPOcxqc6T8URgl0lWrcTQ3mM6Jb9Zgl8s4UuaijiPFo5BKE3e2XM9570YiOKoRbnJTW6l8J0AEj5hjt/n/eLK/v0STjD26JbKYJHq9EEMnbnHCof6rPbb2AZNJpenflSkpMs5RsvJEGBBrwh9iidlpVIo9yxx1XIeMM+QJn4h86OOGzl0JZXN81/M7fKLvSwEVFyXoxiXIbgcfiyw1TvK4gTNA240xDO5UTd1NQr/gzjOiv7plT5+v6m15rAoB4o9RoCnkxhdRa4QTW6Mivoe1E95NbXMzAhP2Gj0JitGhfavcQ9KUEHuYUmsrQIX0iZ7EGAaBxhFOY/vw/OyGJPBgmBQ5xmVaZBHJOlkr1WdheM3umLEVDZOXchqakuuMzcFZLpavVezBWLiD0qu94veR0zRRBZpdvrzOD3lZ/C2bI/azrD9MzKey6KHUConlnDWxBsUPb7mLsRBm8ueAbupjsbvC/J9BZPhso6kUWbTdnWT0rctVWPOm2FDoyOPf+uxm2RN/TEyxBeQ3IKHxc0sldt6YTRpVRMcaE//HGMCfIh9WMhGo32fy+RA5O+4Hbcze85trsy39UW5PzMIKR0ZufDHJ/yeyd6TKf66Ye2hUV2CHFGGobvHfOMi99SQKNmmnXKALfVmcEjlfqvZF3qyvztNMYxdjS5/+iXARjM6WwJfhq30GUoh44+50b6UNrCHUWLMRLnBjmupnQ0Q5w6Qu/Gzgly3BH3vFV4FHdXBsISmmG4fmxYd/1v/1OeKLDAe2qsxO6+7F1WlG8qMO5fekeCzRvpvAoAdGEPdvf9ljjOFRiG9kn8VMZ2wtlU6X5DmAEn/Bnf4g+RZ1nvh9mirivS6k5O8Wvgnjqpinx2BelVlW0LLimCS6NC9015n89WAGVDspTGa1FbGr9rZr0Q5XPxVOrrgLVBuKz2XmRlNCN3agO/vevECan9SdgXmXOJ4OBhWG5zdFy3/cvZ1Rud9zryc0"
`endif