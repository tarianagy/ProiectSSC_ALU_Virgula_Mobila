----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2026 01:04:23 PM
-- Design Name: 
-- Module Name: fp_round - Behavioral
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

entity fp_round is
  Port ( mant: in std_logic_vector(23 downto 0);
         g: in std_logic;
         r: in std_logic;
         s:in std_logic;
         mant_out: out std_logic_vector(23 downto 0);
         carry: out std_logic;
         inexact: out std_logic);
end fp_round;

architecture Behavioral of fp_round is

signal round_up: std_logic;
signal sum: unsigned(24 downto 0);

begin
    round_up <= g and (r or s or mant(0));
    sum <= unsigned('0' & mant) + 1 when round_up = '1' else unsigned('0' & mant);
    carry <= sum(24);
    
    mant_out <= x"800000" when sum(24) = '1' else std_logic_vector(sum(23 downto 0));
    inexact <= g or r or s;--existaa biti eliminati nenuli => rezultatul poate fi inexact

end Behavioral;
