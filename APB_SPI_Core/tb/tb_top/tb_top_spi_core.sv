`timescale 1ns/1ps
import uvm_pkg::*;
`include "uvm_macros.svh"

import test_pkg::*;

module tb_top_spi_core;

bit PCLK;

always #5 PCLK =~ PCLK;

spi_interface vif(PCLK);

spi_top DUT(
    .PCLK       (vif.PCLK      ), 
    .PRESETN    (vif.PRESETN   ), 
    .PADDR      (vif.PADDR     ), 
    .PWDATA     (vif.PWDATA    ), 
    .PRDATA     (vif.PRDATA    ), 
    .PSEL       (vif.PSEL      ),
    .PWRITE     (vif.PWRITE    ), 
    .PENABLE    (vif.PENABLE   ), 
    .PREADY     (vif.PREADY    ), 
    .PSLVERR    (vif.PSLVERR   ),
    .IRQ        (vif.IRQ       ),
    .ss_pad_o   (vif.ss_pad_o  ), 
    .sclk_pad_o (vif.sclk_pad_o), 
    .mosi_pad_o (vif.mosi_pad_o), 
    .miso_pad_i (vif.miso_pad_i) 
);

initial begin
    uvm_config_db#(virtual spi_interface)::set(null,"*","vif",vif);
    run_test("");    
end

assign vif.go_bsy = DUT.go;

//===================================================================

// assertion
int char_len_count;
int char_len;

always@(vif.sclk_pad_o or vif.PRESETN)begin
    if(!vif.PRESETN)begin
        char_len_count = 0;
    end
    else begin
        if(vif.sclk_pad_o == 1) char_len_count ++;
        //if(vif.ss_pad_o == 32'hFF) char_len_count = 0;
    end
end

always@( DUT.go or vif.PRESETN)begin
    if(!vif.PRESETN)begin
        char_len = 0;
    end
    else begin
        if(DUT.go) char_len = DUT.char_len;
        else char_len_count = 0;
    end
end

default disable iff(!vif.PRESETN);

// assertions for IRQ interrupt pin
check_IRQ_enable: assert property(@(posedge vif.PCLK) DUT.ie && $fell(DUT.go) |-> vif.IRQ until (vif.PREADY && vif.PENABLE) ##1 !vif.IRQ );
check_IRQ_disable: assert property(@(posedge vif.PCLK) !DUT.ie && $fell(DUT.go) |-> !vif.IRQ until (vif.PREADY && vif.PENABLE) ##1 !vif.IRQ );
check_IRQ_high: assert property(@(posedge vif.PCLK) $rose(vif.IRQ) |-> $fell(DUT.go));
// assertions for ss_pad_o for ass is enable or disable
check_SS_pad_o_low_go_bsy_low: assert property(@(posedge vif.PCLK) !DUT.ass && $fell(DUT.go)|-> $stable(vif.ss_pad_o));
check_SS_pad_o_low_ass_high: assert property(@(posedge vif.PCLK) DUT.ass && $fell(DUT.go)|-> !$stable(vif.ss_pad_o) && vif.ss_pad_o==32'hFF);
//check_ss_pad_o_select: assert property(@(posedge vif.PCLK) vif.PREADY && vif.PENABLE && vif.PWRITE && (vif.PADDR=='h18) |-> $countones(vif.PWDATA)==1);
check_ss_pad_o_go_bsy_high: assert property(@(posedge vif.PCLK) $rose(DUT.go) |=> $countones(DUT.ss)==1 until (char_len_count == (char_len == 0 ? 128 : char_len)) );
// char len check
check_char_len: assert property(@(posedge vif.PCLK) $fell(DUT.go) |-> $past(char_len_count) == (char_len == 0 ? 128 : char_len));
//check sclk
check_sclk: assert property(@(posedge vif.PCLK) vif.sclk_pad_o |-> DUT.go);
// assertion for IE stability
check_IE_stable: assert property(@(posedge vif.PCLK) $rose(DUT.go) |=> $stable(DUT.ie) until (char_len_count == (char_len == 0 ? 128 : char_len)) );
// assertion for ASS stability
check_ASS_stable: assert property(@(posedge vif.PCLK) $rose(DUT.go) |=> $stable(DUT.ass) until (char_len_count == (char_len == 0 ? 128 : char_len)) );
// assertion for LSB stability
check_LSB_stable: assert property(@(posedge vif.PCLK) $rose(DUT.go) |=> $stable(DUT.lsb) until (char_len_count == (char_len == 0 ? 128 : char_len)) );
// assertion for Tx_NEG and Rx_NEG stability
check_TxRx_NEG_stable: assert property(@(posedge vif.PCLK) $rose(DUT.go) |=> $stable(DUT.tx_negedge) && $stable(DUT.rx_negedge) until (char_len_count == (char_len == 0 ? 128 : char_len)) );
// assertion for CHAR_LEN stability
check_CHAR_LEN_stable: assert property(@(posedge vif.PCLK) $rose(DUT.go) |=> $stable(DUT.char_len) until (char_len_count == (char_len == 0 ? 128 : char_len)) );
// assertion for DIVIDER stability
check_DIVIDER_stable: assert property(@(posedge vif.PCLK) $rose(DUT.go) |=> $stable(DUT.divider) until (char_len_count == (char_len == 0 ? 128 : char_len)) );
//assertions for go_bsy stability
check_go_busy_high_stable: assert property(@( posedge vif.PCLK) $rose(DUT.go) |=> DUT.go until (char_len_count == (char_len == 0 ? 128 : char_len)));
//assertions for slave_select stability
check_ss_pad_o_low_stable_ass_low: assert property(@(posedge vif.PCLK) $rose(DUT.go && (vif.ss_pad_o != 32'hFF)) && DUT.ass |=> $stable(vif.ss_pad_o) until (char_len_count == (char_len == 0 ? 128 : char_len)));
check_ss_pad_o_low_stable_ass_high: assert property(@(posedge vif.PCLK) $rose(DUT.go) && !DUT.ass |=> $stable(vif.ss_pad_o) until (char_len_count == (char_len == 0 ? 128 : char_len)));

// Assertions for apb
check_penable_pready_low: assert property(@(posedge vif.PCLK) $rose(vif.PREADY) |=> $fell(vif.PREADY) && $fell(vif.PENABLE));
check_psel_penable_high_consicutive_apb_transaction: assert property( @(posedge vif.PCLK) $rose(vif.PSEL) |=> $rose(vif.PENABLE));
check_psel_penable_high_sequential_apb_transaction: assert property( @(posedge vif.PCLK) $stable(vif.PSEL) && $fell(vif.PREADY) && $fell(vif.PENABLE) |=> $rose(vif.PENABLE));

property apb_signal_stable(signal);
    @(posedge vif.PCLK) $rose(vif.PENABLE) |=> $stable(signal) until $fell(vif.PENABLE); 
endproperty

check_PSEL_stable: assert property(apb_signal_stable(vif.PSEL));
check_PENABLE_stable: assert property(apb_signal_stable(vif.PENABLE));
check_PWRITE_stable: assert property(apb_signal_stable(vif.PWRITE));
check_PADDR_stable: assert property(apb_signal_stable(vif.PADDR));
check_PWDATA_stable: assert property(apb_signal_stable(vif.PWDATA));

//===================================================================
endmodule
