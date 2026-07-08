module tb;
  class pattern;
    rand int fa[10];
    constraint c {foreach(fa[i])
      if(i%2==0) fa[i] == 0;
                  else fa[i] == (i+2)/2;}
  endclass

  initial begin
    pattern p1;
    p1 = new();
    assert(p1.randomize);
    $display("%p", p1);
  end
endmodule
