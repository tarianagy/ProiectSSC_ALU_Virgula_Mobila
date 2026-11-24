----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/23/2026 05:38:52 PM
-- Design Name: 
-- Module Name: fp_mul_mant - Behavioral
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

entity fp_mul_mant is
  Port (mant_a: in std_logic_vector(23 downto 0); 
        mant_b: in std_logic_vector(23 downto 0); 
        mant_res: out std_logic_vector(23 downto 0);
        g: out std_logic; 
        r: out std_logic; 
        s: out std_logic; 
        shift_exp: out std_logic
  );
end fp_mul_mant;

architecture Behavioral of fp_mul_mant is

signal prod: unsigned(47 downto 0); 

begin
    prod <= unsigned(mant_a) * unsigned(mant_b);
    
    process(prod)
    begin
        if prod(47) = '1' then
            shift_exp <= '1';
            mant_res <= std_logic_vector(prod(47 downto 24));
            g <= prod(23);
            r <= prod(22);
            if prod(21 downto 0) /= to_unsigned(0,22) then
                s <= '1';
            else 
                s <= '0';
           end if;
       else 
            shift_exp <= '0';
            mant_res <= std_logic_vector(prod(46 downto 23)); 
            g <= prod(22);
            r <= prod(21);
            if prod(20 downto 0) /= to_unsigned(0,21) then 
                s <= '1'; 
            else 
                s <= '0';
            end if;
     end if;
     end process;

end Behavioral;
