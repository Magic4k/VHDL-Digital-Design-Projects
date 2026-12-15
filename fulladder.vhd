library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fulladder is 
	port ( X, Y, C_IN: in std_logic; C_OUT, SUM: out std_logic);
end fulladder;

architecture equations of fulladder is
begin
	SUM <= X XOR Y XOR C_IN;
	C_OUT <= (X AND Y) OR (X AND C_IN) OR (Y AND C_IN);
end equations;