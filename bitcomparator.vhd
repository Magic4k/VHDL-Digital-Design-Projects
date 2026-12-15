library ieee;
use ieee.std_logic_1164.all;

entity bitcomparator  is 

port (A,B : in std_logic_vector (3 downto 0) ;

equal,greater,less : out std_logic );

end bitcomparator;

architecture behave of bitcomparator is 
begin 
less <= '1' when (A<B) else '0';

greater <= '1' when (A>B) else '0' ;

equal <=  '1' when (A=B) else '0' ;

end behave ;
