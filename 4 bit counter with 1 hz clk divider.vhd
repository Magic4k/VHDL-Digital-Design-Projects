library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity fr is
	port(clk,rst : in std_logic;
		 clk_out_1 : out std_logic;
		 clk_out_2 : out std_logic;
		 clk_out_3 : out std_logic;
		 counter_output:out std_logic_vector(3 downto 0)
		 );
end fr;

architecture bh of fr is

signal count_1 : integer := 1;
signal count_2 : integer := 1;
signal count_3 : integer := 1;
signal tmp_1    : std_logic := '0';
signal tmp_2    : std_logic := '0';
signal tmp_3    : std_logic := '0';
signal count: std_logic_vector(3 downto 0);

begin

process(clk,rst)
begin
if rst = '1' then
	count_1 <= 1;
	count_2 <= 1;
	count_3 <= 1;
	tmp_1 <= '0';
	tmp_2 <= '0';
	tmp_3 <= '0';
	count <="0000";
elsif rising_edge(clk) then 
	count_1 <= count_1+1;
	count_2 <= count_2+1;
	count_3 <= count_3+1;
	if (count_1 = 24000000) then 
		tmp_1 <= not (tmp_1);
		count_1<=1;
	end if;
	if (count_2 = 48000000) then 
		tmp_2 <= not (tmp_2);
		count_2<=1;
		count<=count + x"1";
	end if;
	if (count_3 = 96000000) then 
		tmp_3 <= not (tmp_3);
		count_3<=1;
	end if;
end if;
clk_out_1<= tmp_1;
clk_out_2<= tmp_2;
clk_out_3<= tmp_3;
end process;
counter_output<=count;

end bh;