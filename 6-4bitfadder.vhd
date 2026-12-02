library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity adder4 is
	port (
			a,b: in STD_LOGIC_VECTOR(3 downto 0);
			cin: in STD_LOGIC;
			sum: out STD_LOGIC_VECTOR(3 downto 0);
			cout: out STD_LOGIC
		 );
end adder4;
architecture adder4 of adder4 is
component adder is
	port (
		a,b: in STD_LOGIC;
		cin: in STD_LOGIC;
		sum: out STD_LOGIC;
		cout: out STD_LOGIC
	);
end component adder;

signal temp: STD_LOGIC_VECTOR(2 downto 0);

begin
FA0: adder port map (a(0),b(0),cin,sum(0),temp(0));
FA1: adder port map (a(1),b(1),temp(0),sum(1),temp(1));
FA2: adder port map (a(2),b(2),temp(1),sum(2),temp(2));
FA3: adder port map (a(3),b(3),temp(2),sum(3),cout);
end adder4;