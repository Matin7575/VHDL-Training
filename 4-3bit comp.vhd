library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity comp3 is
	port (
			a,b: in STD_LOGIC_VECTOR(2 downto 0);
			greater: out STD_LOGIC;
			equal: out STD_LOGIC;
			less: out STD_LOGIC
		 );
end comp3;
architecture comp3 of comp3 is
begin
	process (a,b)
	begin
		greater <= '0';
   		equal   <= '0';
    	less    <= '0';
		if a(2)>b(2) then
			greater<='1';
		elsif a(2)<b(2) then
			less<='1';
		elsif a(1)>b(1) then
			greater<='1';
		elsif a(1)<b(1) then
			less<='1';
		elsif a(0)>b(0) then
			greater<='1';
		elsif a(0)<b(0) then
			less<='1';
		else
			equal<='1';
		end if;	

	end process;
end architecture comp3