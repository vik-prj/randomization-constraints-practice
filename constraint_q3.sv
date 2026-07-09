// ques: Sum of Array Elements should be 100 and No element of array should repeat twice (No use of Unique Keyword)

module test;
  class q3;
    rand int da[];
    rand int size;

    constraint c1 {size inside {[10:40]}; da.size == size;}
    constraint c2 {foreach(da[i]) da[i] inside {[0:20]};}
    constraint c3 {da.sum() == 100;}
    constraint c4 {foreach(da[i]) foreach(da[j]) if(i != j) da[i] != da[j];}
  endclass

  initial begin
    q3 q = new();
    assert(q.randomize);
    $display("%p", q);
  end
endmodule
