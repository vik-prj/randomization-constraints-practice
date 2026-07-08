module test;
  // GENERATE RANDOM REAL VALUES B/W 1.356 to 2.683
  class real_val;
    rand int n;
    constraint c {n inside {[1356:2683]};}
  endclass

  real f;

  initial begin
    real_val r1;
    r1 = new();
    repeat(10) begin
      assert(r1.randomize);
      f = (real'(r1.n))/1000;
      $display("%f", f);
    end
  end
endmodule
