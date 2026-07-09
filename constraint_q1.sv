/* Ques: Write the constraint to satisfy the following condition -
	- Declare two dynamic arrays and two int variables (even and odd) as rand
	- size of both the dynamic array should be equal and between 5 to 10
	- even variable should contain the sum of even no.s from the array
	- odd variable should contain the sum of odd no.s from the array */

module test;
  class q1;
    rand int da1[];
    rand int da2[];
    rand int even;
    rand int odd;
    rand int size;
    constraint c1 {size inside {[5:10]}; da1.size == size; da2.size == size;}
    constraint c2 {even == sum_even(da1); odd == sum_odd(da2);}
    constraint c3 {foreach(da1[i]) da1[i] inside {[0:50]}; foreach(da2[i]) da2[i] inside {[0:50]};}

    function int sum_even (input int d[]);
      sum_even = 0;
      foreach(d[i]) begin 
        if(d[i]%2 == 0) sum_even = sum_even + d[i];
      end
      return sum_even;
    endfunction

    function int sum_odd (input int d[]);
      sum_odd = 0;
      foreach(d[i]) begin
        if (d[i]%2 == 1) sum_odd = sum_odd + d[i];
      end
      return sum_odd;
    endfunction
  endclass

  initial begin
    q1 q = new();
    assert(q.randomize);
    $display("%p", q);
  end
endmodule
    
