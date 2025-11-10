class spi_environment extends uvm_env;
    `uvm_component_utils(spi_environment)
    
    spi_predictor  pdtr;
    spi_scoreboard scb;

    apb_agent apb_agnt;
    spi_agent spi_agnt;
    
    environment_config env_config;
    apb_agent_config apb_agnt_config;
    spi_agent_config spi_agnt_config;
    uvm_reg_predictor#(apb_sequence_item) spi_reg_pdtr; 
    SpiRegisterBlock_type spi_reg_blk;
    

    function new(string name = "spi_environment", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"spi_environment is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"spi_environment build phase started..",UVM_DEBUG)        
        //pdtr = spi_predictor::type_id::create("pdtr", this);
        if(!uvm_config_db#(environment_config)::get(this,"","env_config",env_config))
            `uvm_fatal("environment","environment config is not got yet")
        if(env_config.has_scoreboard) scb  = spi_scoreboard::type_id::create("scb", this);
        apb_agnt = apb_agent::type_id::create("apb_agnt", this);
        spi_agnt = spi_agent::type_id::create("spi_agnt", this);

        apb_agnt_config = apb_agent_config::type_id::create("apb_agnt_config");
        apb_agnt_config.is_active = UVM_ACTIVE;
        uvm_config_db#(apb_agent_config)::set(this,"apb_agnt","apb_agnt_config",apb_agnt_config);

        spi_agnt_config = spi_agent_config::type_id::create("spi_agnt_config");
        spi_agnt_config.is_active = UVM_ACTIVE;
        uvm_config_db#(spi_agent_config)::set(this,"spi_agnt","spi_agnt_config",spi_agnt_config);
        spi_reg_pdtr = uvm_reg_predictor#(apb_sequence_item)::type_id::create("spi_reg_pdtr", this);
        if(!uvm_config_db#(SpiRegisterBlock_type)::get(this,"","spi_reg_blk",spi_reg_blk))
            `uvm_fatal("environment"," Reg model is not got yet")  

        `uvm_info(get_type_name(),"spi_environment build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"spi_environment connect phase started..",UVM_DEBUG) 
            spi_reg_pdtr.map = spi_reg_blk.default_map;
            spi_reg_pdtr.adapter = apb_agnt.spi_adptr;
            spi_reg_blk.default_map.set_sequencer( .sequencer(apb_agnt.apb_sqncr),
                                                   .adapter(apb_agnt.spi_adptr));            
            spi_reg_blk.default_map.set_auto_predict( .on(0) );    

            scb.reg_blk = spi_reg_blk;

            apb_agnt.apb_mntr.spi_reg_blk = spi_reg_blk;
            apb_agnt.apb_mntr.apb_mnt2pdtr_port.connect(spi_reg_pdtr.bus_in);
            apb_agnt.apb_mntr.apb_mnt2scb_port.connect(scb.apb_mnt2scb_imp);

            spi_agnt.spi_mntr.spi_reg_blk = spi_reg_blk;
            spi_agnt.spi_mntr.spi_mnt2scb_port.connect(scb.spi_mnt2scb_imp);
        `uvm_info(get_type_name(),"spi_environment connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"spi_environment run phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_environment run phase ended..",UVM_DEBUG)
    endtask
endclass

