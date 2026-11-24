----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2026 01:05:14 PM
-- Design Name: 
-- Module Name: fp_align - Behavioral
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
use IEEE.numeric_std.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity fp_align is
  Port (mant_small: in std_logic_vector(23 downto 0);
        exp_diff: in std_logic_vector(7 downto 0);
        aligned: out std_logic_vector(26 downto 0) --26-3 mantisa - g - r - s
        );
end fp_align;

architecture Behavioral of fp_align is

begin

    process(mant_small, exp_diff)
        variable tmp: unsigned(26 downto 0);
        variable lost: std_logic;
        variable amount: integer;
        
    begin
        tmp:=unsigned(mant_small & "000");
        
        for i in 0 to 4 loop
            if exp_diff(i) = '1' then
                amount := 2 ** i;
                lost := '0';
                
                --verif biti pierduti
                for j in 0 to 26 loop 
                    if j< amount and tmp(j) = '1' then
                        lost := '1';
                    end if;
                end loop;
                
                tmp := shift_right(tmp, amount);
                tmp(0) := tmp(0) or lost; --bit S
             end if;
        end loop;
        
        if exp_diff(7 downto 5) /= "000" then
            tmp := (others => '0');
            
            if mant_small /= x"000000" then
                tmp(0) := '1';
            end if;
        end if;
        
        aligned <= std_logic_vector(tmp);
        
     end process;

end Behavioral;
