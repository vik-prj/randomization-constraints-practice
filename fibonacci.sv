module test;
  class pattern;
    rand int da[];
    rand int size;

    constraint c1 {size inside {[10:30]}; da.size == size;}
    constraint c2 {foreach(da[i]) if(i == 0)
                      da[i] == 0;
                   else if (i == 1)
                     da[i] == 1;
                   else
                     da[i] == da[i-1] + da[i-2];}
  endclass

  initial begin
    pattern p1 = new();
    assert(p1.randomize);
    $display("%p", p1);
  end
endmodule
