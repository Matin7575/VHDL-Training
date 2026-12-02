library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity alu4 is
	port (
			a,b: in STD_LOGIC_VECTOR(3 downto 0);
			op: in STD_LOGIC_VECTOR(1 downto 0);
			result: out STD_LOGIC_VECTOR(3 downto 0);
			cout: out STD_LOGIC
		 );
end alu4;
architecture alu4 of alu4 is
component addsub4 is
	port (
		a,b: in STD_LOGIC_VECTOR(3 downto 0);
		min: in STD_LOGIC;  --for sub 1 for add 0
		sum: out STD_LOGIC_VECTOR(3 downto 0);
		cout: out STD_LOGIC
	);
end component addsub4;
signal arith_sum  : STD_LOGIC_VECTOR(3 downto 0);
signal arith_cout : STD_LOGIC;
begin
u0: addsub4 port map (a,b,op(0),arith_sum,arith_cout);
	process(all)
	begin
		case op is
			when "00" | "01" =>  --add
				cout<= arith_cout;
				result<= arith_sum;
			when "10" =>  --and
				cout<= '0';
				result<= a and b;
			when "11" =>  --or
				cout<= '0';
				result<= a or b;
			when others =>
				cout<= '0';
				result<= "0000";
		end case;
	end process;
end alu4;