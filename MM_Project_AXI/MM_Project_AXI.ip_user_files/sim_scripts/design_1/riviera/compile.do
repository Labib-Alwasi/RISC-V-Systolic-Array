transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/microblaze_v11_0_16
vlib riviera/microblaze_riscv_v1_0_7
vlib riviera/xil_defaultlib
vlib riviera/axi_datamover_v5_1_37
vlib riviera/axi_sg_v4_1_21
vlib riviera/axi_dma_v7_1_37
vlib riviera/proc_sys_reset_v5_0_17
vlib riviera/smartconnect_v1_0
vlib riviera/axi_infrastructure_v1_1_0
vlib riviera/axi_register_slice_v2_1_36
vlib riviera/axi_vip_v1_1_22
vlib riviera/lmb_v10_v3_0_16
vlib riviera/lmb_bram_if_cntlr_v4_0_27
vlib riviera/blk_mem_gen_v8_4_12
vlib riviera/axis_infrastructure_v1_1_1
vlib riviera/axis_register_slice_v1_1_35
vlib riviera/axis_dwidth_converter_v1_1_34
vlib riviera/axis_switch_v1_1_35
vlib riviera/axi_lite_ipif_v3_0_4
vlib riviera/mdm_riscv_v1_0_7
vlib riviera/axi_bram_ctrl_v4_1_13
vlib riviera/processing_system7_vip_v1_0_24
vlib riviera/axi_uartlite_v2_0_39

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap microblaze_v11_0_16 riviera/microblaze_v11_0_16
vmap microblaze_riscv_v1_0_7 riviera/microblaze_riscv_v1_0_7
vmap xil_defaultlib riviera/xil_defaultlib
vmap axi_datamover_v5_1_37 riviera/axi_datamover_v5_1_37
vmap axi_sg_v4_1_21 riviera/axi_sg_v4_1_21
vmap axi_dma_v7_1_37 riviera/axi_dma_v7_1_37
vmap proc_sys_reset_v5_0_17 riviera/proc_sys_reset_v5_0_17
vmap smartconnect_v1_0 riviera/smartconnect_v1_0
vmap axi_infrastructure_v1_1_0 riviera/axi_infrastructure_v1_1_0
vmap axi_register_slice_v2_1_36 riviera/axi_register_slice_v2_1_36
vmap axi_vip_v1_1_22 riviera/axi_vip_v1_1_22
vmap lmb_v10_v3_0_16 riviera/lmb_v10_v3_0_16
vmap lmb_bram_if_cntlr_v4_0_27 riviera/lmb_bram_if_cntlr_v4_0_27
vmap blk_mem_gen_v8_4_12 riviera/blk_mem_gen_v8_4_12
vmap axis_infrastructure_v1_1_1 riviera/axis_infrastructure_v1_1_1
vmap axis_register_slice_v1_1_35 riviera/axis_register_slice_v1_1_35
vmap axis_dwidth_converter_v1_1_34 riviera/axis_dwidth_converter_v1_1_34
vmap axis_switch_v1_1_35 riviera/axis_switch_v1_1_35
vmap axi_lite_ipif_v3_0_4 riviera/axi_lite_ipif_v3_0_4
vmap mdm_riscv_v1_0_7 riviera/mdm_riscv_v1_0_7
vmap axi_bram_ctrl_v4_1_13 riviera/axi_bram_ctrl_v4_1_13
vmap processing_system7_vip_v1_0_24 riviera/processing_system7_vip_v1_0_24
vmap axi_uartlite_v2_0_39 riviera/axi_uartlite_v2_0_39

vlog -work xilinx_vip  -incr "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"C:/AMDDesignTools/2025.2/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/AMDDesignTools/2025.2/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"C:/AMDDesignTools/2025.2/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work microblaze_v11_0_16 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/c957/hdl/microblaze_v11_0_vh_rfs.vhd" \

vcom -work microblaze_riscv_v1_0_7 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/404b/hdl/microblaze_riscv_v1_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_microblaze_riscv_0_0/sim/design_1_microblaze_riscv_0_0.vhd" \

vcom -work axi_datamover_v5_1_37 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/d44a/hdl/axi_datamover_v5_1_vh_rfs.vhd" \

vcom -work axi_sg_v4_1_21 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/b193/hdl/axi_sg_v4_1_rfs.vhd" \

vcom -work axi_dma_v7_1_37 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/7f6a/hdl/axi_dma_v7_1_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_axi_dma_1_0/sim/design_1_axi_dma_1_0.vhd" \
"../../../bd/design_1/ip/design_1_axi_dma_3_0/sim/design_1_axi_dma_3_0.vhd" \

