library ieee;
use ieee.std_logic_1164.all;


entity somador is 
	port(
		a :in std_logic_vector(5 downto 0);
		b : in std_logic_vector(5 downto 0);
		cin : in std_logic;
		s : out std_logic_vector(5 downto 0)
	);
end entity somador;
architecture rtl of  somador is 
	signal Cout : std_logic_vector(5 downto 0);
	component somador_completo is 
		port(
			a :in std_logic;
			b :in std_logic;
			ci: in std_logic;
			s :out std_logic;
			co :out std_logic
	);
	end component somador_completo;
	
	component meio_somador is 
	port(
			a :in std_logic;
			b :in std_logic;
			s :out std_logic;
			co :out std_logic
	);
	end component meio_somador;
	
	begin
	S0 : somador_completo port map (a => a(0), b => b(0), ci => cin    , co => Cout(0), s => s(0));
	S1 : somador_completo port map (a => a(1), b => b(1), ci => Cout(0), co => Cout(1), s => s(1));
	
	S2 : somador_completo port map (a => a(2), b => b(2), ci => Cout(1), co => Cout(2), s => s(2));
	S3 : somador_completo port map (a => a(3), b => b(3), ci => Cout(2), co => Cout(3), s => s(3));
	
	S4 : somador_completo port map (a => a(4), b => b(4), ci => Cout(3), co => Cout(4), s => s(4));
	S5 : somador_completo port map (a => a(5), b => b(5), ci => Cout(4), co => Cout(5), s => s(5));
end architecture rtl;