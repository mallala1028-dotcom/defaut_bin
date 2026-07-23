//default_bin//
module bin;
  bit[2:0]a;
  
  covergroup db;
    coverpoint a{
      bins zero={0};
      bins one={1};
      bins others=default;
    }
  endgroup
  
  db c=new();
  initial begin
    repeat(10)begin
     a= $urandom_range(0,7);
      c.sample();
      $display("a=%0d",a);
    end
  end
endmodule

  
  
