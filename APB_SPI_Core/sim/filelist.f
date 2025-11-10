
// Including the RTL directory
+incdir+../rtl/
../rtl/rtl_filelist.sv

// Including the interface
../tb/test/spi_interface.sv

// Including RAL model
+incdir+../RAL/
../RAL/spi_reg_block_mod.sv

//including the abp_agent files
+incdir+../tb/agent/apb_agent/
../tb/agent/apb_agent/apb_agent_pkg.sv

//including the spi_agent files
+incdir+../tb/agent/spi_agent/
../tb/agent/spi_agent/spi_agent_pkg.sv

//including the environment files
+incdir+../tb/env/
../tb/env/environment_pkg.sv

//including the seqlib files files
+incdir+../tb/seqlib/
../tb/seqlib/seqlib_pkg.sv

//including the test files
+incdir+../tb/test/
../tb/test/test_pkg.sv

// Including the tb_top files
../tb/tb_top/tb_top_spi_core.sv
