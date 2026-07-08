module test;
//Factorial of 1st five even number
  class fact;
    rand int fa[5];
    constraint c {foreach(fa[i]) fa[i] == FACT(i*2);}

    function int FACT(int n);
      if(n <= 1 )
        FACT = 1;
      else
        FACT = n*FACT(n-1);
    endfunction
  endclass

  initial begin
    fact f1;
    f1 = new();
    assert(f1.randomize);
    $display("%p", f1);
  end

  //Factorial of 1st five odd number
  class fact;
    rand int fa[5];
    constraint c {foreach(fa[i]) fa[i] == FACT(i*2+1);}
    
    function int FACT(int n);
      if(n <= 1 )
        FACT = 1;
      else
        FACT = n*FACT(n-1);
    endfunction
  endclass

  initial begin
    fact f1;
    f1 = new();
    assert(f1.randomize);
    $display("%p", f1);
  end
  
endmodule
    

    
