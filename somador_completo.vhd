library ieee;
use ieee.std_logic_1164.all;


entity somador_completo is 
	port(
			a :in std_logic;
			b :in std_logic;
			ci: in std_logic;
			s :out std_logic;
			co :out std_logic
	);
end entity somador_completo;
architecture rtl of  somador_completo is 
	begin
		co <= (a and ci) or (b and ci) or (a and b);
		s <= ((a xnor b)and ci) or ((a xor b) and not(ci));
end architecture rtl;