vcom -work proc_sys_reset_v5_0_17 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9438/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_rst_clk_wiz_100M_0/sim/design_1_rst_clk_wiz_100M_0.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/sim/bd_48ac.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_1/sim/bd_48ac_psr_aclk_0.vhd" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/0848/hdl/sc_switchboard_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_2/sim/bd_48ac_arsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_3/sim/bd_48ac_rsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_4/sim/bd_48ac_awsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_5/sim/bd_48ac_wsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_6/sim/bd_48ac_bsw_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/3d9a/hdl/sc_mmu_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_7/sim/bd_48ac_s00mmu_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/7785/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_8/sim/bd_48ac_s00tr_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/3051/hdl/sc_si_converter_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_9/sim/bd_48ac_s00sic_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/852f/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_10/sim/bd_48ac_s00a2s_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/sc_node_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_11/sim/bd_48ac_sarn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_12/sim/bd_48ac_srn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_13/sim/bd_48ac_sawn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_14/sim/bd_48ac_swn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_15/sim/bd_48ac_sbn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_16/sim/bd_48ac_s01mmu_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_17/sim/bd_48ac_s01tr_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_18/sim/bd_48ac_s01sic_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_19/sim/bd_48ac_s01a2s_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_20/sim/bd_48ac_sarn_1.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_21/sim/bd_48ac_srn_1.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_22/sim/bd_48ac_s02mmu_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_23/sim/bd_48ac_s02tr_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_24/sim/bd_48ac_s02sic_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_25/sim/bd_48ac_s02a2s_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_26/sim/bd_48ac_sawn_1.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_27/sim/bd_48ac_swn_1.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_28/sim/bd_48ac_sbn_1.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/fca9/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_29/sim/bd_48ac_m00s2a_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_30/sim/bd_48ac_m00arn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_31/sim/bd_48ac_m00rn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_32/sim/bd_48ac_m00awn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_33/sim/bd_48ac_m00wn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_34/sim/bd_48ac_m00bn_0.sv" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/e44a/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_35/sim/bd_48ac_m00e_0.sv" \

vcom -work smartconnect_v1_0 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/cb42/hdl/sc_ultralite_v1_0_rfs.vhd" \

vlog -work smartconnect_v1_0  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/cb42/hdl/sc_ultralite_v1_0_rfs.sv" \

vlog -work axi_infrastructure_v1_1_0  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_register_slice_v2_1_36  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/bc4b/hdl/axi_register_slice_v2_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_22  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/b16a/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/sim/design_1_smartconnect_0_0.sv" \

vcom -work lmb_v10_v3_0_16 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/dac4/hdl/lmb_v10_v3_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_dlmb_v10_0/sim/design_1_dlmb_v10_0.vhd" \
"../../../bd/design_1/ip/design_1_ilmb_v10_0/sim/design_1_ilmb_v10_0.vhd" \

vcom -work lmb_bram_if_cntlr_v4_0_27 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/7cd0/hdl/lmb_bram_if_cntlr_v4_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_dlmb_bram_if_cntlr_0/sim/design_1_dlmb_bram_if_cntlr_0.vhd" \
"../../../bd/design_1/ip/design_1_ilmb_bram_if_cntlr_0/sim/design_1_ilmb_bram_if_cntlr_0.vhd" \

vlog -work blk_mem_gen_v8_4_12  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/42f3/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_lmb_bram_0/sim/design_1_lmb_bram_0.v" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/sim/bd_afc3.v" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_1/sim/bd_afc3_psr_aclk_0.vhd" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_2/sim/bd_afc3_arsw_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_3/sim/bd_afc3_rsw_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_4/sim/bd_afc3_awsw_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_5/sim/bd_afc3_wsw_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_6/sim/bd_afc3_bsw_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_7/sim/bd_afc3_s00mmu_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_8/sim/bd_afc3_s00tr_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_9/sim/bd_afc3_s00sic_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_10/sim/bd_afc3_s00a2s_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_11/sim/bd_afc3_sarn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_12/sim/bd_afc3_srn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_13/sim/bd_afc3_sawn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_14/sim/bd_afc3_swn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_15/sim/bd_afc3_sbn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_16/sim/bd_afc3_m00s2a_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_17/sim/bd_afc3_m00arn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_18/sim/bd_afc3_m00rn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_19/sim/bd_afc3_m00awn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_20/sim/bd_afc3_m00wn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_21/sim/bd_afc3_m00bn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_22/sim/bd_afc3_m00e_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_23/sim/bd_afc3_m01s2a_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_24/sim/bd_afc3_m01arn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_25/sim/bd_afc3_m01rn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_26/sim/bd_afc3_m01awn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_27/sim/bd_afc3_m01wn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_28/sim/bd_afc3_m01bn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_29/sim/bd_afc3_m01e_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_30/sim/bd_afc3_m02s2a_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_31/sim/bd_afc3_m02arn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_32/sim/bd_afc3_m02rn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_33/sim/bd_afc3_m02awn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_34/sim/bd_afc3_m02wn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_35/sim/bd_afc3_m02bn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_36/sim/bd_afc3_m02e_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_37/sim/bd_afc3_m03s2a_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_38/sim/bd_afc3_m03arn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_39/sim/bd_afc3_m03rn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_40/sim/bd_afc3_m03awn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_41/sim/bd_afc3_m03wn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_42/sim/bd_afc3_m03bn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_43/sim/bd_afc3_m03e_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_44/sim/bd_afc3_m04s2a_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_45/sim/bd_afc3_m04arn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_46/sim/bd_afc3_m04rn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_47/sim/bd_afc3_m04awn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_48/sim/bd_afc3_m04wn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_49/sim/bd_afc3_m04bn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_50/sim/bd_afc3_m04e_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_51/sim/bd_afc3_m05s2a_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_52/sim/bd_afc3_m05arn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_53/sim/bd_afc3_m05rn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_54/sim/bd_afc3_m05awn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_55/sim/bd_afc3_m05wn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_56/sim/bd_afc3_m05bn_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/bd_0/ip/ip_57/sim/bd_afc3_m05e_0.sv" \
"../../../bd/design_1/ip/design_1_axi_smc_0/sim/design_1_axi_smc_0.sv" \

