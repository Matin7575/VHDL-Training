library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity dff is
	port (
			d: in STD_LOGIC;
			clk: in STD_LOGIC;
			en : in STD_LOGIC;
			q: out STD_LOGIC
		 );
end dff;
architecture dff of dff is
begin
    process(clk,en)
    begin
    	if rising_edge(clk) then
    		if en='1' then
    			q <= d;
    		end if;
    	end if;
    end process;
end dff;