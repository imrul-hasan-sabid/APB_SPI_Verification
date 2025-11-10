// This file is generated using Cadence iregGen version 15.20.s044 

`ifndef SPI_REG_BLOCK_MOD_SV
`define SPI_REG_BLOCK_MOD_SV

package spi_reg_pkg;

import uvm_pkg::*;
`include "uvm_macros.svh"
// Input File: /home/Im220210/Im220210/UVM/SPI_core/RAL/SPI.xml

// Number of AddrMaps = 1
// Number of RegFiles = 1
// Number of Registers = 7
// Number of Memories = 0


//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class RxTx0_type extends uvm_reg;

  rand uvm_reg_field RxTx;

  virtual function void build();
    //Register Fileds are being created by passing the field name 
    RxTx = uvm_reg_field::type_id::create("RxTx");
    // uvm_field configure method prototype
    /*
     configure(  uvm_reg parent,               // The containing register
                 int unsigned size,            // How many bits wide 
                 int unsigned lsb_pos ,        // Bit offset within the register
                 string    access ,            // "RW", "RO", "WO" etc
                 bit     volatile ,            // Volatile if bit is updated by hardware
                 uvm_reg_data_t reset,         // The reset value
                 bit has_reset,                // Whether the bit is reset
                 bit is_rand,                  // Whether the bit can be randomized
                 bit individually accessible );//i.e. Totally contained within a byte lane
    */
    RxTx.configure(this, 32, 0, "RW", 0, 0,1 , 1, 1);
    //wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    //rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  //covergroup wr_cg;
  //  option.per_instance=1;
  //  RxTx : coverpoint RxTx.value[31:0];
  //endgroup
  //covergroup rd_cg;
  //  option.per_instance=1;
  //  RxTx : coverpoint RxTx.value[31:0];
  //endgroup

  //protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
  //  super.sample(data, byte_en, is_read, map);
  //  if(!is_read) wr_cg.sample();
  //  if(is_read) rd_cg.sample();
  //endfunction

  //`uvm_register_cb(RxTx0_type, uvm_reg_cbs) 
  //`uvm_set_super_type(RxTx0_type, uvm_reg)
  `uvm_object_utils(RxTx0_type)

  function new(input string name="unnamed-RxTx0_type");
  // uvm_reg constructor prototype:
  /*
  function new (string name="",     // Register name 
                int unsigned n_bits,// Register width in bits
                int has_coverage);  // Coverage model supported by theregister
  */              
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    //wr_cg=new;
    //rd_cg=new;
  endfunction : new
endclass : RxTx0_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class RxTx1_type extends uvm_reg;

  rand uvm_reg_field RxTx;

  virtual function void build();
    RxTx = uvm_reg_field::type_id::create("RxTx");
    RxTx.configure(this, 32, 0, "RW", 0, 0, 1, 1, 1);
    //wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    //rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  //covergroup wr_cg;
  //  option.per_instance=1;
  //  RxTx : coverpoint RxTx.value[31:0];
  //endgroup
  //covergroup rd_cg;
  //  option.per_instance=1;
  //  RxTx : coverpoint RxTx.value[31:0];
  //endgroup

  //protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
  //  super.sample(data, byte_en, is_read, map);
  //  if(!is_read) wr_cg.sample();
  //  if(is_read) rd_cg.sample();
  //endfunction

  //`uvm_register_cb(RxTx1_type, uvm_reg_cbs) 
  //`uvm_set_super_type(RxTx1_type, uvm_reg)
  `uvm_object_utils(RxTx1_type)
  function new(input string name="unnamed-RxTx1_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    //wr_cg=new;
    //rd_cg=new;
  endfunction : new
endclass : RxTx1_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class RxTx2_type extends uvm_reg;

  rand uvm_reg_field RxTx;

  virtual function void build();
    RxTx = uvm_reg_field::type_id::create("RxTx");
    RxTx.configure(this, 32, 0, "RW", 0, 0, 1, 1, 1);
    //wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    //rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  //covergroup wr_cg;
  //  option.per_instance=1;
  //  RxTx : coverpoint RxTx.value[31:0];
  //endgroup
  //covergroup rd_cg;
  //  option.per_instance=1;
  //  RxTx : coverpoint RxTx.value[31:0];
  //endgroup

  //protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
  //  super.sample(data, byte_en, is_read, map);
  //  if(!is_read) wr_cg.sample();
  //  if(is_read) rd_cg.sample();
  //endfunction

  //`uvm_register_cb(RxTx2_type, uvm_reg_cbs) 
  //`uvm_set_super_type(RxTx2_type, uvm_reg)
  `uvm_object_utils(RxTx2_type)
  function new(input string name="unnamed-RxTx2_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    //wr_cg=new;
    //rd_cg=new;
  endfunction : new
endclass : RxTx2_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class RxTx3_type extends uvm_reg;

  rand uvm_reg_field RxTx;

  virtual function void build();
    RxTx = uvm_reg_field::type_id::create("RxTx");
    RxTx.configure(this, 32, 0, "RW", 0, 0, 1, 1, 1);
    //wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    //rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  //covergroup wr_cg;
  //  option.per_instance=1;
  //  RxTx : coverpoint RxTx.value[31:0];
  //endgroup
  //covergroup rd_cg;
  //  option.per_instance=1;
  //  RxTx : coverpoint RxTx.value[31:0];
  //endgroup

  //protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
  //  super.sample(data, byte_en, is_read, map);
  //  if(!is_read) wr_cg.sample();
  //  if(is_read) rd_cg.sample();
  //endfunction

  //`uvm_register_cb(RxTx3_type, uvm_reg_cbs) 
  //`uvm_set_super_type(RxTx3_type, uvm_reg)
  `uvm_object_utils(RxTx3_type)
  function new(input string name="unnamed-RxTx3_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    //wr_cg=new;
    //rd_cg=new;
  endfunction : new
endclass : RxTx3_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class CTRL_type extends uvm_reg;

  rand uvm_reg_field CHAR_LEN;
  uvm_reg_field Reserved_0;
  rand uvm_reg_field GO_BSY;
  rand uvm_reg_field Rx_NEG;
  rand uvm_reg_field Tx_NEG;
  rand uvm_reg_field LSB;
  rand uvm_reg_field IE;
  rand uvm_reg_field ASS;
  uvm_reg_field Reserved_1;

  virtual function void build();
    CHAR_LEN = uvm_reg_field::type_id::create("CHAR_LEN");
    CHAR_LEN.configure(this, 7, 0, "RW", 0, 0, 1, 1, 1);
    Reserved_0 = uvm_reg_field::type_id::create("Reserved_0");
    Reserved_0.configure(this, 1, 7, "RO", 0, 0, 0, 0, 1);
    GO_BSY = uvm_reg_field::type_id::create("GO_BSY");
    GO_BSY.configure(this, 1, 8, "RW", 0, 0, 1, 1, 1);
    Rx_NEG = uvm_reg_field::type_id::create("Rx_NEG");
    Rx_NEG.configure(this, 1, 9, "RW", 0, 0, 1, 1, 1);
    Tx_NEG = uvm_reg_field::type_id::create("Tx_NEG");
    Tx_NEG.configure(this, 1, 10, "RW", 0, 0, 1, 1, 1);
    LSB = uvm_reg_field::type_id::create("LSB");
    LSB.configure(this, 1, 11, "RW", 0, 0, 1, 1, 1);
    IE = uvm_reg_field::type_id::create("IE");
    IE.configure(this, 1, 12, "RW", 0, 0, 1, 1, 1);
    ASS = uvm_reg_field::type_id::create("ASS");
    ASS.configure(this, 1, 13, "RW", 0, 0, 1, 1, 1);
    Reserved_1 = uvm_reg_field::type_id::create("Reserved_1");
    Reserved_1.configure(this, 18, 14, "RO", 0, 0, 0, 0, 1);
    //wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    //rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  //covergroup wr_cg;
  //  option.per_instance=1;
  //  CHAR_LEN : coverpoint CHAR_LEN.value[6:0];
  //  Reserved_0 : coverpoint Reserved_0.value[0:0];
  //  GO_BSY : coverpoint GO_BSY.value[0:0];
  //  Rx_NEG : coverpoint Rx_NEG.value[0:0];
  //  Tx_NEG : coverpoint Tx_NEG.value[0:0];
  //  LSB : coverpoint LSB.value[0:0];
  //  IE : coverpoint IE.value[0:0];
  //  ASS : coverpoint ASS.value[0:0];
  //  Reserved_1 : coverpoint Reserved_1.value[17:0];
  //endgroup
  //covergroup rd_cg;
  //  option.per_instance=1;
  //  CHAR_LEN : coverpoint CHAR_LEN.value[6:0];
  //  Reserved_0 : coverpoint Reserved_0.value[0:0];
  //  GO_BSY : coverpoint GO_BSY.value[0:0];
  //  Rx_NEG : coverpoint Rx_NEG.value[0:0];
  //  Tx_NEG : coverpoint Tx_NEG.value[0:0];
  //  LSB : coverpoint LSB.value[0:0];
  //  IE : coverpoint IE.value[0:0];
  //  ASS : coverpoint ASS.value[0:0];
  //  Reserved_1 : coverpoint Reserved_1.value[17:0];
  //endgroup

  //protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
  //  super.sample(data, byte_en, is_read, map);
  //  if(!is_read) wr_cg.sample();
  //  if(is_read) rd_cg.sample();
  //endfunction

  //`uvm_register_cb(CTRL_type, uvm_reg_cbs) 
  //`uvm_set_super_type(CTRL_type, uvm_reg)
  `uvm_object_utils(CTRL_type)
  function new(input string name="unnamed-CTRL_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    //wr_cg=new;
    //rd_cg=new;
  endfunction : new
endclass : CTRL_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class DIVIDER_type extends uvm_reg;

  rand uvm_reg_field DIVIDER;
  uvm_reg_field Reserved;

  virtual function void build();
    DIVIDER = uvm_reg_field::type_id::create("DIVIDER");
    DIVIDER.configure(this, 16, 0, "RW", 0, 'hffff, 1, 1, 1);
    Reserved = uvm_reg_field::type_id::create("Reserved");
    Reserved.configure(this, 16, 16, "RO", 0, 0, 0, 0, 1);
    //wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    //rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  //covergroup wr_cg;
  //  option.per_instance=1;
  //  DIVIDER : coverpoint DIVIDER.value[15:0];
  //  Reserved : coverpoint Reserved.value[15:0];
  //endgroup
  //covergroup rd_cg;
  //  option.per_instance=1;
  //  DIVIDER : coverpoint DIVIDER.value[15:0];
  //  Reserved : coverpoint Reserved.value[15:0];
  //endgroup

  //protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
  //  super.sample(data, byte_en, is_read, map);
  //  if(!is_read) wr_cg.sample();
  //  if(is_read) rd_cg.sample();
  //endfunction

  //`uvm_register_cb(DIVIDER_type, uvm_reg_cbs) 
  //`uvm_set_super_type(DIVIDER_type, uvm_reg)
  `uvm_object_utils(DIVIDER_type)
  function new(input string name="unnamed-DIVIDER_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
    //wr_cg=new;
    //rd_cg=new;
  endfunction : new
endclass : DIVIDER_type

//////////////////////////////////////////////////////////////////////////////
// Register definition
//////////////////////////////////////////////////////////////////////////////

class SS_type extends uvm_reg;

  rand uvm_reg_field SS;
  uvm_reg_field Reserved;

  virtual function void build();
    SS = uvm_reg_field::type_id::create("SS");
    SS.configure(this, 8, 0, "RW", 0, 0, 1, 1, 1);
    Reserved = uvm_reg_field::type_id::create("Reserved");
    Reserved.configure(this, 24, 8, "RO", 0, 0, 0, 0, 1);
    //wr_cg.set_inst_name($sformatf("%s.wcov", get_full_name()));
    //rd_cg.set_inst_name($sformatf("%s.rcov", get_full_name()));
  endfunction

  //covergroup wr_cg;
  //  option.per_instance=1;
  //  SS : coverpoint SS.value[7:0];
  //  Reserved : coverpoint Reserved.value[23:0];
  //endgroup
  //covergroup rd_cg;
  //  option.per_instance=1;
  //  SS : coverpoint SS.value[7:0];
  //  Reserved : coverpoint Reserved.value[23:0];
  //endgroup

  //protected virtual function void sample(uvm_reg_data_t  data, byte_en, bit is_read, uvm_reg_map map);
  //  super.sample(data, byte_en, is_read, map);
  //  if(!is_read) wr_cg.sample();
  //  if(is_read) rd_cg.sample();
  //endfunction

  //`uvm_register_cb(SS_type, uvm_reg_cbs) 
  //`uvm_set_super_type(SS_type, uvm_reg)
  `uvm_object_utils(SS_type)
  function new(input string name="unnamed-SS_type");
    super.new(name, 32, build_coverage(UVM_CVR_FIELD_VALS));
   // wr_cg=new;
   // rd_cg=new;
  endfunction : new
endclass : SS_type

class SpiRegisterBlock_type extends uvm_reg_block;

  rand RxTx0_type RxTx0;
  rand RxTx1_type RxTx1;
  rand RxTx2_type RxTx2;
  rand RxTx3_type RxTx3;
  rand CTRL_type CTRL;
  rand DIVIDER_type DIVIDER;
  rand SS_type SS;

  //uvm_reg_map default_map;

  virtual function void build();

    // Now create all registers by passing their name, 

    RxTx0 = RxTx0_type::type_id::create("RxTx0", , get_full_name());
    RxTx1 = RxTx1_type::type_id::create("RxTx1", , get_full_name());
    RxTx2 = RxTx2_type::type_id::create("RxTx2", , get_full_name());
    RxTx3 = RxTx3_type::type_id::create("RxTx3", , get_full_name());
    CTRL = CTRL_type::type_id::create("CTRL", , get_full_name());
    DIVIDER = DIVIDER_type::type_id::create("DIVIDER", , get_full_name());
    SS = SS_type::type_id::create("SS", , get_full_name());

    // Now build the registers. Set parent and hdl_paths
    // Register configure method prototype
    /* configure (uvm_reg_block blk_parent,           // The containing reg block
                  uvm_reg_file regfile_parent = null, // Optional, not used
                  string hdl_path = "");              // Used if HW register can be specified in one hdl path string
    */

    RxTx0.configure(this, null, "");
    RxTx0.build();
    RxTx0.add_hdl_path_slice("DUT.rx",0,32);

    RxTx1.configure(this, null, "");
    RxTx1.build();
    RxTx1.add_hdl_path_slice("rx",32,32);

    RxTx2.configure(this, null, "");
    RxTx2.build();
    RxTx2.add_hdl_path_slice("rx",64,32);
    
    RxTx3.configure(this, null, "");
    RxTx3.build();
    RxTx3.add_hdl_path_slice("rx",96,32);
    
    CTRL.configure(this, null, "ctrl");
    CTRL.build();
    //CTRL.add_hdl_path_slice("ctrl", 0, 32);

    DIVIDER.configure(this, null, "divider");
    DIVIDER.build();
    //DIVIDER.add_hdl_path_slice("divider", 0, 32);

    SS.configure(this, null, "ss");
    SS.build();
    //SS.add_hdl_path_slice("ss", 0, 32);
    
    // Now define address mappings
    /*
    function uvm_reg_map create_map(string name, // Name of the map handle
                                    uvm_reg_addr_t base_addr,// The Map's base address
                                    int unsigned n_bytes,    // Map access width in bytes
                                    uvm_endianness_e endian, // The endianess of the map
                                    bit byte_addressing=1);  // Whether byte addressing is supported    
    */
    default_map = create_map("default_map", 0, 4, UVM_LITTLE_ENDIAN);
    /*
    //The map provides information on the offset of the registers, memoriesand/or register blocks contained within it. uvm_map add_reg method prototype:
    add_reg (uvm_reg rg,                       // Register object handle
             uvm_reg_addr_t offset,            // Register address offset
             string rights = "RW",             // register access policy
             unmapped=0,                       // If true, register does not appear in the address map  and a frontdoor access needs to be defined
             uvm_reg_frontdoor frontdoor=null);// Handle to register frontdoor access object
    */
    default_map.add_reg(RxTx0, `UVM_REG_ADDR_WIDTH'h0, "RW");
    default_map.add_reg(RxTx1, `UVM_REG_ADDR_WIDTH'h4, "RW");
    default_map.add_reg(RxTx2, `UVM_REG_ADDR_WIDTH'h8, "RW");
    default_map.add_reg(RxTx3, `UVM_REG_ADDR_WIDTH'hc, "RW");
    default_map.add_reg(CTRL, `UVM_REG_ADDR_WIDTH'h10, "RW");
    default_map.add_reg(DIVIDER, `UVM_REG_ADDR_WIDTH'h14, "RW");
    default_map.add_reg(SS, `UVM_REG_ADDR_WIDTH'h18, "RW");
    add_hdl_path("tb_top_spi_core");
    lock_model();
  endfunction

  `uvm_object_utils(SpiRegisterBlock_type)
  
  function new(input string name="unnamed-SpiRegisterBlock");
    super.new(name, UVM_NO_COVERAGE);
  endfunction : new

endclass : SpiRegisterBlock_type

//////////////////////////////////////////////////////////////////////////////
// Address_map definition
//////////////////////////////////////////////////////////////////////////////
class spi_register_map_type extends uvm_reg_block;

  rand SpiRegisterBlock_type SpiRegisterBlock;

  virtual function void build();
    // Now define address mappings
    default_map = create_map("default_map", 0, 4, UVM_LITTLE_ENDIAN);
    SpiRegisterBlock = SpiRegisterBlock_type::type_id::create("SpiRegisterBlock", , get_full_name());
    SpiRegisterBlock.configure(this, "");
    SpiRegisterBlock.build();
    SpiRegisterBlock.lock_model();
    default_map.add_submap(SpiRegisterBlock.default_map, `UVM_REG_ADDR_WIDTH'h0);
    this.lock_model();
  endfunction
  
  `uvm_object_utils(spi_register_map_type)
  function new(input string name="unnamed-spi_register_map_type");
    super.new(name, UVM_NO_COVERAGE);
  endfunction
endclass : spi_register_map_type
endpackage 
`endif // SPI_REG_BLOCK_MOD_SV