vlog -work axis_infrastructure_v1_1_1  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl/axis_infrastructure_v1_1_vl_rfs.v" \

vlog -work axis_register_slice_v1_1_35  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/be12/hdl/axis_register_slice_v1_1_vl_rfs.v" \

vlog -work axis_dwidth_converter_v1_1_34  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/80a6/hdl/axis_dwidth_converter_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_axis_dwidth_converter_0_0/sim/design_1_axis_dwidth_converter_0_0.v" \

vlog -work axis_switch_v1_1_35  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/4eea/hdl/axis_switch_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_axis_switch_0_0/sim/design_1_axis_switch_0_0.v" \
"../../../bd/design_1/ip/design_1_axis_register_slice_0_0/sim/design_1_axis_register_slice_0_0.v" \
"../../../bd/design_1/ip/design_1_axis_register_slice_1_0/sim/design_1_axis_register_slice_1_0.v" \

vcom -work axi_lite_ipif_v3_0_4 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/66ea/hdl/axi_lite_ipif_v3_0_vh_rfs.vhd" \

vcom -work mdm_riscv_v1_0_7 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/d25b/hdl/mdm_riscv_v1_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_mdm_riscv_0_0/sim/design_1_mdm_riscv_0_0.vhd" \

vcom -work axi_bram_ctrl_v4_1_13 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/2f03/hdl/axi_bram_ctrl_v4_1_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_axi_bram_ctrl_0_0/sim/design_1_axi_bram_ctrl_0_0.vhd" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_blk_mem_gen_0_0/sim/design_1_blk_mem_gen_0_0.v" \

vlog -work processing_system7_vip_v1_0_24  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ip/design_1_processing_system7_0_2/sim/design_1_processing_system7_0_2.v" \

vcom -work axi_uartlite_v2_0_39 -93  -incr \
"../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/eab1/hdl/axi_uartlite_v2_0_vh_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_axi_uartlite_0_0/sim/design_1_axi_uartlite_0_0.vhd" \

vlog -work xil_defaultlib  -incr "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/ipshared/f85c/pe_dataflow.sv" \
"../../../bd/design_1/ipshared/f85c/systolic_array.sv" \
"../../../bd/design_1/ipshared/f85c/systolic_axis_wrapper.sv" \
"../../../bd/design_1/ip/design_1_Systolic_array_0_0/sim/design_1_Systolic_array_0_0.sv" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../MM_Project_AXI.gen/sources_1/bd/design_1/ipshared/9a25/hdl" "+incdir+../../../../../../../AMDDesignTools/2025.2/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2025.2/Vivado/data/xilinx_vip/include" -l xilinx_vip -l xpm -l microblaze_v11_0_16 -l microblaze_riscv_v1_0_7 -l xil_defaultlib -l axi_datamover_v5_1_37 -l axi_sg_v4_1_21 -l axi_dma_v7_1_37 -l proc_sys_reset_v5_0_17 -l smartconnect_v1_0 -l axi_infrastructure_v1_1_0 -l axi_register_slice_v2_1_36 -l axi_vip_v1_1_22 -l lmb_v10_v3_0_16 -l lmb_bram_if_cntlr_v4_0_27 -l blk_mem_gen_v8_4_12 -l axis_infrastructure_v1_1_1 -l axis_register_slice_v1_1_35 -l axis_dwidth_converter_v1_1_34 -l axis_switch_v1_1_35 -l axi_lite_ipif_v3_0_4 -l mdm_riscv_v1_0_7 -l axi_bram_ctrl_v4_1_13 -l processing_system7_vip_v1_0_24 -l axi_uartlite_v2_0_39 \
"../../../bd/design_1/sim/design_1.v" \

vlog -work xil_defaultlib \
"glbl.v"

