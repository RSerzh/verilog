
```verilog
if (sel) y = 8'd0;
```

или

```verilog
if (sel) y = 8'd0;
else y = 8'd15;
```

или

```verilog
if (sel) begin
	y = 8'd0;
	x = 8'd1;
end else begin
	y = 8'd33;
	x = 8'd17;
end
```

или

```verilog
if (sel) begin
	y = 8'd0;
	x = 8'd1;
end else y = 8'd33;
```