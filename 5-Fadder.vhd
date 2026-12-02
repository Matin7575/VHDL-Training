library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity adder is
	port (
			a,b: in STD_LOGIC;
			cin: in STD_LOGIC;
			sum: out STD_LOGIC;
			cout: out STD_LOGIC
		 );
architecture adder of adder is
begin
sum<= a xor b xor cin;
cout<= (a and b) or (cin and (a xor b));
end adder