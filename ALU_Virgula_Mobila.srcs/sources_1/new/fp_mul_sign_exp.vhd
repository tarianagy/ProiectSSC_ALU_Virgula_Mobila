----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/23/2026 05:22:49 PM
-- Design Name: 
-- Module Name: fp_mul_sign_exp - Behavioral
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
use IEEE.numeric_std .ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity fp_mul_sign_exp is
  Port ( 
        sign_a: in std_logic;
        sign_b: in std_logic; 
        exp_a: in std_logic_vector(7 downto 0);
        exp_b: in std_logic_vector(7 downto 0);
        sign_res: out std_logic;
        exp_res: out integer range -127 to 383
        );
end fp_mul_sign_exp;

architecture Behavioral of fp_mul_sign_exp is

begin
    sign_res <= sign_a xor sign_b;
    exp_res <= to_integer(unsigned(exp_a)) + to_integer(unsigned(exp_b)) - 127;

end Behavioral;
