module test;
  class pattern;
    rand int fa[10];
    constraint c1 {foreach(fa[i]) if (i < fa.size/2)
      fa[i] == fa.size() - 2*i - 1;
                  else
                    fa[i] == 2*fa.size() - 2*i - 2;}
  endclass

  initial begin
    pattern p1 = new();
    assert(p1.randomize);
    $display("%p", p1);
  end
endmodule
