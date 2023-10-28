proc get_hdl_port {data} {
    # data is from v file
    # -------------------------------------------------
    # scan parameter 
    set list_name_para [list]
    set list_value_para [list]
    set list_port [regexp -all -inline {\n[\s]*parameter[\s]+([\w0-9]+)[\s]*=[\s]*([0-9]+)[\s]*[,|\n]} $data]
    if {[llength $list_port] == 0} {
        puts {no parameter like parameter x = n }
    }
    puts $list_port
    for {set i 1} {$i < [expr [llength $list_port]] } {set i [expr $i + 3]} {
        set j [expr $i + 1]
        set para_name [lrange $list_port $i $i]
        puts $para_name
        set para_value [lrange $list_port $j $j]
        puts $para_value
        lappend list_name_para $para_name
        lappend list_value_para $para_value
    }
    ## --------------------------------------------------------------------
    ## scan port
    set list_name_port  [list]
    set list_width_port [list]
    
    # scan module ports 1
    set list_port [regexp -all -inline {\n[\s]*(input|output)[\s]+([\w]+)} $data]
    if {[llength $list_port] == 0} {
        puts {no input port like input <port> }
    }
    puts $list_port
    for {set i 2} {$i < [expr [llength $list_port]] } {set i [expr $i + 3]} {
        set port_name1 [lrange $list_port $i $i]
        puts $port_name1
        lappend list_name_port $port_name1
        lappend list_width_port 1
    }
    # scan module ports 2
    set list_port [regexp -all -inline {\n[\s]*(input|output)[\s]*\[([\w0-9]+)[\s]*-[\s]*1[\s]*\:[\s]*0\][\s]*([\w]+)[\s]*} $data]
    if {[llength $list_port] == 0} {
        puts {no input port like input [WD-1:0] <port> }
    }
    puts $list_port
    for {set i 2} {$i < [expr [llength $list_port]] } {set i [expr $i + 4]} {
        set j [expr $i + 1]
        set port_width2 [lrange $list_port $i $i]
        puts $port_width2
        set port_name2 [lrange $list_port $j $j]
        puts $port_name2
        lappend list_name_port $port_name2
        lappend list_width_port $port_width2
    }
    # scan ports 3
    set list_port [regexp -all -inline {\n[\s]*(input|output)[\s]*\[([0-9]+)[\s]*\:[\s]*0\][\s]*([\w]+)[\s]*} $data]
    if {[llength $list_port] == 0} {
        puts {no input port like input [n:0] <port> }
    }
    puts $list_port
    for {set i 2} {$i < [expr [llength $list_port]] } {set i [expr $i + 4]} {
        set j [expr $i + 1]
        set port_width3 [expr [lrange $list_port $i $i] + 1]
        puts $port_width3
        set port_name3 [lrange $list_port $j $j]
        puts $port_name3
        lappend list_name_port $port_name3
        lappend list_width_port $port_width3
    }
    ## --------------------------------------------------------------------
    ## add user logic to solve
    puts "==========result=========="
    puts " para name="
    puts $list_name_para
    puts " para value="
    puts $list_value_para
    puts " port name="
    puts $list_name_port
    puts " port width="
    puts $list_width_port
    puts "==========user============"
    ## add solve logic
    
    
} 
## ######################################################################
## debug by pwd data
# set v_file [open "./get_hdl_port.v" r]
# set data [read $v_file]
# close $v_file 

# get_hdl_port $data
