module test;

class pattern;
  rand int size;
  int da[];

  constraint c_size { size inside {[10:25]}; }

  function void post_randomize();
    int idx = 0;
    da = new[size];

    for (int n = 0; idx < size; n++) begin
      da[idx] = n;
      idx++;
      repeat(n) begin
        if (idx < size) da[idx] = 9;
        idx++;
      end
    end
  endfunction
endclass

initial begin
  pattern p = new();

  repeat(5) begin
    assert(p.randomize());
    foreach(p.da[i]) $write("%0d ", p.da[i]);
  	$display();
  end
end
endmodule
