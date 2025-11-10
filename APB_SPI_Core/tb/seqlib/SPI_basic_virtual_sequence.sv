
class spi_basic_virtual_sequence extends uvm_sequence;
    `uvm_object_utils(spi_basic_virtual_sequence)

    apb_sequence_item apb_item;
    spi_sequence_item spi_item;

    apb_write_sequence apb_wr;
    apb_read_sequence  apb_rd;
    reset_sequence reset_seq;

    spi_miso_drive_sequence miso_drv;

    apb_sequencer apb_sqncr;
    spi_sequencer spi_sqncr;
    SpiRegisterBlock_type reg_blk;

    bit [31:0]slave_select_data;
    bit [31:0]ctrl_data;
    bit lsb;
    bit tx_neg;
    bit rx_neg;
    bit [6:0]char_len;
    bit err_inject;
    
    uvm_status_e   status;
    uvm_reg_data_t value;

    int rpt_count;
    event trns_started;

    function new(string name = "spi_basic_virtual_sequence");
        super.new(name);
    endfunction

    task body();
    endtask

    task reset();
        reset_seq = reset_sequence::type_id::create("reset_seq");
        reset_seq.start(apb_sqncr);
    endtask    

    task apb_write(bit rnd=1, bit [31:0]addr=32'h0, bit [31:0]data=32'h0, bit go_bsy=0, bit rnd_data=1);
        `uvm_info(get_type_name()," APB WRITE TASK CALLED",UVM_DEBUG)
        apb_wr = apb_write_sequence::type_id::create("apb_wr");
        apb_wr.rnd = rnd;
        apb_wr.addr=addr;
        apb_wr.data=data;
        apb_wr.go_bsy=go_bsy;
        apb_wr.rnd_data=rnd_data;
        apb_wr.start(apb_sqncr);
    endtask

    task apb_read(bit [31:0]addr, bit go_bsy=0);
        `uvm_info(get_type_name()," APB READ TASK CALLED",UVM_DEBUG)
        apb_rd = apb_read_sequence::type_id::create("apb_rd");
        apb_rd.addr=addr;
        apb_rd.go_bsy=go_bsy;
        apb_rd.start(apb_sqncr);
    endtask

    task miso_data_drive(bit rnd, bit [127:0]data='hfff, bit lpbk=0);
        miso_drv = spi_miso_drive_sequence::type_id::create("miso_drv");
        miso_drv.rnd      = rnd;
        miso_drv.tx_neg   = reg_blk.CTRL.Tx_NEG.value[0];
        miso_drv.lsb      = reg_blk.CTRL.LSB.value[0];
        miso_drv.char_len = reg_blk.CTRL.CHAR_LEN.value[6:0];
        miso_drv.data     = data;
        miso_drv.loopback = lpbk;
        miso_drv.start(spi_sqncr);
    endtask

endclass

class SPI_reset_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_reset_virtual_sequence)

    function new(string name = "SPI_reset_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
        reg_blk.randomize();
        reg_blk.RxTx0.write(status,reg_blk.RxTx0.RxTx.value, .path(UVM_BACKDOOR)); 
        reg_blk.RxTx1.write(status,reg_blk.RxTx1.RxTx.value); 
        reg_blk.RxTx2.update(status); 
        reg_blk.RxTx3.update(status); 
        reg_blk.DIVIDER.update(status); 
        reg_blk.SS.write(status,32'h0001);
        reg_blk.CTRL.GO_BSY.set(0);
        reg_blk.CTRL.update(status);

        reset();

        reg_blk.RxTx0.mirror(status,.check(UVM_CHECK),.path(UVM_FRONTDOOR)); 
        reg_blk.RxTx1.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
        reg_blk.RxTx2.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
        reg_blk.RxTx3.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR));
        reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
        reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
        reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
    endtask

endclass


class SPI_character_length_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_character_length_test_virtual_sequence)

    function new(string name = "SPI_character_length_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            for(int i=8; i<=8; i++) begin
                //randomize the reg model
                reg_blk.randomize();

                // writing data to tx registers
                reg_blk.RxTx0.update(status); 
                reg_blk.RxTx1.update(status); 
                reg_blk.RxTx2.update(status); 
                reg_blk.RxTx3.update(status); 

                // writing data to DIVIDER registers
                reg_blk.DIVIDER.write(status,$urandom_range(100,0));

                // writing data to ctrl register
                reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
                reg_blk.CTRL.GO_BSY.set(0);
                reg_blk.CTRL.CHAR_LEN.set(i);
                reg_blk.CTRL.update(status);

                // writing data to SS register
                apb_write(.rnd(0), .addr(32'h18));

                fork
                    begin
                        reg_blk.CTRL.GO_BSY.set(1);
                        reg_blk.CTRL.update(status);
                        -> trns_started;
                    end
                    begin
                        miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                    end
                    begin
                        @(trns_started);
                        do begin
                            reg_blk.CTRL.read(status);
                        end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                        if(reg_blk.CTRL.ASS.value[0] == 0) begin
                            reg_blk.SS.write(status, 32'h0);
                        end
                    end
                join
                
                reg_blk.RxTx0.read(status); 
                reg_blk.RxTx1.read(status); 
                reg_blk.RxTx2.read(status); 
                reg_blk.RxTx3.read(status);
                reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
                reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
                reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
            end
        end       
    endtask

endclass


class SPI_LSB_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_LSB_test_virtual_sequence)

    function new(string name = "SPI_LSB_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(100,0));

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.LSB.set(1);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_MSB_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_MSB_test_virtual_sequence)

    function new(string name = "SPI_MSB_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(100,0));

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.LSB.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_Mode1_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_Mode1_test_virtual_sequence)

    function new(string name = "SPI_Mode1_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(100,0));

            // writing data to ctrl register
            reg_blk.CTRL.Tx_NEG.set(1);
            reg_blk.CTRL.Rx_NEG.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass



class SPI_Mode2_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_Mode2_test_virtual_sequence)

    function new(string name = "SPI_Mode2_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(100,0));

            // writing data to ctrl register
            reg_blk.CTRL.Tx_NEG.set(0);
            reg_blk.CTRL.Rx_NEG.set(1);
            reg_blk.CTRL.GO_BSY.set(0);
            //reg_blk.CTRL.CHAR_LEN.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_single_write_go_bsy_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_single_write_go_bsy_test_virtual_sequence)

    function new(string name = "SPI_single_write_go_bsy_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(10,0));

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.CHAR_LEN.set(0);

            // writing data to SS register
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_Tx_Rx_NEG_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_Tx_Rx_NEG_test_virtual_sequence)

    function new(string name = "SPI_Tx_Rx_NEG_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(10,0));

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.CHAR_LEN.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_interrupt_enable_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_interrupt_enable_test_virtual_sequence)

    function new(string name = "SPI_interrupt_enable_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(100,0));

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.IE.set(1);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_interrupt_disable_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_interrupt_disable_test_virtual_sequence)

    function new(string name = "SPI_interrupt_disable_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(100,0));

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.IE.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_automatic_slave_select_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_automatic_slave_select_test_virtual_sequence)

    function new(string name = "SPI_automatic_slave_select_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(100,0));

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.ASS.set(1);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_manual_slave_select_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_manual_slave_select_test_virtual_sequence)

    function new(string name = "SPI_manual_slave_select_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(100,0));

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.ASS.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_clock_high_freq_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_clock_high_freq_test_virtual_sequence)

    function new(string name = "SPI_clock_high_freq_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            for(int i=0; i< 2**8; i++) begin
                //randomize the reg model
                reg_blk.randomize();

                // writing data to tx registers
                reg_blk.RxTx0.update(status); 
                reg_blk.RxTx1.update(status); 
                reg_blk.RxTx2.update(status); 
                reg_blk.RxTx3.update(status); 

                // writing data to DIVIDER registers
                reg_blk.DIVIDER.write(status,i);

                // writing data to ctrl register
                reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
                reg_blk.CTRL.GO_BSY.set(0);
                reg_blk.CTRL.update(status);

                // writing data to SS register
                //reg_blk.SS.write(status, 32'h0001);
                apb_write(.rnd(0), .addr(32'h18));

                fork
                    begin
                        reg_blk.CTRL.GO_BSY.set(1);
                        reg_blk.CTRL.update(status);
                        -> trns_started;
                    end
                    begin
                        miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                    end
                    begin
                        @(trns_started);
                        do begin
                            reg_blk.CTRL.read(status);
                        end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                        if(reg_blk.CTRL.ASS.value[0] == 0) begin
                            reg_blk.SS.write(status, 32'h0);
                        end
                    end
                join
                
                reg_blk.RxTx0.read(status); 
                reg_blk.RxTx1.read(status); 
                reg_blk.RxTx2.read(status); 
                reg_blk.RxTx3.read(status);
                reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
                reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
                reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
            end

        end       
    endtask

endclass

class SPI_clock_low_freq_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_clock_low_freq_test_virtual_sequence)

    function new(string name = "SPI_clock_low_freq_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(256, (2**16)-1 ));

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));

        end       
    endtask

endclass



class SPI_slave_select_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_slave_select_test_virtual_sequence)

    function new(string name = "SPI_slave_select_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            for(int i=0; i<=7; i++) begin
                //randomize the reg model
                reg_blk.randomize();

                // writing data to tx registers
                reg_blk.RxTx0.update(status); 
                reg_blk.RxTx1.update(status); 
                reg_blk.RxTx2.update(status); 
                reg_blk.RxTx3.update(status); 

                // writing data to DIVIDER registers
                reg_blk.DIVIDER.write(status,$urandom_range(10,0));

                // writing data to ctrl register
                reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
                reg_blk.CTRL.GO_BSY.set(0);
                reg_blk.CTRL.update(status);

                // writing data to SS register
                value = 'b0;
                value[i] = 1'b1;
                reg_blk.SS.write(status, value[31:0]);

                fork
                    begin
                        reg_blk.CTRL.GO_BSY.set(1);
                        reg_blk.CTRL.update(status);
                        -> trns_started;
                    end
                    begin
                        miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                    end
                    begin
                        @(trns_started);
                        do begin
                            reg_blk.CTRL.read(status);
                        end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                        if(reg_blk.CTRL.ASS.value[0] == 0) begin
                            reg_blk.SS.write(status, 32'h0);
                        end
                    end
                join
                
                reg_blk.RxTx0.read(status); 
                reg_blk.RxTx1.read(status); 
                reg_blk.RxTx2.read(status); 
                reg_blk.RxTx3.read(status);
                reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
                reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
                reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
            end
        end       
    endtask

endclass


class SPI_loopback_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_loopback_test_virtual_sequence)

    function new(string name = "SPI_loopback_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(255,0));

            // writing data to ctrl register
            //reg_blk.CTRL.CHAR_LEN.set(0);
            //reg_blk.CTRL.Tx_NEG.set(0);
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                end
                begin
                    bit [127:0]lbk_data;
                    lbk_data = {reg_blk.RxTx3.RxTx.value[31:0], reg_blk.RxTx2.RxTx.value[31:0], reg_blk.RxTx1.RxTx.value[31:0], reg_blk.RxTx0.RxTx.value[31:0]};
                    miso_data_drive(.rnd(0), .data(lbk_data), .lpbk(1)); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_On_the_fly_Tx_register_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_On_the_fly_Tx_register_test_virtual_sequence)

    function new(string name = "SPI_On_the_fly_Tx_register_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,0);

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.ASS.set(1);
            reg_blk.CTRL.CHAR_LEN.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                    #(10*(reg_blk.CTRL.CHAR_LEN.value == 0 ? 128:reg_blk.CTRL.CHAR_LEN.value));
                    for(int i=0; i<4; i++) apb_write(.rnd(0), .addr(i*4), .go_bsy(1));                    
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end                
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_On_the_fly_GO_BSY_change_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_On_the_fly_GO_BSY_change_test_virtual_sequence)

    function new(string name = "SPI_On_the_fly_GO_BSY_change_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,0);

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.ASS.set(1);
            reg_blk.CTRL.CHAR_LEN.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                    #(10*(reg_blk.CTRL.CHAR_LEN.value == 0 ? 128:reg_blk.CTRL.CHAR_LEN.value));
                    value = reg_blk.CTRL.get(); 
                    value[8] = 1'b0; 
                    apb_write(.rnd(0), .addr(32'h10), .data(value[31:0]), .go_bsy(1), .rnd_data(0));                    
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end                
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_On_the_fly_Tx_Rx_NEG_change_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_On_the_fly_Tx_Rx_NEG_change_test_virtual_sequence)

    function new(string name = "SPI_On_the_fly_Tx_Rx_NEG_change_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,0);

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.ASS.set(1);
            reg_blk.CTRL.CHAR_LEN.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                    #(10*(reg_blk.CTRL.CHAR_LEN.value == 0 ? 128:reg_blk.CTRL.CHAR_LEN.value));
                    value = reg_blk.CTRL.get();
                    value[10:9] = $urandom_range(2,1);
                    apb_write(.rnd(0), .addr(32'h10), .data(value[31:0]), .go_bsy(1), .rnd_data(0));                    
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end                
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_On_the_fly_LSB_change_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_On_the_fly_LSB_change_test_virtual_sequence)

    function new(string name = "SPI_On_the_fly_LSB_change_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,0);

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.ASS.set(1);
            reg_blk.CTRL.CHAR_LEN.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                    #(10*(reg_blk.CTRL.CHAR_LEN.value == 0 ? 128:reg_blk.CTRL.CHAR_LEN.value));
                    value = reg_blk.CTRL.get();
                    value[11] = !reg_blk.CTRL.LSB.value[0];
                    apb_write(.rnd(0), .addr(32'h10), .data(value[31:0]), .go_bsy(1), .rnd_data(0));                    
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end                
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_On_the_fly_IE_change_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_On_the_fly_IE_change_test_virtual_sequence)

    function new(string name = "SPI_On_the_fly_IE_change_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,0);

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.ASS.set(1);
            reg_blk.CTRL.CHAR_LEN.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                    #(10*(reg_blk.CTRL.CHAR_LEN.value == 0 ? 128:reg_blk.CTRL.CHAR_LEN.value));
                    value = reg_blk.CTRL.get();
                    value[12] = !reg_blk.CTRL.IE.value[0];
                    apb_write(.rnd(0), .addr(32'h10), .data(value[31:0]), .go_bsy(1), .rnd_data(0));                    
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end                
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_On_the_fly_ASS_change_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_On_the_fly_ASS_change_test_virtual_sequence)

    function new(string name = "SPI_On_the_fly_ASS_change_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,0);

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.CHAR_LEN.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                    #(10*(reg_blk.CTRL.CHAR_LEN.value == 0 ? 128:reg_blk.CTRL.CHAR_LEN.value));
                    value = reg_blk.CTRL.get();
                    value[13] = !reg_blk.CTRL.ASS.value[0];
                    apb_write(.rnd(0), .addr(32'h10), .data(value[31:0]), .go_bsy(1), .rnd_data(0));                    
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end                
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass

class SPI_On_the_fly_DIVIDER_change_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_On_the_fly_DIVIDER_change_test_virtual_sequence)

    function new(string name = "SPI_On_the_fly_DIVIDER_change_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status, 0);

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.CHAR_LEN.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            //reg_blk.SS.write(status, 32'h0001);
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                    #(10*(reg_blk.CTRL.CHAR_LEN.value == 0 ? 128:reg_blk.CTRL.CHAR_LEN.value));
                    apb_write(.rnd(0), .addr(32'h14), .go_bsy(1));                    
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end                
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_On_the_fly_SS_change_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_On_the_fly_SS_change_test_virtual_sequence)

    function new(string name = "SPI_On_the_fly_SS_change_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,0);

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.ASS.set(1);
            reg_blk.CTRL.CHAR_LEN.set(0);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                    #(10*(reg_blk.CTRL.CHAR_LEN.value == 0 ? 128:reg_blk.CTRL.CHAR_LEN.value));
                    apb_write(.rnd(0), .addr(32'h18), .go_bsy(1));                    
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end                
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass


class SPI_randomization_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_randomization_test_virtual_sequence)

    function new(string name = "SPI_randomization_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
            //randomize the reg model
            reg_blk.randomize();

            // writing data to tx registers
            reg_blk.RxTx0.update(status); 
            reg_blk.RxTx1.update(status); 
            reg_blk.RxTx2.update(status); 
            reg_blk.RxTx3.update(status); 

            // writing data to DIVIDER registers
            reg_blk.DIVIDER.write(status,$urandom_range(255,0));

            // writing data to ctrl register
            reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
            reg_blk.CTRL.GO_BSY.set(0);
            reg_blk.CTRL.update(status);

            // writing data to SS register
            apb_write(.rnd(0), .addr(32'h18));

            fork
                begin
                    reg_blk.CTRL.GO_BSY.set(1);
                    reg_blk.CTRL.update(status);
                    -> trns_started;
                    //#(10*(reg_blk.CTRL.CHAR_LEN.value == 0 ? 128:reg_blk.CTRL.CHAR_LEN.value));
                    err_inject = $urandom;
                    if(err_inject && (reg_blk.CTRL.CHAR_LEN.value[6:0] > 32'h8)) apb_write(.rnd(1), .go_bsy(1), .rnd_data(1));                    
                end
                begin
                    miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
                end
                begin
                    @(trns_started);
                    do begin
                        reg_blk.CTRL.read(status);
                    end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
                    if(reg_blk.CTRL.ASS.value[0] == 0) begin
                        reg_blk.SS.write(status, 32'h0);
                    end
                end                
            join
            
            reg_blk.RxTx0.read(status); 
            reg_blk.RxTx1.read(status); 
            reg_blk.RxTx2.read(status); 
            reg_blk.RxTx3.read(status);
            reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
        end       
    endtask

endclass



class SPI_combination_test_virtual_sequence extends spi_basic_virtual_sequence;
    `uvm_object_utils(SPI_combination_test_virtual_sequence)
    
    rand bit rnd_tx_rx_data;
    bit [31:0] tx_rx_data_pattern[4] = {{8{4'b1010}}, {8{4'b0101}}, {8{4'hF}}, 32'b0}; //{8{4'b1010}, 8{4'b0101}, 8{4'hF}, 32'b0};
    randc bit [15:0] divider_val;
  
    constraint divide_val_const{
	divider_val inside{[0:100]};
    }

    function new(string name = "SPI_combination_test_virtual_sequence");
        super.new(name);
    endfunction

    task body();
        //reset task called
        reset();
       
        repeat(rpt_count)begin
	    for(int char_len = 0; char_len <= 127; char_len ++)begin
	        for(int lsb = 0; lsb <= 1; lsb ++)begin
	            for(int tx_neg = 0; tx_neg <= 1; tx_neg ++)begin
	                for(int ie = 0; ie <= 1; ie ++)begin
			    for(int ass = 0; ass <= 1;  ass ++)begin
            		        //randomize the reg model
            		        if(!reg_blk.randomize()) `uvm_error(get_type_name(),"reg block is not randomized")
			        if(!this.randomize()) `uvm_error(get_type_name(),"SPI_combination_test_virtual_sequence is not randomized")
				rnd_tx_rx_data = 1;
	    		        if(char_len == 0 && rnd_tx_rx_data)begin
				    reg_blk.RxTx0.write(status, tx_rx_data_pattern[$urandom_range(0,3)]); 
                  	    	    reg_blk.RxTx1.write(status, reg_blk.RxTx0.RxTx.value[31:0]); 
                  	    	    reg_blk.RxTx2.write(status, reg_blk.RxTx0.RxTx.value[31:0]); 
                  	    	    reg_blk.RxTx3.write(status, reg_blk.RxTx0.RxTx.value[31:0]); 
	    		        end
	    		        else begin
				    reg_blk.RxTx0.update(status); 
            		            reg_blk.RxTx1.update(status); 
            		            reg_blk.RxTx2.update(status); 
            		            reg_blk.RxTx3.update(status); 
	    		        end

            		        // writing data to DIVIDER registers
                      	        //this.randomize();
                      	        reg_blk.DIVIDER.write(status,divider_val);

            		        // writing data to ctrl register
	    		        reg_blk.CTRL.CHAR_LEN.set(char_len);
	    		        reg_blk.CTRL.LSB.set(lsb);
	    		        reg_blk.CTRL.Tx_NEG.set(tx_neg);
            		        reg_blk.CTRL.Rx_NEG.set(!reg_blk.CTRL.Tx_NEG.value[0]);
	    		        reg_blk.CTRL.IE.set(ie);
	    		        reg_blk.CTRL.ASS.set(ass);
            		        reg_blk.CTRL.GO_BSY.set(0);
            		        reg_blk.CTRL.update(status);

            		        // writing data to SS register
            		        apb_write(.rnd(0), .addr(32'h18));

            		        fork
            		            begin
            		                reg_blk.CTRL.GO_BSY.set(1);
            		                reg_blk.CTRL.update(status);
            		                -> trns_started;
            		            end
            		            begin
				    if(char_len == 0 && rnd_tx_rx_data) miso_data_drive(.rnd(0), .data({4{reg_blk.RxTx0.RxTx.value[31:0]}}));
            		                else miso_data_drive(.rnd(1), .data({4{32'hffff_ffff}})); 
            		            end
            		            begin
            		                @(trns_started);
            		                do begin
            		                    reg_blk.CTRL.read(status,value);
            		                end while(reg_blk.CTRL.GO_BSY.value[0] == 1'b1);
            		                if(reg_blk.CTRL.ASS.value[0] == 0) begin
            		                    reg_blk.SS.write(status, 32'h0);
            		                end
            		            end                
            		        join
            		        
            		        reg_blk.RxTx0.read(status,value); 
            		        reg_blk.RxTx1.read(status,value); 
            		        reg_blk.RxTx2.read(status,value); 
            		        reg_blk.RxTx3.read(status,value);
            		        reg_blk.DIVIDER.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            		        reg_blk.SS.mirror(status,UVM_CHECK,.path(UVM_FRONTDOOR)); 
            		        reg_blk.CTRL.mirror(status, UVM_CHECK,.path(UVM_FRONTDOOR));
	            	    end
	                end
	            end
	        end
	    end
	end
	foreach(tx_rx_data_pattern[i]) begin
	    reg_blk.DIVIDER.write(status, tx_rx_data_pattern[i]);
	    reg_blk.DIVIDER.read(status,value);
	end
    endtask

endclass


