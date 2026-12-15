LIBRARY IEEE;
USE ieee.std_logic_1164.ALL;
ENTITY multi_tb IS
END multi_tb;
ARCHITECTURE behavior OF multi_tb IS
COMPONENT multi
PORT(
	 A ,B :in std_logic_vector(3 downto 0);
   result: out std_logic_vector(7 downto 0)
 );
END COMPONENT;
--Inputs
signal a : std_logic_vector(3 downto 0) := (others => '0');
signal b : std_logic_vector(3 downto 0) := (others => '0');
--Outputs
signal y : std_logic_vector(7 downto 0);

BEGIN

uut: multi PORT MAP (a,b,y);

stim_proc: process
begin

a <= "0010";
b <= "0011";
wait for 100 ns;
wait;
end process;
END;