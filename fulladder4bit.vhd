library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity fulladder4bit is 
	port ( A, B  : in  std_logic_vector(3 downto 0);    
           C_IN  : in  std_logic;
		   C_OUT : out std_logic; 
           S     : out std_logic_vector(3 downto 0));
end fulladder4bit;

architecture structure of fulladder4bit is

    component fulladder
            port ( X, Y, C_IN: in  std_logic;
                   C_OUT, SUM: out std_logic);
    end component;

    signal C : std_logic_vector (2 downto 0);
    signal INV_B : std_logic_vector(3 downto 0);
begin
        INV_B <= B when C_IN = '0' else not B;
        FA0: fulladder port map (A(0), INV_B(0), C_IN, C(0),  S(0));
        FA1: fulladder port map (A(1), INV_B(1), C(0), C(1),  S(1));
        FA2: fulladder port map (A(2), INV_B(2), C(1), C(2),  S(2));
        FA3: fulladder port map (A(3), INV_B(3), C(2), C_OUT, S(3));
end structure;