
module fixed_data_out #(
    parameter [3:0] FIX_VALUE = 4'h8
)(
    output wire [3:0] DATA_OUT
);

    assign DATA_OUT = FIX_VALUE;

endmodule



// module fixed_data_out (
//     output wire [3:0] DATA_OUT
// );
// 
//     assign DATA_OUT = 4'd08;
// 
// endmodule
