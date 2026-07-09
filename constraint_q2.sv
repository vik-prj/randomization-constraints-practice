/* Ques: Write the constraints to generate random values for the following conditions-
	- declare 2 fixed arrays of size 10
	- generate unique values for both fixed arrays
	- fixed array 1 must be greater than fixed array 2
	- fixed array 2 should have at least 3 odd values */

module test;
  class q2;
    rand int fa1[10];
    rand int fa2[10];

    constraint c1 {unique{fa1}; unique{fa2};}
    constraint c2 {foreach(fa1[i]) foreach(fa2[j]) fa1[i] > fa2[j];}
    constraint c3 {fa2.sum() with (int'(item%2)) >= 3;}
    constraint c4 {foreach(fa1[i]) fa1[i] inside {[0:20]}; foreach(fa2[i]) fa2[i] inside {[0:20]};}
  endclass

  initial begin
    q2 q = new();
    assert(q.randomize);
    $display("%p", q);
  end
endmodule
