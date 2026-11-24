----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2026 01:06:13 PM
-- Design Name: 
-- Module Name: fp_mant_addsub - Behavioral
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

entity fp_mant_addsub is
  Port ( 
        mant_big : in std_logic_vector(23 downto 0);
        mant_small_al : in std_logic_vector(26 downto 0);
        eff_sub: in std_logic;
        mant_result: out std_logic_vector(27 downto 0)
        );
end fp_mant_addsub;

architecture Behavioral of fp_mant_addsub is

begin
    process(mant_big, mant_small_al, eff_sub)
        variable big28: unsigned(27 downto 0);
        variable small28: unsigned(27 downto 0);
        variable res28: unsigned(27 downto 0);
        
        begin
            big28 := unsigned('0' & mant_big & "000");
            small28 := unsigned('0' & mant_small_al);
            
            if eff_sub = '1' then
                res28 := big28 - small28;
            else
                res28 := big28 + small28;
            end if;
            
            mant_result <= std_logic_vector(res28);
        end process;

end Behavioral;
