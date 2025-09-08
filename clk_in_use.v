module clk_in_use(clkin, reset, clkout);
	output clkout;
	input clkin, reset;
	wire clkin1, clkin2, clkin3, clkin4, clkin5, clkin6, clkin7, clkin8, clkin9, clkin10, clkin11, clkin12, clkin13, clkin14, clkin15;

	divide_by_5 a(clkin, reset, clkin1);
	divide_by_5 b(clkin1, reset, clkin2);
	divide_by_5 c(clkin2, reset, clkin3);
	divide_by_5 d(clkin3, reset, clkin4);
	divide_by_5 e(clkin4, reset, clkin5);
	divide_by_5 f(clkin5, reset, clkin6);
	divide_by_5 g(clkin6, reset, clkin7);
	divide_by_5 h(clkin7, reset, clkin8);
	divide_by_5 i(clkin8, reset, clkin9);

	divide_by_2 j(clkin9, reset, clkin10);
	divide_by_2 k(clkin10, reset, clkin11);
	divide_by_2 l(clkin11, reset, clkin12);
	divide_by_2 m(clkin12, reset, clkin13);
	divide_by_2 n(clkin13, reset, clkin14);
	divide_by_2 q(clkin14, reset, clkout);

endmodule