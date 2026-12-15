library ieee;
use ieee.std_logic_1164.all;
use IEEE.numeric_std.all;

entity bitcomparator_tb  is

end bitcomparator_tb;

architecture tb of bitcomparator_tb is 
component bitcomparator
port (A,B : in std_logic_vector (3 downto 0) ;
equal,greater,less : out std_logic );

end component ;

 signal A,B     : std_logic_vector(3 downto 0);
 signal e,g,l : std_logic;
begin
comp1 : bitcomparator port map(A,B,e,g,l);
 process
            begin
               
                for value_a in 0 to 15 loop
                    for value_b in 0 to 15 loop
                        A <= std_logic_vector(to_unsigned(value_a, a'length));
                        B <= std_logic_vector(to_unsigned(value_b, b'length));
                        wait for 50 ns;
                    end loop;
					wait for 100 ns;

                end loop;
wait;
				 end process;

end tb;