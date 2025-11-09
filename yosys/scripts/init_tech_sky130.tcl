# ----------------------------------------------------------------------
#  Sky130 Technology Initialization Script
#  Author: Ivan Vera
#  Description: Sets up technology libraries for synthesis with Yosys.
#  Date: 09.11.2025
# ----------------------------------------------------------------------

puts "0. Executing init_tech"

set pdk_dir "/fosic/designs/croc/.ciel/sky130A"
set sram_macros "/fosic/designs/croc/MicroCredential/sram22_sky130_macros"

set pdk_cells_lib ${pdk_dir}/libs.ref/sky130_fd_sc_hd/lib
set pdk_sram_lib  ${sram_macros}/sram22_256x64m4w8
set pdk_io_lib    ${pdk_dir}/libs.ref/sky130_fd_io/lib


set tech_cells [list "$pdk_cells_lib/sky130_fd_sc_hd__tt_025C_1v80.lib"]
set tech_macros [glob -directory $pdk_sram_lib *sram22_256x64m4w8_tt_025C_1v80.lib]
lappend tech_macros "$pdk_io_lib/sky130_fd_io__top_gpiov2_tt_tt_025C_1v80_3v30.lib"

# for hilomap
set tech_cell_tiehi {sky130_fd_sc_hd__conb_1 L_HI}
set tech_cell_tielo {sky130_fd_sc_hd__conb_1 L_LO}

# pre-formated for easier use in yosys commands
# all liberty files
set lib_list [concat [split $tech_cells] [split $tech_macros] ]
set liberty_args_list [lmap lib $lib_list {concat "-liberty" $lib}]
set liberty_args [concat {*}$liberty_args_list]
# only the standard cells
set tech_cells_args_list [lmap lib $tech_cells {concat "-liberty" $lib}]
set tech_cells_args [concat {*}$tech_cells_args_list]

# read library files
foreach file $lib_list {
	yosys read_liberty -lib "$file"
}