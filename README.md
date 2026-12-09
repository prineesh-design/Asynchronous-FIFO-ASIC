# Asynchronous FIFO - RTL to Signoff ASIC Flow (Synopsys 32nm)

Dual-clock asynchronous FIFO (`wr_clk` / `rd_clk`) implemented from RTL to signoff STA using Synopsys EDA tools on SAED 32nm technology.

## Architecture & Flow
- **RTL:** Verilog HDL with Gray-code pointers and 2-FF CDC synchronizers (`01_rtl/`)
- **Lint:** Synopsys SpyGlass (`U-2023.03-SP2`) - 0 Fatal, 0 Error (`03_lint_spyglass/`)
- **Synthesis:** Synopsys Design Compiler (`V-2023.12-SP5`) - 378 leaf cells (`04_synthesis_reports/`)
- **Physical Design:** Synopsys ICC2 (`U-2022.12-SP3`), SAED 32nm (`05_physical_design_reports/`)
- **Signoff STA:** Synopsys PrimeTime (`T-2022.03-SP2`) (`06_signoff_sta_reports/`)

## Verified Results (From Reports)
- **Utilization:** 81.55% (`1701.24 / 2086.01` area)
- **Routing:** 442 nets routed, 0 open nets, 0 routing DRC violations
- **PrimeTime Setup Slack:** `rd_clk` +4.90 ns, `wr_clk` +6.01 ns (0 violating paths)
- **PrimeTime Hold Slack:** `rd_clk` +0.28 ns, `wr_clk` +0.27 ns (0 violating paths)
