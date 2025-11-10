class spi_agent extends uvm_agent;
    `uvm_component_utils(spi_agent)

    spi_sequencer spi_sqncr;
    spi_driver    spi_drv;
    spi_monitor   spi_mntr;
    spi_agent_config spi_agnt_config;
    bit lpbk;
    spi_sequence_item lpbk_item;
    
    virtual spi_interface vif;    

    function new(string name = "spi_agent", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"spi_agent is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"spi_agent build phase started..",UVM_DEBUG)        
        spi_sqncr = spi_sequencer::type_id::create("spi_sqncr", this);
        if(!uvm_config_db#(spi_agent_config)::get(this,"","spi_agnt_config",spi_agnt_config))
            `uvm_fatal("spi_agent"," spi agent config is not got yet")
        if(spi_agnt_config.is_active == UVM_ACTIVE) 
            spi_drv = spi_driver::type_id::create("spi_drv", this);
        spi_mntr = spi_monitor::type_id::create("spi_mntr", this);

        if(!uvm_config_db#(virtual spi_interface)::get(this,"","vif",vif)) 
            `uvm_fatal("spi_agent","virtual interface is not got yet")
        lpbk_item = spi_sequence_item::type_id::create("lpbk_item");
        `uvm_info(get_type_name(),"spi_agent build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"spi_agent connect phase started..",UVM_DEBUG)   
        spi_drv.seq_item_port.connect(spi_sqncr.seq_item_export);
         spi_mntr.lpbk_item = lpbk_item ;
         spi_drv.lpbk_item = lpbk_item ;
        spi_drv.vif = vif;
        spi_mntr.vif = vif;        
        `uvm_info(get_type_name(),"spi_agent connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"spi_agent run phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_agent run phase ended..",UVM_DEBUG)
    endtask
endclass



