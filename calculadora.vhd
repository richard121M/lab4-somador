library ieee;
use ieee.std_logic_1164.all;

entity calculadora is 
	port(
		a :in std_logic_vector(5 downto 0);
		b : in std_logic_vector(5 downto 0);
		e : in std_logic;
		sub : in std_logic;
		clk : in std_logic;
		s : out std_logic_vector(5 downto 0)
		--cout: out std_logic
	);
	end calculadora;
architecture rtl of calculadora is
	--sinal que vai ser reponsavel para saber se b<0 ou não 
	signal B_mux : std_logic_vector(5 downto 0);
	signal barramentoS : std_logic_vector(5 downto 0);
	component somador is 
		port(
			a : in std_logic_vector(5 downto 0);
			b : in std_logic_vector(5 downto 0);
			cin: in std_logic;
			s : out std_logic_vector(5 downto 0) );
	end component somador;
	
	component reg6 is 
		port(
			clk : in std_logic;
			ld : in std_logic;
			d :in std_logic_vector (5 downto 0);
			q : out std_logic_vector (5 downto 0) );
	end component reg6;
	
	
	begin
		-- determinação do valor + ou - de b
		B_mux <= not b when sub = '1' else b;
		
		--utilizando o samoador para a subtrção 
		saida : somador port map(a=> a, b=> b_mux, cin => sub, s => barramentoS);
		
		registrador : reg6 port map(clk => clk, ld => e, d => barramentoS, q => s);
		
		
end architecture rtl;
			
			