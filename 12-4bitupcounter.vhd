library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity syncc4b is
	port (
			rst: in STD_LOGIC;
			clk: in STD_LOGIC;
			q: out STD_LOGIC_VECTOR(3 downto 0)
		 );
end syncc4b;
architecture syncc4b of syncc4b is
component dff is
	port (
		d: in STD_LOGIC;
		clk: in STD_LOGIC;
		rst : in STD_LOGIC;
		q: out STD_LOGIC
		);
end component dff;
signal count : STD_LOGIC_VECTOR(3 downto 0);
begin
    process(clk)
    dff0: dff port map(not count(0),clk,rst,count(0));
    dff1: dff port map(count(1) xor count(0),clk,rst,count(1));
    dff2: dff port map(count(2) xor (count(1) and count(0)),clk,rst,count(2));
    dff3: dff port map(count(3) xor (count(2) and count(1) and count(0)),clk,rst,count(3));
	end process;
end syncc4b;