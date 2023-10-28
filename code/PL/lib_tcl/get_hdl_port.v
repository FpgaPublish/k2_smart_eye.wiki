module get_hdl_port #(
    //mode
    parameter MD_SIM_ABLE = 0,
    //number
    
    //width
    parameter WD_ERR_INFO = 4
   )(
    //system signals
    input           i_sys_clk  ,  
    input           i_sys_resetn, 
    output          o_sys_resetn, 
    
    
    input   [7:0]   i_data_port,
    output  [7:0]   o_data_port,
    //error info feedback
    input    [WD_ERR_INFO-1:0]  s_err_get_info1,
    output   [WD_ERR_INFO-1:0]  m_err_get_info1
);

endmodule