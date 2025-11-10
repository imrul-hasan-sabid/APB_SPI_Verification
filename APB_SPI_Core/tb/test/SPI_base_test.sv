
class SPI_base_test extends uvm_test;
    `uvm_component_utils(SPI_base_test)

    spi_environment env;
    environment_config env_config;
    SpiRegisterBlock_type spi_reg_blk;
  
    SPI_reset_virtual_sequence SPI_reset_vs;
    SPI_character_length_test_virtual_sequence SPI_character_length_vs;
    SPI_LSB_test_virtual_sequence SPI_LSB_vs;
    SPI_MSB_test_virtual_sequence SPI_MSB_vs;
    SPI_Mode1_test_virtual_sequence SPI_Mode1_vs;
    SPI_Mode2_test_virtual_sequence SPI_Mode2_vs;
    SPI_single_write_go_bsy_test_virtual_sequence SPI_single_write_go_bsy_vs;
    SPI_Tx_Rx_NEG_test_virtual_sequence SPI_Tx_Rx_NEG_vs;
    SPI_interrupt_enable_test_virtual_sequence SPI_interrupt_enable_vs;
    SPI_interrupt_disable_test_virtual_sequence SPI_interrupt_disable_vs;
    SPI_automatic_slave_select_test_virtual_sequence SPI_automatic_slave_select_vs;
    SPI_manual_slave_select_test_virtual_sequence SPI_manual_slave_select_vs;
    SPI_clock_high_freq_test_virtual_sequence SPI_clock_high_freq_vs;
    SPI_slave_select_test_virtual_sequence SPI_slave_select_vs;
    SPI_loopback_test_virtual_sequence SPI_loopback_vs;
    SPI_On_the_fly_Tx_register_test_virtual_sequence On_the_fly_Tx_chng;
    SPI_On_the_fly_GO_BSY_change_test_virtual_sequence On_the_fly_go_bsy_chng;
    SPI_On_the_fly_Tx_Rx_NEG_change_test_virtual_sequence On_the_fly_Tx_Rx_NEG_chng;
    SPI_On_the_fly_LSB_change_test_virtual_sequence On_the_fly_LSB_chng;
    SPI_On_the_fly_IE_change_test_virtual_sequence On_the_fly_IE_chng;
    SPI_On_the_fly_ASS_change_test_virtual_sequence On_the_fly_ASS_chng;
    SPI_On_the_fly_DIVIDER_change_test_virtual_sequence On_the_fly_DIVIDER_chng;
    SPI_On_the_fly_SS_change_test_virtual_sequence On_the_fly_SS_chng;
    SPI_randomization_test_virtual_sequence SPI_random_vs;
    SPI_combination_test_virtual_sequence SPI_comb_vs;

    function new(string name = "SPI_base_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_base_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_base_test build phase started..",UVM_DEBUG)
        env = spi_environment::type_id::create("env",this);
        env_config = environment_config::type_id::create("env_config");
        env_config.has_scoreboard = 1;
        uvm_config_db#(environment_config)::set(this,"env","env_config",env_config);
        
        spi_reg_blk = SpiRegisterBlock_type::type_id::create("spi_reg_blk");
        spi_reg_blk.build();
        uvm_config_db#(SpiRegisterBlock_type)::set(this,"*","spi_reg_blk",spi_reg_blk);

        `uvm_info(get_type_name(),"SPI_base_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_base_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_base_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_base_test run phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_base_test run phase ended..",UVM_DEBUG)
    endtask

    task reset();
        reset_sequence reset_seq = reset_sequence::type_id::create("reset_seq");
        reset_seq.start(env.apb_agnt.apb_sqncr);
    endtask 

    task SPI_reset_test_task();
        SPI_reset_vs = SPI_reset_virtual_sequence::type_id::create("SPI_reset_vs");
        SPI_reset_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_reset_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_reset_vs.reg_blk = spi_reg_blk;
        SPI_reset_vs.start(null);
    endtask

    task SPI_character_length_test_task(int rpt_count=1);
        SPI_character_length_vs = SPI_character_length_test_virtual_sequence::type_id::create("SPI_Character_length_vs");
        SPI_character_length_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_character_length_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_character_length_vs.reg_blk = spi_reg_blk;
        SPI_character_length_vs.rpt_count = rpt_count;
        SPI_character_length_vs.start(null);
    endtask

    task SPI_LSB_test_task(int rpt_count=1);
        SPI_LSB_vs = SPI_LSB_test_virtual_sequence::type_id::create("SPI_LSB_vs");
        SPI_LSB_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_LSB_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_LSB_vs.reg_blk = spi_reg_blk;
        SPI_LSB_vs.rpt_count = rpt_count;
        SPI_LSB_vs.start(null);
    endtask

    task SPI_MSB_test_task(int rpt_count=1);
        SPI_MSB_vs = SPI_MSB_test_virtual_sequence::type_id::create("SPI_MSB_vs");
        SPI_MSB_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_MSB_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_MSB_vs.reg_blk = spi_reg_blk;
        SPI_MSB_vs.rpt_count = rpt_count;
        SPI_MSB_vs.start(null);
    endtask

    task SPI_Mode1_test_task(int rpt_count=1);
        SPI_Mode1_vs = SPI_Mode1_test_virtual_sequence::type_id::create("SPI_Mode1_vs");
        SPI_Mode1_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_Mode1_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_Mode1_vs.reg_blk = spi_reg_blk;
        SPI_Mode1_vs.rpt_count = rpt_count;
        SPI_Mode1_vs.start(null);
    endtask

    task SPI_Mode2_test_task(int rpt_count=1);
        SPI_Mode2_vs = SPI_Mode2_test_virtual_sequence::type_id::create("SPI_Mode2_vs");
        SPI_Mode2_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_Mode2_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_Mode2_vs.reg_blk = spi_reg_blk;
        SPI_Mode2_vs.rpt_count = rpt_count;
        SPI_Mode2_vs.start(null);
    endtask

    task SPI_single_write_go_bsy_test_task(int rpt_count=1);
        SPI_single_write_go_bsy_vs = SPI_single_write_go_bsy_test_virtual_sequence::type_id::create("SPI_single_write_go_bsy_vs");
        SPI_single_write_go_bsy_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_single_write_go_bsy_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_single_write_go_bsy_vs.reg_blk = spi_reg_blk;
        SPI_single_write_go_bsy_vs.rpt_count = rpt_count;
        SPI_single_write_go_bsy_vs.start(null);
    endtask

    task SPI_Tx_Rx_NEG_test_task(int rpt_count=1);
        SPI_Tx_Rx_NEG_vs = SPI_Tx_Rx_NEG_test_virtual_sequence::type_id::create("SPI_Tx_Rx_NEG_vs");
        SPI_Tx_Rx_NEG_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_Tx_Rx_NEG_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_Tx_Rx_NEG_vs.reg_blk = spi_reg_blk;
        SPI_Tx_Rx_NEG_vs.rpt_count = rpt_count;
        SPI_Tx_Rx_NEG_vs.start(null);
    endtask

    task SPI_interrupt_enable_test_task(int rpt_count=1);
        SPI_interrupt_enable_vs = SPI_interrupt_enable_test_virtual_sequence::type_id::create("SPI_interrupt_enable_vs");
        SPI_interrupt_enable_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_interrupt_enable_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_interrupt_enable_vs.reg_blk = spi_reg_blk;
        SPI_interrupt_enable_vs.rpt_count = rpt_count;
        SPI_interrupt_enable_vs.start(null);
    endtask

    task SPI_interrupt_disable_test_task(int rpt_count=1);
        SPI_interrupt_disable_vs = SPI_interrupt_disableAPB_I2C_master_basic_virtual_sequence_test_virtual_sequence::type_id::create("SPI_interrupt_disable_vs");
        SPI_interrupt_disable_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_interrupt_disable_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_interrupt_disable_vs.reg_blk = spi_reg_blk;
        SPI_interrupt_disable_vs.rpt_count = rpt_count;
        SPI_interrupt_disable_vs.start(null);
    endtask

    task SPI_automatic_slave_select_test_task(int rpt_count=1);
        SPI_automatic_slave_select_vs = SPI_automatic_slave_select_test_virtual_sequence::type_id::create("SPI_automatic_slave_select_vs");
        SPI_automatic_slave_select_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_automatic_slave_select_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_automatic_slave_select_vs.reg_blk = spi_reg_blk;
        SPI_automatic_slave_select_vs.rpt_count = rpt_count;
        SPI_automatic_slave_select_vs.start(null);
    endtask

    task SPI_manual_slave_select_test_task(int rpt_count=1);
        SPI_manual_slave_select_vs = SPI_manual_slave_select_test_virtual_sequence::type_id::create("SPI_manual_slave_select_vs");
        SPI_manual_slave_select_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_manual_slave_select_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_manual_slave_select_vs.reg_blk = spi_reg_blk;
        SPI_manual_slave_select_vs.rpt_count = rpt_count;
        SPI_manual_slave_select_vs.start(null);
    endtask

    task SPI_clock_high_freq_test_task(int rpt_count=1);
        SPI_clock_high_freq_vs = SPI_clock_high_freq_test_virtual_sequence::type_id::create("SPI_clock_high_freq_vs");
        SPI_clock_high_freq_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_clock_high_freq_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_clock_high_freq_vs.reg_blk = spi_reg_blk;
        SPI_clock_high_freq_vs.rpt_count = rpt_count;
        SPI_clock_high_freq_vs.start(null);
    endtask

    task SPI_slave_select_test_task(int rpt_count=1);
        SPI_slave_select_vs = SPI_slave_select_test_virtual_sequence::type_id::create("SPI_slave_select_vs");
        SPI_slave_select_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_slave_select_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_slave_select_vs.reg_blk = spi_reg_blk;
        SPI_slave_select_vs.rpt_count = rpt_count;
        SPI_slave_select_vs.start(null);
    endtask

    task SPI_loopback_test_task(int rpt_count=1);
        SPI_loopback_vs = SPI_loopback_test_virtual_sequence::type_id::create("SPI_loopback_vs");
        SPI_loopback_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_loopback_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_loopback_vs.reg_blk = spi_reg_blk;
        SPI_loopback_vs.rpt_count = rpt_count;
        SPI_loopback_vs.start(null);
    endtask

    task SPI_On_the_fly_Tx_register_test_task(int rpt_count=1);
        On_the_fly_Tx_chng = SPI_On_the_fly_Tx_register_test_virtual_sequence::type_id::create("On_the_fly_Tx_chng");
        On_the_fly_Tx_chng.apb_sqncr = env.apb_agnt.apb_sqncr;
        On_the_fly_Tx_chng.spi_sqncr = env.spi_agnt.spi_sqncr;
        On_the_fly_Tx_chng.reg_blk = spi_reg_blk;
        On_the_fly_Tx_chng.rpt_count = rpt_count;
        On_the_fly_Tx_chng.start(null);
    endtask

    task SPI_On_the_fly_GO_BSY_change_test_task(int rpt_count=1);
        On_the_fly_go_bsy_chng = SPI_On_the_fly_GO_BSY_change_test_virtual_sequence::type_id::create("On_the_fly_go_bsy_chng");
        On_the_fly_go_bsy_chng.apb_sqncr = env.apb_agnt.apb_sqncr;
        On_the_fly_go_bsy_chng.spi_sqncr = env.spi_agnt.spi_sqncr;
        On_the_fly_go_bsy_chng.reg_blk = spi_reg_blk;
        On_the_fly_go_bsy_chng.rpt_count = rpt_count;
        On_the_fly_go_bsy_chng.start(null);
    endtask

    task SPI_On_the_fly_Tx_Rx_NEG_change_test_task(int rpt_count=1);
        On_the_fly_Tx_Rx_NEG_chng = SPI_On_the_fly_Tx_Rx_NEG_change_test_virtual_sequence::type_id::create("On_the_fly_Tx_Rx_NEG_chng");
        On_the_fly_Tx_Rx_NEG_chng.apb_sqncr = env.apb_agnt.apb_sqncr;
        On_the_fly_Tx_Rx_NEG_chng.spi_sqncr = env.spi_agnt.spi_sqncr;
        On_the_fly_Tx_Rx_NEG_chng.reg_blk = spi_reg_blk;
        On_the_fly_Tx_Rx_NEG_chng.rpt_count = rpt_count;
        On_the_fly_Tx_Rx_NEG_chng.start(null);
    endtask

    task SPI_On_the_fly_LSB_change_test_task(int rpt_count=1);
        On_the_fly_LSB_chng = SPI_On_the_fly_LSB_change_test_virtual_sequence::type_id::create("On_the_fly_LSB_chng");
        On_the_fly_LSB_chng.apb_sqncr = env.apb_agnt.apb_sqncr;
        On_the_fly_LSB_chng.spi_sqncr = env.spi_agnt.spi_sqncr;
        On_the_fly_LSB_chng.reg_blk = spi_reg_blk;
        On_the_fly_LSB_chng.rpt_count = rpt_count;
        On_the_fly_LSB_chng.start(null);
    endtask

    task SPI_On_the_fly_IE_change_test_task(int rpt_count=1);
        On_the_fly_IE_chng = SPI_On_the_fly_IE_change_test_virtual_sequence::type_id::create("On_the_fly_IE_chng");
        On_the_fly_IE_chng.apb_sqncr = env.apb_agnt.apb_sqncr;
        On_the_fly_IE_chng.spi_sqncr = env.spi_agnt.spi_sqncr;
        On_the_fly_IE_chng.reg_blk = spi_reg_blk;
        On_the_fly_IE_chng.rpt_count = rpt_count;
        On_the_fly_IE_chng.start(null);
    endtask

    task SPI_On_the_fly_ASS_change_test_task(int rpt_count=1);
        On_the_fly_ASS_chng = SPI_On_the_fly_ASS_change_test_virtual_sequence::type_id::create("On_the_fly_ASS_chng");
        On_the_fly_ASS_chng.apb_sqncr = env.apb_agnt.apb_sqncr;
        On_the_fly_ASS_chng.spi_sqncr = env.spi_agnt.spi_sqncr;
        On_the_fly_ASS_chng.reg_blk = spi_reg_blk;
        On_the_fly_ASS_chng.rpt_count = rpt_count;
        On_the_fly_ASS_chng.start(null);
    endtask    

    task SPI_On_the_fly_DIVIDER_change_test_task(int rpt_count=1);
        On_the_fly_DIVIDER_chng = SPI_On_the_fly_DIVIDER_change_test_virtual_sequence::type_id::create("On_the_fly_DIVIDER_chng");
        On_the_fly_DIVIDER_chng.apb_sqncr = env.apb_agnt.apb_sqncr;
        On_the_fly_DIVIDER_chng.spi_sqncr = env.spi_agnt.spi_sqncr;
        On_the_fly_DIVIDER_chng.reg_blk = spi_reg_blk;
        On_the_fly_DIVIDER_chng.rpt_count = rpt_count;
        On_the_fly_DIVIDER_chng.start(null);
    endtask 

    task SPI_On_the_fly_SS_change_test_task(int rpt_count=1);
        On_the_fly_SS_chng = SPI_On_the_fly_SS_change_test_virtual_sequence::type_id::create("On_the_fly_SS_chng");
        On_the_fly_SS_chng.apb_sqncr = env.apb_agnt.apb_sqncr;
        On_the_fly_SS_chng.spi_sqncr = env.spi_agnt.spi_sqncr;
        On_the_fly_SS_chng.reg_blk = spi_reg_blk;
        On_the_fly_SS_chng.rpt_count = rpt_count;
        On_the_fly_SS_chng.start(null);
    endtask

    task SPI_randomization_test_task(int rpt_count=1);
        SPI_random_vs = SPI_randomization_test_virtual_sequence::type_id::create("SPI_random_vs");
        SPI_random_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_random_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_random_vs.reg_blk = spi_reg_blk;
        SPI_random_vs.rpt_count = rpt_count;
        SPI_random_vs.start(null);
    endtask

    task SPI_combination_test_task(int rpt_count=1);
        SPI_comb_vs = SPI_combination_test_virtual_sequence::type_id::create("SPI_comb_vs");
        SPI_comb_vs.apb_sqncr = env.apb_agnt.apb_sqncr;
        SPI_comb_vs.spi_sqncr = env.spi_agnt.spi_sqncr;
        SPI_comb_vs.reg_blk = spi_reg_blk;
        SPI_comb_vs.rpt_count = rpt_count;
        SPI_comb_vs.start(null);
    endtask  
  
