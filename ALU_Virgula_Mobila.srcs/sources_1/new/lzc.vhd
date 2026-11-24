----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/28/2026 05:09:03 PM
-- Design Name: 
-- Module Name: lzc - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity lzc is
  generic(
    W: integer :=28
  );
  Port (v: in std_logic_vector(W-1 downto 0);
        count: out std_logic_vector(4 downto 0);
        all_zero: out std_logic
   );
end lzc;


architecture Behavioral of lzc is

begin

process(v)
    variable n: integer;    
begin
    n:=0;
    for i in W-1 downto 0 loop
        if v(i) = '0' then
            n:=n+1;
        else
            exit; 
        end if;
   end loop;
   count <= std_logic_vector(to_unsigned(n,5));

    if n=W then 
        all_zero <= '1';
    else
        all_zero <= '0';
    end if;
end process;



end Behavioral;

