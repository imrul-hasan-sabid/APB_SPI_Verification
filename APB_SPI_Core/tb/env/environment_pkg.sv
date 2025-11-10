package environment_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    
    import apb_agent_pkg::*;
    import spi_agent_pkg::*;
    import spi_reg_pkg::*;

    `include "environment_config.sv"
    `include "spi_scoreboard.sv"
    `include "spi_predictor.sv"
    `include "spi_environment.sv"

endpackage
