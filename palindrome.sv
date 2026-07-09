module test;
  class pattern;
    rand int da[];
    rand int size;

    constraint c1 {size inside {[10:20]}; da.size == size;}
    constraint c2 {foreach(da[i]) if(i < size/2) 
                                    da[i] == da[i];
                                  else
                                    da[i] == da[size - 1 - i];
                                    }
    constraint c3 {foreach(da[i]) da[i] inside {[1:100]};}
  endclass

  initial begin
    pattern p1 = new();
    assert(p1.randomize);
    $display("%p", p1);
  end
endmodule
