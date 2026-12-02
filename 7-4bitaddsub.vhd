library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity addsub4 is
	port (
			a,b: in STD_LOGIC_VECTOR(3 downto 0);
			min: in STD_LOGIC;  --for minus 1 for add 0
			sum: out STD_LOGIC_VECTOR(3 downto 0);
			cout: out STD_LOGIC
		 );
end addsub4;
architecture addsub4 of addsub4 is
component adder is
	port (
		a,b: in STD_LOGIC;
		cin: in STD_LOGIC;
		sum: out STD_LOGIC;
		cout: out STD_LOGIC
	);
end component adder;

signal temp: STD_LOGIC_VECTOR(2 downto 0);
signal bxm: STD_LOGIC_VECTOR(3 downto 0);

begin
bxm(0)<= b(0) xor min;
bxm(1)<= b(1) xor min;
bxm(2)<= b(2) xor min;
bxm(3)<= b(3) xor min;
FA0: adder port map (a(0),bxm(0),min,sum(0),temp(0));
FA1: adder port map (a(1),bxm(1),temp(0),sum(1),temp(1));
FA2: adder port map (a(2),bxm(2),temp(1),sum(2),temp(2));
FA3: adder port map (a(3),bxm(3),temp(2),sum(3),cout);
end addsub4;