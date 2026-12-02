library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity REG is
	port (
			d: in STD_LOGIC_VECTOR(3 downto 0);
			clk: in STD_LOGIC;
			en : in STD_LOGIC;
			q: out STD_LOGIC_VECTOR(3 downto 0)
		 );
end REG;
architecture REG of REG is
begin
    process(clk)
    begin
    	if rising_edge(clk) then
    		if en='1' then
    			q <= d;
    		end if;
    	end if;
    end process;
end REG;