library ieee;
use ieee.std_logic_1164.all;
entity dff is
port(d,clk,r:in std_logic;
q:inout std_logic;
qb:out std_logic);
end dff;
architecture dff1 of dff is
begin
process(r,clk,d,q)
begin
if (r='1') then
q<='0';
elsif(clk' event and clk='1') then
q<=d;
end if;
qb<=not q;
end process;
end dff1;