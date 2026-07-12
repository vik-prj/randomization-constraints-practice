// Matrix 3X3 diagonal elements should be same 
module tb;
  class test;
    rand int matrix[3][3];

    constraint c1 {foreach(matrix[i]) foreach(matrix[i][j]) if(i == j) matrix[i][j] == matrix[i+1][j+1];
                   else matrix[i][j] == matrix[i][j];}
  endclass

  initial begin
    test t1 = new();
    assert(t1.randomize);
    for(int i = 0; i < 3; i++) begin
      for(int j = 0; j < 3; j++) begin
        $write("%d \t", t1.matrix[i][j]);
      end
      $display();
    end
  end
endmodule
