library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
entity dec2x4 is
	port (
			en: in STD_LOGIC;
			sel: in STD_LOGIC_VECTOR(1 downto 0);
			y: out STD_LOGIC_VECTOR(3 downto 0)
		 );
end dec2x4;
architecture dec2x4 of dec2x4 is
begin
	process (en,sel)
	begin
		if en='0' then
			y<="0000";
		else
			case sel is
				when "00" => y<="0001";
				when "01" => y<="0010";
				when "10" => y<="0100";
				when "11" => y<="1000";
				when others => y<="0000";
			end case;
		end if;
	end process;
end architecture dec2x4