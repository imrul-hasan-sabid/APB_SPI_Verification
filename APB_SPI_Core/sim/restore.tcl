
# NC-Sim Command File
# TOOL:	ncsim	15.20-s044
#
#
# You can restore this configuration with:
#
#      irun -f filelist.f -access +rwc -uvm +UVM_NO_RELNOTES +UVM_TESTNAME=SPI_Mode1_test +UVM_VERBOSITY=UVM_MEDIUM -seed random -s -input restore.tcl
#

set tcl_prompt1 {puts -nonewline "ncsim> "}
set tcl_prompt2 {puts -nonewline "> "}
set vlog_format %h
set vhdl_format %v
set real_precision 6
set display_unit auto
set time_unit module
set heap_garbage_size -200
set heap_garbage_time 0
set assert_report_level note
set assert_stop_level error
set autoscope yes
set assert_1164_warnings yes
set pack_assert_off {}
set severity_pack_assert_off {note warning}
set assert_output_stop_level failed
set tcl_debug_level 0
set relax_path_name 1
set vhdl_vcdmap XX01ZX01X
set intovf_severity_level ERROR
set probe_screen_format 0
set rangecnst_severity_level ERROR
set textio_severity_level ERROR
set vital_timing_checks_on 1
set vlog_code_show_force 0
set assert_count_attempts 1
set tcl_all64 false
set tcl_runerror_exit false
set assert_report_incompletes 0
set show_force 1
set force_reset_by_reinvoke 0
set tcl_relaxed_literal 0
set probe_exclude_patterns {}
set probe_packed_limit 4k
set probe_unpacked_limit 16k
set assert_internal_msg no
set svseed 1216615862
set assert_reporting_mode 0
alias . run
alias iprof profile
alias quit exit
stop -create -name Randomize -randomize
database -open -shm -into waves.shm waves -default
probe -create -database waves tb_top_spi_core.DUT.PCLK tb_top_spi_core.DUT.PRESETN tb_top_spi_core.DUT.PWRITE tb_top_spi_core.DUT.PSEL tb_top_spi_core.DUT.PENABLE tb_top_spi_core.DUT.PADDR tb_top_spi_core.DUT.PWDATA tb_top_spi_core.DUT.PRDATA tb_top_spi_core.DUT.PREADY tb_top_spi_core.DUT.PSLVERR tb_top_spi_core.DUT.IRQ tb_top_spi_core.DUT.char_len tb_top_spi_core.DUT.divider tb_top_spi_core.DUT.ss tb_top_spi_core.DUT.go tb_top_spi_core.DUT.ie tb_top_spi_core.DUT.lsb tb_top_spi_core.DUT.neg_edge tb_top_spi_core.DUT.pos_edge tb_top_spi_core.DUT.rx tb_top_spi_core.DUT.ss_pad_o tb_top_spi_core.DUT.sclk_pad_o tb_top_spi_core.DUT.miso_pad_i tb_top_spi_core.DUT.mosi_pad_o
probe -create -database waves tb_top_spi_core.DUT.ass
probe -create -database waves tb_top_spi_core.check_SS_pad_o_low_ass_high tb_top_spi_core.check_SS_pad_o_low_go_bsy_low
probe -create -database waves tb_top_spi_core.DUT.tx_negedge tb_top_spi_core.DUT.rx_negedge
probe -create -database waves tb_top_spi_core.check_IRQ_disable tb_top_spi_core.check_IRQ_enable tb_top_spi_core.check_IRQ_high tb_top_spi_core.check_char_len tb_top_spi_core.check_ASS_stable tb_top_spi_core.check_CHAR_LEN_stable tb_top_spi_core.check_DIVIDER_stable tb_top_spi_core.check_IE_stable tb_top_spi_core.check_LSB_stable tb_top_spi_core.check_TxRx_NEG_stable tb_top_spi_core.check_go_busy_high_stable tb_top_spi_core.check_ss_pad_o_low_stable
probe -create -database waves tb_top_spi_core.DUT.PCLK tb_top_spi_core.DUT.PRESETN tb_top_spi_core.DUT.PWRITE tb_top_spi_core.DUT.PSEL tb_top_spi_core.DUT.PENABLE tb_top_spi_core.DUT.PADDR tb_top_spi_core.DUT.PWDATA tb_top_spi_core.DUT.PRDATA tb_top_spi_core.DUT.PREADY tb_top_spi_core.DUT.PSLVERR tb_top_spi_core.DUT.IRQ tb_top_spi_core.DUT.ass tb_top_spi_core.DUT.char_len tb_top_spi_core.DUT.divider tb_top_spi_core.DUT.ss tb_top_spi_core.DUT.go tb_top_spi_core.DUT.ie tb_top_spi_core.DUT.lsb tb_top_spi_core.DUT.tx_negedge tb_top_spi_core.DUT.rx_negedge tb_top_spi_core.DUT.rx tb_top_spi_core.DUT.sclk_pad_o tb_top_spi_core.DUT.ss_pad_o tb_top_spi_core.DUT.miso_pad_i tb_top_spi_core.DUT.mosi_pad_o tb_top_spi_core.check_IRQ_disable tb_top_spi_core.check_IRQ_enable tb_top_spi_core.check_IRQ_high tb_top_spi_core.check_SS_pad_o_low_ass_high tb_top_spi_core.check_SS_pad_o_low_go_bsy_low tb_top_spi_core.check_char_len tb_top_spi_core.check_ASS_stable tb_top_spi_core.check_CHAR_LEN_stable tb_top_spi_core.check_DIVIDER_stable tb_top_spi_core.check_IE_stable tb_top_spi_core.check_LSB_stable tb_top_spi_core.check_TxRx_NEG_stable tb_top_spi_core.check_go_busy_high_stable tb_top_spi_core.check_ss_pad_o_low_stable

simvision -input restore.tcl.svcf
