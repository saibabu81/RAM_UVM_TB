class environement extends uvm_env;

    a_agent aa;
    p_agent pa;
    scoreboard sb;
    subscriber sub;
    //Factory Registration of components
    `COMP_REG(environement)
    `COMP

    //Build Phase
    function void build_phase(uvm_phase phase);

            aa  =   a_agent      :: type_id::create("aa",this);
            pa  =   p_agent      :: type_id::create("pa",this);
            sb  =   scoreboard   :: type_id::create("sb",this);
            sub =   subscriber   :: type_id::create("sub",this);

    endfunction:build_phase

    //Connect phase
    function void connect_phase(uvm_phase phase);
            
            aa.mon1.ip_analysis_port.connect(sb.sb_analysis_imp);
            aa.mon1.ip_analysis_port.connect(sub.sub_analysis_imp);
            pa.mon2.op_put_port.connect(sb.sb_put_imp);
    endfunction:connect_phase

 
endclass:environement
