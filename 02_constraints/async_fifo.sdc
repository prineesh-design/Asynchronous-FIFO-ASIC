################################################################################
#
# Design name:  signoff_clean
#
# Created by icc2 write_sdc on Mon Dec  7 01:32:04 2026
#
################################################################################

set sdc_version 2.1
set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 1e-06
# power_unit              : 1e-12
################################################################################


# Mode: default
# Corner: default
# Scenario: default

# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 4
create_clock -name wr_clk -period 10 -waveform {0 5} [get_ports {wr_clk}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 5
create_clock -name rd_clk -period 8 -waveform {0 4} [get_ports {rd_clk}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 20
set_clock_groups -name wr_clk_1 -asynchronous -group [get_clocks {wr_clk}] \
    -group [get_clocks {rd_clk}]
set_propagated_clock [get_clocks {wr_clk}]
set_propagated_clock [get_clocks {rd_clk}]
set_load -pin_load 0.1 [get_ports {full}]
set_load -pin_load 0.1 [get_ports {empty}]
set_load -pin_load 0.1 [get_ports {dout[7]}]
set_load -pin_load 0.1 [get_ports {dout[6]}]
set_load -pin_load 0.1 [get_ports {dout[5]}]
set_load -pin_load 0.1 [get_ports {dout[4]}]
set_load -pin_load 0.1 [get_ports {dout[3]}]
set_load -pin_load 0.1 [get_ports {dout[2]}]
set_load -pin_load 0.1 [get_ports {dout[1]}]
set_load -pin_load 0.1 [get_ports {dout[0]}]
# Warning: Libcell power domain derates are skipped!

# Set latency for io paths.
# -origin useful_skew
set_clock_latency -min 0.114918 [get_clocks {wr_clk}]
# -origin useful_skew
set_clock_latency -max 0.12249 [get_clocks {wr_clk}]
# -origin useful_skew
set_clock_latency -min 0.105648 [get_clocks {rd_clk}]
# -origin useful_skew
set_clock_latency -max 0.109558 [get_clocks {rd_clk}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {rd_clk}]
set_propagated_clock  [get_ports {wr_clk}]
set_clock_uncertainty 0.2 [get_clocks {wr_clk}]
set_clock_uncertainty 0.2 [get_clocks {rd_clk}]
set_clock_transition 0.1 [get_clocks {wr_clk}]
set_clock_transition 0.1 [get_clocks {rd_clk}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 39
set_driving_cell -lib_cell IBUFFX2_HVT -library saed32hvt_ss0p95v125c \
    [get_ports {wr_en}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 39
set_driving_cell -lib_cell IBUFFX2_HVT -library saed32hvt_ss0p95v125c \
    [get_ports {rd_en}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 39
set_driving_cell -lib_cell IBUFFX2_HVT -library saed32hvt_ss0p95v125c \
    [get_ports {din[7]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 39
set_driving_cell -lib_cell IBUFFX2_HVT -library saed32hvt_ss0p95v125c \
    [get_ports {din[6]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 39
set_driving_cell -lib_cell IBUFFX2_HVT -library saed32hvt_ss0p95v125c \
    [get_ports {din[5]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 39
set_driving_cell -lib_cell IBUFFX2_HVT -library saed32hvt_ss0p95v125c \
    [get_ports {din[4]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 39
set_driving_cell -lib_cell IBUFFX2_HVT -library saed32hvt_ss0p95v125c \
    [get_ports {din[3]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 39
set_driving_cell -lib_cell IBUFFX2_HVT -library saed32hvt_ss0p95v125c \
    [get_ports {din[2]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 39
set_driving_cell -lib_cell IBUFFX2_HVT -library saed32hvt_ss0p95v125c \
    [get_ports {din[1]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 39
set_driving_cell -lib_cell IBUFFX2_HVT -library saed32hvt_ss0p95v125c \
    [get_ports {din[0]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 26
set_input_delay -clock [get_clocks {wr_clk}] 2 [get_ports {wr_en}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 26
set_input_delay -clock [get_clocks {wr_clk}] 2 [get_ports {rd_en}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 26
set_input_delay -clock [get_clocks {wr_clk}] 2 [get_ports {din[7]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 26
set_input_delay -clock [get_clocks {wr_clk}] 2 [get_ports {din[6]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 26
set_input_delay -clock [get_clocks {wr_clk}] 2 [get_ports {din[5]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 26
set_input_delay -clock [get_clocks {wr_clk}] 2 [get_ports {din[4]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 26
set_input_delay -clock [get_clocks {wr_clk}] 2 [get_ports {din[3]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 26
set_input_delay -clock [get_clocks {wr_clk}] 2 [get_ports {din[2]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 26
set_input_delay -clock [get_clocks {wr_clk}] 2 [get_ports {din[1]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 26
set_input_delay -clock [get_clocks {wr_clk}] 2 [get_ports {din[0]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 31
set_output_delay -clock [get_clocks {rd_clk}] 2 [get_ports {full}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 31
set_output_delay -clock [get_clocks {rd_clk}] 2 [get_ports {empty}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 31
set_output_delay -clock [get_clocks {rd_clk}] 2 [get_ports {dout[7]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 31
set_output_delay -clock [get_clocks {rd_clk}] 2 [get_ports {dout[6]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 31
set_output_delay -clock [get_clocks {rd_clk}] 2 [get_ports {dout[5]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 31
set_output_delay -clock [get_clocks {rd_clk}] 2 [get_ports {dout[4]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 31
set_output_delay -clock [get_clocks {rd_clk}] 2 [get_ports {dout[3]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 31
set_output_delay -clock [get_clocks {rd_clk}] 2 [get_ports {dout[2]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 31
set_output_delay -clock [get_clocks {rd_clk}] 2 [get_ports {dout[1]}]
# /home/PRINEESH/BACKUP/myprojects/ASYNC_FIFO/physical_design/inputs/fifo.sdc, \
#   line 31
set_output_delay -clock [get_clocks {rd_clk}] 2 [get_ports {dout[0]}]
set_max_transition 0.5 [current_design]
set_max_transition 0.1 [get_clocks {wr_clk}] -clock_path
set_max_transition 0.1 [get_clocks {rd_clk}] -clock_path
set_max_capacitance 200 [current_design]
