library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity fulladder4bit_tb is
end fulladder4bit_tb;

architecture testing_fulladder4bit of fulladder4bit_tb is

    
    component fulladder4bit
        port ( A, B : in std_logic_vector(3 downto 0);    
               C_IN : in std_logic;
               C_OUT: out std_logic;                       
               S    : out std_logic_vector(3 downto 0));
    end component;
    
    
    signal A,B       : std_logic_vector(3 downto 0);
    signal SUM_V     : std_logic_vector(3 downto 0);
    signal cin, cout : std_logic;

   
    begin
        fa4bit_tb : fulladder4bit port map(A, B, cin, cout, SUM_V);

        process
            begin
                for value_a in 0 to 15 loop
					for value_b in 0 to 15 loop
						A <= std_logic_vector(to_unsigned(value_a, a'length));
						cin <= '0';
                        B <= std_logic_vector(to_unsigned(value_b, b'length));
                        wait for 50 ns;
                    end loop;
                end loop;

                wait for 100 ns;

                cin <= '1';
                for value_b in 0 to 15 loop
                    A <= std_logic_vector(to_unsigned(15, a'length));
                    B <= std_logic_vector(to_unsigned(value_b, b'length));
                    wait for 100 ns;
                end loop;
				wait;
            end process;
end testing_fulladder4bit;