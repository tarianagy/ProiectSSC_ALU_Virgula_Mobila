----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/28/2026 05:08:38 PM
-- Design Name: 
-- Module Name: fp_pack - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity fp_pack is
  Port (
        x: out std_logic_vector(31 downto 0);
        sign: in std_logic;
        exp: in std_logic_vector(7 downto 0);
        mantisa: in std_logic_vector(22 downto 0);
        is_zero: in std_logic;
        is_inf: in std_logic;
        is_nan: in std_logic
  
   );
end fp_pack;

architecture Behavioral of fp_pack is

begin

process(sign, exp,mantisa,is_zero, is_inf, is_nan)
    begin
        if is_nan = '1' then
            x <= x"7FC00000";
        elsif is_inf = '1' then
            x<= sign & x"FF" & "00000000000000000000000";
        elsif is_zero = '1' then
            x <= sign & x"00" & "00000000000000000000000";
        else
            x <= sign & exp & mantisa;
        end if;
    
 end process;

end Behavioral;
