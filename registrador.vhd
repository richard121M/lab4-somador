library ieee;
use ieee.std_logic_1164.all;

entity reg6 is 
	port(
		clk : in std_logic;
		-- load(carregar)
		ld : in std_logic;
		-- valor que queremos gravar
		d :in std_logic_vector (5 downto 0);
		-- valor que esta armamzenado e que pode ser usado para saida 
		q : out std_logic_vector (5 downto 0)
	);
end reg6;
architecture rtl of reg6 is 
 signal Q_registrado : std_logic_vector(5 downto 0) :=(others => '0');
 begin 
	process (clk)
	begin
	-- registra na subida de clk e qunadi load = 1 
	if (clk'event and clk='1' and ld = '1') then
		Q_registrado <= d;
	end if;
	end process;
	q <= Q_registrado;
end architecture rtl;
		