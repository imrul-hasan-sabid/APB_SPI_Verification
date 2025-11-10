rm -rf INCA_libs
rm -rf html_* 
source /tools/script/bashrc_ius_15.2.08
source /tools/script/src_iccr_imc

if [ $3 == "gui" ]; then
  irun -f filelist.f -gui -access +rwc -uvm +UVM_NO_RELNOTES +UVM_TESTNAME=$1 +UVM_VERBOSITY=$2 -seed random
elif [ $3 == "cov" ]; then
  irun -f filelist.f -gui -access +rwc -uvm +UVM_NO_RELNOTES +UVM_TESTNAME=$1 +UVM_VERBOSITY=$2 -coverage all -covoverwrite -covtest $1 -covfile set_toggle_excludefile -nolog -bitexclude exfile -seed random
  iccr iccr_single_cov.cmd
  firefox html*/index.html &
else
  irun -f filelist.f -access +rwc -uvm +UVM_NO_RELNOTES +UVM_TESTNAME=$1 +UVM_VERBOSITY=$2 -seed random
fi
