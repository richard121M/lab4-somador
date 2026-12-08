library ieee;
use ieee.std_logic_1164.all;

entity somadorCompleto is
    port(
        a, b, ci : in bit;
        co, s: out bit
    );
end somadorCompleto;

architecture behav of somadorCompleto is
begin
    co <= (a and ci) or (b and ci) or (a and b);
    s <=  ((a xnor b) and ci) or ( (a xor b) and not(ci));
end architecture behav;