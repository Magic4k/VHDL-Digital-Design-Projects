library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity multi is 
   port(
   A ,B :in std_logic_vector(3 downto 0);
   result: out std_logic_vector(7 downto 0)
   );
end multi;
architecture multi_arc of multi is
   begin 
   
   result <= std_logic_vector(unsigned(A)* unsigned(B));
end multi_arc;