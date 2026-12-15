library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;
 
entity freq_divider is
port ( clk,reset: in std_logic;
Sa,Sb:in bit;
Ra,Rb,Ga,Gb,Ya,Yb : inout bit;
clock1,clock2,clock3: out std_logic);
end freq_divider;
 
architecture bhv of freq_divider is
 
signal count1,count2,count3: integer:=1;
signal tmp1,tmp2,tmp3      : std_logic := '0';
signal state,nextstate : integer range 0 to 12;

type light is (R,Y,G);

signal lightA,lightB : light;
 
begin
 process(state,Sa,Sb)
begin
     Ra<='0'; Rb<='0'; Ga<='0'; Gb<='0';
	 Ya<='0'; Yb<='0';
	 case state is 
	   when 0 to 4 =>Ga<='1'; Rb<='1';
	         nextstate <= state+1;
	   when 5 => Ga<='1'; Rb<='1';
		       if Sb ='1' then
			    nextstate<=6;
				end if;
	   when 6 => Ya <= '1'; Rb<='1';
		        nextstate<=7;
		
	   when 7 to 10 => Ra<='1'; Gb <='1';
	                nextstate<=state+1;
	   when 11 => Ra<='1'; Gb<='1';
	     if Sa ='1' or Sb ='0' then 
		    nextstate<=12;
		 end if;
	   when 12 => Ra <='1'; Yb<='1';
	      nextstate<=0;
	end case;
end process;
process(clk,reset)
begin
		if(reset='1') then
			count1<= 1;
			count2<= 1;
			count3<= 1;
			tmp1  <= '0';
			tmp2  <= '0';
			tmp3  <= '0';
			elsif(clk'event and clk='1') then
				count1 <=count1+1;
				count2 <=count2+1;
				count3 <=count3+1;

				if (count1 = 24000000) then
					tmp1 <= NOT tmp1;
					count1 <= 1;
				end if;
				if (count2 = 48000000) then
					tmp2 <= NOT tmp2;
					count2 <= 1;
				end if;
				if (count3 = 96000000) then
					tmp3 <= NOT tmp3;
					count3 <= 1;
			end if;
		end if;
	clock1 <= tmp1;
	clock2 <= tmp2;
	clock3 <= tmp3;
end process;


process(tmp1)
begin
if (tmp1'event and tmp1 = '1') then
     state<=nextstate;
end if;	
end process;

lightA <= R when Ra ='1' else
          Y when Ya ='1' else
		  G when Ga ='1' ;
		
lightB <= R when Rb ='1' else
          Y when Yb ='1' else
		  G when Gb ='1' ;
 
end bhv;