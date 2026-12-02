// A branch that ends after a nested switch is not a default branch.
// `if (a)` has no `else`, so `sv` keeps 0 on the path where `a` is 0, even though the one
// branch there is sets it to 1.
module test_branch_after_nested_switch(a, b);
  input logic a, b;
  logic sv, tm;
  always_comb begin
    sv = 1'b0;
    tm = 1'b0;
    if (a) begin
      if (b)
        tm = 1'b1;
      else
        tm = 1'b0;
      sv = 1'b1;
    end
  end

  always_comb begin
    if (^{a, b} !== 'x)
      assert(sv == a);
  end
endmodule
