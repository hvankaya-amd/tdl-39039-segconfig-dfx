`ifndef NOC2_NMU_MACROS
`define NOC2_NMU_MACROS

typedef enum {LOW,FULL,DBG} verbosity_t;
parameter verbosity_t VERBOSITY=DBG;

//`define PRINT(ifdef_msg,msg,verbosity_l) \
//  `ifdef ifdef_msg \
//  if(VERBOSITY>=verbosity_l) $display("%m: @%0t ",$time,msg); \
//  `else \
//    begin end \
//  `endif 
  
//  `define PRINT_MODEL(ifdef_msg,msg,verbosity_l) \
//  if( ifdef_msg) \
//  if(VERBOSITY>=verbosity_l) $display("%m: @%0t ",$time,msg);
  
  `define PRINT_NOC2_NMU_MONITOR(ifdef_msg,msg,verbosity_l) \
  if( ifdef_msg) \
  if(VERBOSITY>=verbosity_l) $display("%m :: @%0t ",$time,msg);

  `define PRINT_NOC2_NMU_MODEL(ifdef_msg,reg_handle,msg) \
  if( ifdef_msg) \
  $display("%m :: %0d :: time %0t :: REG_SRC ='d%0d ::  ",`__LINE__,$time,reg_handle.REG_SRC,msg);
 
  `define PRINT_NOC2_NMU_FATAL(reg_handle,msg) \
  if (verbosity_fatal_to_warn && ~ignore_warning) begin \
  $display("%m :: %0d :: time %0t :: REG_SRC ='d%0d ::  ",`__LINE__,$time,reg_handle.REG_SRC,msg); \
  $warning; \
  end \
  else if (~verbosity_fatal_to_warn) begin \
  $display("%m :: %0d :: time %0t :: REG_SRC ='d%0d ::  ",`__LINE__,$time,reg_handle.REG_SRC,msg); \
  $fatal; \
  end
 
  `define PRINT_NOC2_NMU_ERROR(reg_handle,msg) \
  if (verbosity_err_to_warn && ~ignore_warning) begin \
  $display("%m :: %0d :: time %0t :: REG_SRC ='d%0d ::  ",`__LINE__,$time,reg_handle.REG_SRC,msg); \
  $warning; \
  end \
  else if (~verbosity_fatal_to_warn) begin \
  $display("%m :: %0d :: time %0t :: REG_SRC ='d%0d ::  ",`__LINE__,$time,reg_handle.REG_SRC,msg); \
  $error; \
  end
 
  `define PRINT_NOC2_NMU_WARNING(reg_handle,msg) \
  if (~ignore_warning) begin \
  $display("%m :: %0d :: time %0t :: REG_SRC ='d%0d ::  ",`__LINE__,$time,reg_handle.REG_SRC,msg); \
  $warning; \
  end

 

`endif 