endclass


class SPI_reset_test extends SPI_base_test;
    `uvm_component_utils(SPI_reset_test)

    function new(string name = "SPI_reset_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_reset_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_reset_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_reset_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_reset_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_reset_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_reset_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_reset_test_task(); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_reset_test run phase ended..",UVM_DEBUG)
    endtask
    
endclass

class SPI_character_length_test extends SPI_base_test;
    `uvm_component_utils(SPI_character_length_test)

    function new(string name = "SPI_character_length_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_character_length_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_character_length_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_character_length_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_character_length_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_character_length_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_character_length_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_character_length_test_task(1); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_character_length_test run phase ended..",UVM_DEBUG)
    endtask
    
endclass


class SPI_LSB_test extends SPI_base_test;
    `uvm_component_utils(SPI_LSB_test)

    function new(string name = "SPI_LSB_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_LSB_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_LSB_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_LSB_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_LSB_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_LSB_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_LSB_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_LSB_test_task(100); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_LSB_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_MSB_test extends SPI_base_test;
    `uvm_component_utils(SPI_MSB_test)

    function new(string name = "SPI_MSB_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_MSB_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_MSB_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_MSB_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_MSB_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_MSB_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_MSB_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_MSB_test_task(200); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_MSB_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_Mode1_test extends SPI_base_test;
    `uvm_component_utils(SPI_Mode1_test)

    function new(string name = "SPI_Mode1_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_Mode1_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_Mode1_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_Mode1_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_Mode1_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_Mode1_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_Mode1_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_Mode1_test_task(100); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_Mode1_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_Mode2_test extends SPI_base_test;
    `uvm_component_utils(SPI_Mode2_test)

    function new(string name = "SPI_Mode2_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_Mode2_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_Mode2_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_Mode2_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_Mode2_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_Mode2_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_Mode2_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_Mode2_test_task(1000); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_Mode2_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_single_write_go_bsy_test extends SPI_base_test;
    `uvm_component_utils(SPI_single_write_go_bsy_test)

    function new(string name = "SPI_single_write_go_bsy_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_single_write_go_bsy_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_single_write_go_bsy_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_single_write_go_bsy_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_single_write_go_bsy_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_single_write_go_bsy_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_single_write_go_bsy_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_single_write_go_bsy_test_task(5); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_single_write_go_bsy_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_Tx_Rx_NEG_test extends SPI_base_test;
    `uvm_component_utils(SPI_Tx_Rx_NEG_test)

    function new(string name = "SPI_Tx_Rx_NEG_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_Tx_Rx_NEG_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_Tx_Rx_NEG_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_Tx_Rx_NEG_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_Tx_Rx_NEG_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_Tx_Rx_NEG_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_Tx_Rx_NEG_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_Tx_Rx_NEG_test_task(5); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_Tx_Rx_NEG_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_interrupt_enable_test extends SPI_base_test;
    `uvm_component_utils(SPI_interrupt_enable_test)

    function new(string name = "SPI_interrupt_enable_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_interrupt_enable_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_interrupt_enable_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_interrupt_enable_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_interrupt_enable_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_interrupt_enable_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_interrupt_enable_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_interrupt_enable_test_task(1000); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_interrupt_enable_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_interrupt_disable_test extends SPI_base_test;
    `uvm_component_utils(SPI_interrupt_disable_test)

    function new(string name = "SPI_interrupt_disable_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_interrupt_disable_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_interrupt_disable_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_interrupt_disable_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_interrupt_disable_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_interrupt_disable_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_interrupt_disable_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_interrupt_disable_test_task(1000); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_interrupt_disable_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_automatic_slave_select_test extends SPI_base_test;
    `uvm_component_utils(SPI_automatic_slave_select_test)

    function new(string name = "SPI_automatic_slave_select_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_automatic_slave_select_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_automatic_slave_select_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_automatic_slave_select_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_automatic_slave_select_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_automatic_slave_select_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_automatic_slave_select_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_automatic_slave_select_test_task(1000); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_automatic_slave_select_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_manual_slave_select_test extends SPI_base_test;
    `uvm_component_utils(SPI_manual_slave_select_test)

    function new(string name = "SPI_manual_slave_select_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_manual_slave_select_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_manual_slave_select_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_manual_slave_select_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_manual_slave_select_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_manual_slave_select_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_manual_slave_select_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_manual_slave_select_test_task(100); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_manual_slave_select_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_clock_high_freq_test extends SPI_base_test;
    `uvm_component_utils(SPI_clock_high_freq_test)

    function new(string name = "SPI_clock_high_freq_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_clock_high_freq_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_clock_high_freq_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_clock_high_freq_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_clock_high_freq_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_clock_high_freq_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_clock_high_freq_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_clock_high_freq_test_task(1); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_clock_high_freq_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_slave_select_test extends SPI_base_test;
    `uvm_component_utils(SPI_slave_select_test)

    function new(string name = "SPI_slave_select_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_slave_select_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_slave_select_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_slave_select_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_slave_select_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_slave_select_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_slave_select_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_slave_select_test_task(10); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_slave_select_test run phase ended..",UVM_DEBUG)
    endtask
endclass

class SPI_loopback_test extends SPI_base_test;
    `uvm_component_utils(SPI_loopback_test)

    function new(string name = "SPI_loopback_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_loopback_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_loopback_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_loopback_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_loopback_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_loopback_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_loopback_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_loopback_test_task(1000); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_loopback_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_On_the_fly_Tx_register_test extends SPI_base_test;
    `uvm_component_utils(SPI_On_the_fly_Tx_register_test)

    function new(string name = "SPI_On_the_fly_Tx_register_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_register_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_register_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_register_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_register_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_register_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_register_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_On_the_fly_Tx_register_test_task(100); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_register_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_On_the_fly_GO_BSY_change_test extends SPI_base_test;
    `uvm_component_utils(SPI_On_the_fly_GO_BSY_change_test)

    function new(string name = "SPI_On_the_fly_GO_BSY_change_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_On_the_fly_GO_BSY_change_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_GO_BSY_change_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_On_the_fly_GO_BSY_change_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_GO_BSY_change_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_On_the_fly_GO_BSY_change_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_GO_BSY_change_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_On_the_fly_GO_BSY_change_test_task(100); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_On_the_fly_GO_BSY_change_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_On_the_fly_Tx_Rx_NEG_change_test extends SPI_base_test;
    `uvm_component_utils(SPI_On_the_fly_Tx_Rx_NEG_change_test)

    function new(string name = "SPI_On_the_fly_Tx_Rx_NEG_change_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_Rx_NEG_change_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_Rx_NEG_change_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_Rx_NEG_change_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_Rx_NEG_change_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_Rx_NEG_change_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_Rx_NEG_change_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_On_the_fly_Tx_Rx_NEG_change_test_task(10); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_On_the_fly_Tx_Rx_NEG_change_test run phase ended..",UVM_DEBUG)
    endtask
endclass

class SPI_On_the_fly_LSB_change_test extends SPI_base_test;
    `uvm_component_utils(SPI_On_the_fly_LSB_change_test)

    function new(string name = "SPI_On_the_fly_LSB_change_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_On_the_fly_LSB_change_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_LSB_change_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_On_the_fly_LSB_change_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_LSB_change_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_On_the_fly_LSB_change_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_LSB_change_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_On_the_fly_LSB_change_test_task(10); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_On_the_fly_LSB_change_test run phase ended..",UVM_DEBUG)
    endtask
endclass

class SPI_On_the_fly_IE_change_test extends SPI_base_test;
    `uvm_component_utils(SPI_On_the_fly_IE_change_test)

    function new(string name = "SPI_On_the_fly_IE_change_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_On_the_fly_IE_change_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_IE_change_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_On_the_fly_IE_change_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_IE_change_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_On_the_fly_IE_change_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_IE_change_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_On_the_fly_IE_change_test_task(10); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_On_the_fly_IE_change_test run phase ended..",UVM_DEBUG)
    endtask
endclass



class SPI_On_the_fly_ASS_change_test extends SPI_base_test;
    `uvm_component_utils(SPI_On_the_fly_ASS_change_test)

    function new(string name = "SPI_On_the_fly_ASS_change_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_On_the_fly_ASS_change_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_ASS_change_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_On_the_fly_ASS_change_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_ASS_change_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_On_the_fly_ASS_change_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_ASS_change_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_On_the_fly_ASS_change_test_task(10); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_On_the_fly_ASS_change_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_On_the_fly_DIVIDER_change_test extends SPI_base_test;
    `uvm_component_utils(SPI_On_the_fly_DIVIDER_change_test)

    function new(string name = "SPI_On_the_fly_DIVIDER_change_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_On_the_fly_DIVIDER_change_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_DIVIDER_change_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_On_the_fly_DIVIDER_change_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_DIVIDER_change_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_On_the_fly_DIVIDER_change_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_DIVIDER_change_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_On_the_fly_DIVIDER_change_test_task(10); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_On_the_fly_DIVIDER_change_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_On_the_fly_SS_change_test extends SPI_base_test;
    `uvm_component_utils(SPI_On_the_fly_SS_change_test)

    function new(string name = "SPI_On_the_fly_SS_change_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_On_the_fly_SS_change_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_SS_change_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_On_the_fly_SS_change_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_SS_change_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_On_the_fly_SS_change_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_On_the_fly_SS_change_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_On_the_fly_SS_change_test_task(10); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_On_the_fly_SS_change_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_randomization_test extends SPI_base_test;
    `uvm_component_utils(SPI_randomization_test)

    function new(string name = "SPI_randomization_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_randomization_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_randomization_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_randomization_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_randomization_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_randomization_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_randomization_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
        SPI_randomization_test_task(50000); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_randomization_test run phase ended..",UVM_DEBUG)
    endtask
endclass


class SPI_combination_test extends SPI_base_test;
    `uvm_component_utils(SPI_combination_test)

    function new(string name = "SPI_combination_test", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"SPI_combination_test is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"SPI_combination_test build phase started..",UVM_DEBUG)     
        `uvm_info(get_type_name(),"SPI_combination_test build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"SPI_combination_test connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"SPI_combination_test connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"SPI_combination_test run phase started..",UVM_DEBUG) 
        phase.raise_objection(this);
     	SPI_combination_test_task(1); 
        phase.drop_objection(this);
        `uvm_info(get_type_name(),"SPI_combination_test run phase ended..",UVM_DEBUG)
    endtask
endclass

