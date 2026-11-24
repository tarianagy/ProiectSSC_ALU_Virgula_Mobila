----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2026 01:04:54 PM
-- Design Name: 
-- Module Name: fp_compare_swap - Behavioral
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

entity fp_compare_swap is
  Port ( 
            sign_a: in std_logic;
            exp_a: in std_logic_vector(7 downto 0);
            mant_a: in std_logic_vector (23 downto 0);
            sign_b: in std_logic;
            exp_b: in std_logic_vector(7 downto 0);
            mant_b: in std_logic_vector(23 downto 0);
            opp: in std_logic; --0 adunare 1 scadere
            
            sign_big: out std_logic;
            exp_big: out std_logic_vector(7 downto 0);
            mant_big: out std_logic_vector(23 downto 0);
            exp_small: out std_logic_vector(7 downto 0);
            mant_small: out std_logic_vector(23 downto 0);
            exp_diff: out std_logic_vector(7 downto 0); --exp_big - exp_small (>=0)
            eff_sub: out std_logic --1 = mantisele se scad efectiv    
        );
end fp_compare_swap;

architecture Behavioral of fp_compare_swap is

signal sign_b_eff : std_logic;
signal a_ge_b: std_logic;

signal e_big: std_logic_vector(7 downto 0);
signal e_small: std_logic_vector(7 downto 0);

begin

sign_b_eff <= sign_b xor opp;
eff_sub <= sign_a xor sign_b_eff;

a_ge_b <= '1' when unsigned(exp_a & mant_a) >= unsigned(exp_b & mant_b) else '0';

sign_big <= sign_a when a_ge_b ='1' else sign_b_eff;
e_big <= exp_a when a_ge_b = '1' else exp_b;
mant_big <= mant_a when a_ge_b = '1' else mant_b;

e_small <= exp_b when a_ge_b= '1' else exp_a;
mant_small <= mant_b when a_ge_b = '1' else mant_a;

exp_big <= e_big;
exp_small <= e_small;

exp_diff <= std_logic_vector(unsigned(e_big) - unsigned(e_small));

end Behavioral;
