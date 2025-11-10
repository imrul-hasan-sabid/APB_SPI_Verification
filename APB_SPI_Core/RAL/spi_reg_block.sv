// This file is generated using Cadence iregGen version 15.20.s044 

`ifndef SPI_REG_BLOCK_SV
`define SPI_REG_BLOCK_SV

// Input File: /home/Im220210/Im220210/UVM/SPI_core/RAL/spi_reg_block.xml

// Number of AddrMaps = 1
// Number of RegFiles = 2
// Number of Registers = 7
// Number of Memories = 0


//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class rx0_type extends uvm_reg;

  rand uvm_reg_field Rx;

  virtual function void build();
    Rx = uvm_reg_field::type_id::create("Rx");
    Rx.configure(this, 32, 0, "RW", 0, 0, 0, 1, 1);
    wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  covergroup wr_cg;
    option.per_instance=1;
    Rx : coverpoint Rx.value[31:0];
  endgroup
  covergroup rd_cg;
    option.per_instance=1;
    Rx : coverpoint Rx.value[31:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if(!is_read) wr_cg.sample();
    if(is_read) rd_cg.sample();
  endfunction

  `uvm_register_cb(rx0_type, uvm_reg_cbs) 
  `uvm_set_super_type(rx0_type, uvm_reg)
  `uvm_object_utils(rx0_type)
  function new(input string name="unnamed-rx0_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    wr_cg=new;
    rd_cg=new;
  endfunction : new
endclass : rx0_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class rx1_type extends uvm_reg;

  rand uvm_reg_field Rx;

  virtual function void build();
    Rx = uvm_reg_field::type_id::create("Rx");
    Rx.configure(this, 32, 0, "RW", 0, 0, 0, 1, 1);
    wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  covergroup wr_cg;
    option.per_instance=1;
    Rx : coverpoint Rx.value[31:0];
  endgroup
  covergroup rd_cg;
    option.per_instance=1;
    Rx : coverpoint Rx.value[31:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if(!is_read) wr_cg.sample();
    if(is_read) rd_cg.sample();
  endfunction

  `uvm_register_cb(rx1_type, uvm_reg_cbs) 
  `uvm_set_super_type(rx1_type, uvm_reg)
  `uvm_object_utils(rx1_type)
  function new(input string name="unnamed-rx1_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    wr_cg=new;
    rd_cg=new;
  endfunction : new
endclass : rx1_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class rx2_type extends uvm_reg;

  rand uvm_reg_field Rx;

  virtual function void build();
    Rx = uvm_reg_field::type_id::create("Rx");
    Rx.configure(this, 32, 0, "RW", 0, 0, 0, 1, 1);
    wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  covergroup wr_cg;
    option.per_instance=1;
    Rx : coverpoint Rx.value[31:0];
  endgroup
  covergroup rd_cg;
    option.per_instance=1;
    Rx : coverpoint Rx.value[31:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if(!is_read) wr_cg.sample();
    if(is_read) rd_cg.sample();
  endfunction

  `uvm_register_cb(rx2_type, uvm_reg_cbs) 
  `uvm_set_super_type(rx2_type, uvm_reg)
  `uvm_object_utils(rx2_type)
  function new(input string name="unnamed-rx2_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    wr_cg=new;
    rd_cg=new;
  endfunction : new
endclass : rx2_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class rx3_type extends uvm_reg;

  rand uvm_reg_field Rx;

  virtual function void build();
    Rx = uvm_reg_field::type_id::create("Rx");
    Rx.configure(this, 32, 0, "RW", 0, 0, 0, 1, 1);
    wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  covergroup wr_cg;
    option.per_instance=1;
    Rx : coverpoint Rx.value[31:0];
  endgroup
  covergroup rd_cg;
    option.per_instance=1;
    Rx : coverpoint Rx.value[31:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if(!is_read) wr_cg.sample();
    if(is_read) rd_cg.sample();
  endfunction

  `uvm_register_cb(rx3_type, uvm_reg_cbs) 
  `uvm_set_super_type(rx3_type, uvm_reg)
  `uvm_object_utils(rx3_type)
  function new(input string name="unnamed-rx3_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    wr_cg=new;
    rd_cg=new;
  endfunction : new
endclass : rx3_type

class spi_data_registers_block_type extends uvm_reg_block;

  rand rx0_type rx0;
  rand rx1_type rx1;
  rand rx2_type rx2;
  rand rx3_type rx3;

  virtual function void build();

    // Now create all registers

    rx0 = rx0_type::type_id::create("rx0", , get_full_name());
    rx1 = rx1_type::type_id::create("rx1", , get_full_name());
    rx2 = rx2_type::type_id::create("rx2", , get_full_name());
    rx3 = rx3_type::type_id::create("rx3", , get_full_name());

    // Now build the registers. Set parent and hdl_paths

    rx0.configure(this, null, "");
    rx0.build();
    rx1.configure(this, null, "");
    rx1.build();
    rx2.configure(this, null, "");
    rx2.build();
    rx3.configure(this, null, "");
    rx3.build();
    // Now define address mappings
    default_map = create_map("default_map", 0, 4, UVM_LITTLE_ENDIAN);
    default_map.add_reg(rx0, `UVM_REG_ADDR_WIDTH'h0, "RW");
    default_map.add_reg(rx1, `UVM_REG_ADDR_WIDTH'h4, "RW");
    default_map.add_reg(rx2, `UVM_REG_ADDR_WIDTH'h8, "RW");
    default_map.add_reg(rx3, `UVM_REG_ADDR_WIDTH'hc, "RW");
  endfunction

  `uvm_object_utils(spi_data_registers_block_type)
  function new(input string name="unnamed-spi_data_registers_block");
    super.new(name, UVM_NO_COVERAGE);
  endfunction : new

endclass : spi_data_registers_block_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class ctrl_type extends uvm_reg;

  rand uvm_reg_field char_len;
  rand uvm_reg_field go_bsy;
  rand uvm_reg_field rx_neg;
  rand uvm_reg_field tx_neg;
  rand uvm_reg_field lsb;
  rand uvm_reg_field ie;
  rand uvm_reg_field ass;

  virtual function void build();
    char_len = uvm_reg_field::type_id::create("char_len");
    char_len.configure(this, 7, 0, "RW", 0, 0, 0, 1, 1);
    go_bsy = uvm_reg_field::type_id::create("go_bsy");
    go_bsy.configure(this, 1, 8, "RW", 0, 0, 0, 1, 1);
    rx_neg = uvm_reg_field::type_id::create("rx_neg");
    rx_neg.configure(this, 1, 9, "RW", 0, 0, 0, 1, 1);
    tx_neg = uvm_reg_field::type_id::create("tx_neg");
    tx_neg.configure(this, 1, 10, "RW", 0, 0, 0, 1, 1);
    lsb = uvm_reg_field::type_id::create("lsb");
    lsb.configure(this, 1, 11, "RW", 0, 0, 0, 1, 1);
    ie = uvm_reg_field::type_id::create("ie");
    ie.configure(this, 1, 12, "RW", 0, 0, 0, 1, 1);
    ass = uvm_reg_field::type_id::create("ass");
    ass.configure(this, 1, 13, "RW", 0, 0, 0, 1, 1);
    wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  covergroup wr_cg;
    option.per_instance=1;
    char_len : coverpoint char_len.value[6:0];
    go_bsy : coverpoint go_bsy.value[0:0];
    rx_neg : coverpoint rx_neg.value[0:0];
    tx_neg : coverpoint tx_neg.value[0:0];
    lsb : coverpoint lsb.value[0:0];
    ie : coverpoint ie.value[0:0];
    ass : coverpoint ass.value[0:0];
  endgroup
  covergroup rd_cg;
    option.per_instance=1;
    char_len : coverpoint char_len.value[6:0];
    go_bsy : coverpoint go_bsy.value[0:0];
    rx_neg : coverpoint rx_neg.value[0:0];
    tx_neg : coverpoint tx_neg.value[0:0];
    lsb : coverpoint lsb.value[0:0];
    ie : coverpoint ie.value[0:0];
    ass : coverpoint ass.value[0:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if(!is_read) wr_cg.sample();
    if(is_read) rd_cg.sample();
  endfunction

  `uvm_register_cb(ctrl_type, uvm_reg_cbs) 
  `uvm_set_super_type(ctrl_type, uvm_reg)
  `uvm_object_utils(ctrl_type)
  function new(input string name="unnamed-ctrl_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    wr_cg=new;
    rd_cg=new;
  endfunction : new
endclass : ctrl_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class divider_type extends uvm_reg;

  rand uvm_reg_field divider;

  virtual function void build();
    divider = uvm_reg_field::type_id::create("divider");
    divider.configure(this, 16, 0, "RW", 0, 0, 0, 1, 1);
    wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  covergroup wr_cg;
    option.per_instance=1;
    divider : coverpoint divider.value[15:0];
  endgroup
  covergroup rd_cg;
    option.per_instance=1;
    divider : coverpoint divider.value[15:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if(!is_read) wr_cg.sample();
    if(is_read) rd_cg.sample();
  endfunction

  `uvm_register_cb(divider_type, uvm_reg_cbs) 
  `uvm_set_super_type(divider_type, uvm_reg)
  `uvm_object_utils(divider_type)
  function new(input string name="unnamed-divider_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    wr_cg=new;
    rd_cg=new;
  endfunction : new
endclass : divider_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class ss_type extends uvm_reg;

  rand uvm_reg_field ss;

  virtual function void build();
    ss = uvm_reg_field::type_id::create("ss");
    ss.configure(this, 8, 0, "RW", 0, 0, 0, 1, 1);
    wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  covergroup wr_cg;
    option.per_instance=1;
    ss : coverpoint ss.value[7:0];
  endgroup
  covergroup rd_cg;
    option.per_instance=1;
    ss : coverpoint ss.value[7:0];
  endgroup

  protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
    super.sample(data, byte_en, is_read, map);
    if(!is_read) wr_cg.sample();
    if(is_read) rd_cg.sample();
  endfunction

  `uvm_register_cb(ss_type, uvm_reg_cbs) 
  `uvm_set_super_type(ss_type, uvm_reg)
  `uvm_object_utils(ss_type)
  function new(input string name="unnamed-ss_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    wr_cg=new;
    rd_cg=new;
  endfunction : new
endclass : ss_type

class spi_ctrl_registers_block_type extends uvm_reg_block;

  rand ctrl_type ctrl;
  rand divider_type divider;
  rand ss_type ss;

  virtual function void build();

    // Now create all registers

    ctrl = ctrl_type::type_id::create("ctrl", , get_full_name());
    divider = divider_type::type_id::create("divider", , get_full_name());
    ss = ss_type::type_id::create("ss", , get_full_name());

    // Now build the registers. Set parent and hdl_paths

    ctrl.configure(this, null, "");
    ctrl.build();
    divider.configure(this, null, "");
    divider.build();
    ss.configure(this, null, "");
    ss.build();
    // Now define address mappings
    default_map = create_map("default_map", 0, 4, UVM_LITTLE_ENDIAN);
    default_map.add_reg(ctrl, `UVM_REG_ADDR_WIDTH'h0, "RW");
    default_map.add_reg(divider, `UVM_REG_ADDR_WIDTH'h4, "RW");
    default_map.add_reg(ss, `UVM_REG_ADDR_WIDTH'h8, "RW");
  endfunction

  `uvm_object_utils(spi_ctrl_registers_block_type)
  function new(input string name="unnamed-spi_ctrl_registers_block");
    super.new(name, UVM_NO_COVERAGE);
  endfunction : new

endclass : spi_ctrl_registers_block_type

//////////////////////////////////////////////////////////////////////////////
// Address_map definition
//////////////////////////////////////////////////////////////////////////////
class spi_memory_map_type extends uvm_reg_block;

  rand spi_data_registers_block_type spi_data_registers_block;
  rand spi_ctrl_registers_block_type spi_ctrl_registers_block;

  virtual function void build();
    // Now define address mappings
    default_map = create_map("default_map", 0, 4, UVM_LITTLE_ENDIAN);
    spi_data_registers_block = spi_data_registers_block_type::type_id::create("spi_data_registers_block", , get_full_name());
    spi_data_registers_block.configure(this, "");
    spi_data_registers_block.build();
    spi_data_registers_block.lock_model();
    default_map.add_submap(spi_data_registers_block.default_map, `UVM_REG_ADDR_WIDTH'h0);
    spi_ctrl_registers_block = spi_ctrl_registers_block_type::type_id::create("spi_ctrl_registers_block", , get_full_name());
    spi_ctrl_registers_block.configure(this, "");
    spi_ctrl_registers_block.build();
    spi_ctrl_registers_block.lock_model();
    default_map.add_submap(spi_ctrl_registers_block.default_map, `UVM_REG_ADDR_WIDTH'h10);
    this.lock_model();
  endfunction
  `uvm_object_utils(spi_memory_map_type)
  function new(input string name="unnamed-spi_memory_map_type");
    super.new(name, UVM_NO_COVERAGE);
  endfunction
endclass : spi_memory_map_type

`endif // SPI_REG_BLOCK_SV
