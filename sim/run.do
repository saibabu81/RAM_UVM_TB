.main clear
vlog ../tb_top/top.sv +acc 
vsim -sv_seed random  -solvefaildebug=2 +UVM_TESTNAME=read_test -assertdebug top  
#vsim top  +UVM_VERBOSITY=UVM_NONE
add wave /top/in/*
add wave /top/in/reset_check_assert /top/in/data_validity_check_assert /top/in/write_check_assert /top/in/read_addr_check_assert /top/in/read_data_check_assert 
run -all
