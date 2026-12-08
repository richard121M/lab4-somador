library ieee;
use ieee.std_logic_1164.all;

entity somador is
    port(
        --- bit de selecao da operacao ---
        f , e: in bit;
        --- valores dos bits de a na operacao ---
        a0, a1, a2, a3,a4, a5 : in bit;
        
        --- valores dos bits de b na operacao ---
        b0, b1, b2, b3, b4, b5 : in bit;

        --- valores dos bits de s na operacao ---
        s0, s1, s2, s3, s4, s5: out bit
    );
end somador;

architecture main of somador is
    signal co0,co1,co2,co3,co4,co5 : bit;

	component somadorCompleto is
        port(
            a, b, ci : in bit;
            co, s: out bit
        );
	end component somadorCompleto;
	
	begin
	--soma0 : somadorCompleto port map( a => a0, b => b0, ci => f, co => co0, s => s0);
	s0 <= b0;
end architecture main;
