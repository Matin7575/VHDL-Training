library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity mux4x1 is
	port (
			a: in STD_LOGIC;
			b: in STD_LOGIC;
			c: in STD_LOGIC;
			d: in STD_LOGIC;
			sel: in STD_LOGIC_vector(1 downto 0);
			y: out STD_LOGIC
		 );
end mux4x1;
architecture mux4x1 of mux4x1 is
begin
	with sel select y <=
	a when "00",
	b when "01",
	c when "10",
	d when "11";
end architecture mux4x1