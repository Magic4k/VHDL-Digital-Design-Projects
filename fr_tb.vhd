library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity fr_tb is
end fr_tb;

architecture test of fr_tb is

	component fr is
	port(clk,rst : in std_logic;
		 clk_out_1 : out std_logic;
		 clk_out_2 : out std_logic;
		 clk_out_3 : out std_logic;
		 counter_output:out std_logic_vector(3 downto 0)
		 );
	end component;
	
	signal clk,rst : std_logic := '0';
	signal clk_out_1 : std_logic;
	signal clk_out_2 : std_logic;
	signal clk_out_3 : std_logic;
	signal counter_output: std_logic_vector(3 downto 0);
	
	constant clk_period : time := 83 ns;
	
	begin
	uut : fr port map(clk,rst,clk_out_1,clk_out_2,clk_out_3,counter_output);
	
	process begin --clk
	clk <= '0';
	wait for clk_period/2;
	clk <= '1';
	wait for clk_period/2;
	end process;
	
	process begin --sim
	wait for 100 ns;
	rst <= '1';
	wait for 100 ns;
	rst <= '0';
	wait;
	end process;
	
end test;