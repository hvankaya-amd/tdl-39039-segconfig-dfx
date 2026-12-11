`ifndef DDR5_BFM_DC_MACROS
   `define DDR5_BFM_DC_MACROS

    `define PRINT_DC_MODEL(ifdef_msg,msg) \
    if( ifdef_msg) \
      $display("%m :: %0d :: time %0t ::  ",`__LINE__,$time,msg);
 
   `define PRINT_DC_FATAL(msg) \
   if (verbosity_fatal_to_warn && ~verbosity_disable_warning) begin \
   $display("%m :: %0d :: time %0t ::  ",`__LINE__,$time,msg); \
   $warning; \
   end \
   else if (~verbosity_fatal_to_warn) begin \
   $display("%m :: %0d :: time %0t ::  ",`__LINE__,$time,msg); \
   $fatal; \
   end
 
   `define PRINT_DC_ERROR(msg) \
   if (verbosity_err_to_warn && ~verbosity_disable_warning) begin \
   $display("%m :: %0d :: time %0t ::  ",`__LINE__,$time,msg); \
   $warning; \
   end \
   else if (~verbosity_fatal_to_warn) begin \
   $display("%m :: %0d :: time %0t ::  ",`__LINE__,$time,msg); \
   $error; \
   end
 
   `define PRINT_DC_WARNING(msg) \
   if (~verbosity_disable_warning) begin \
   $display("%m :: %0d :: time %0t ::  ",`__LINE__,$time,msg); \
   $warning; \
   end

`endif 
