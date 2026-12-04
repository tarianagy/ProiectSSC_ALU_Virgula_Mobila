----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/03/2026 09:34:35 PM
-- Design Name: 
-- Module Name: fp_div_normalize - Behavioral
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
use IEEE.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity fp_div_normalize is
  Port (exp_in: in integer range -127 to 382; 
        mant_in: std_logic_vector(23 downto 0);
        shift: in std_logic;
        g: in std_logic;
        r: in std_logic;
        s: in std_logic; 
        exp_out: out std_logic_vector(7 downto 0);
        mant_out: out std_logic_vector(23 downto 0);
        is_zero: out std_logic; 
        is_inf: out std_logic
         );
end fp_div_normalize;

architecture Behavioral of fp_div_normalize is
    signal mant_round: std_logic_vector(23 downto 0); 
    signal carry_round: std_logic; 
    component fp_round is
      Port ( mant: in std_logic_vector(23 downto 0);
             g: in std_logic;
             r: in std_logic;
             s:in std_logic;
             mant_out: out std_logic_vector(23 downto 0);
             carry: out std_logic;
             inexact: out std_logic);
    end component;
    
begin
c1: fp_round port map (mant_in, g,r,s,mant_round,carry_round,open);

process(exp_in, shift,mant_round, carry_round)
    variable e: integer;
    
begin
    e := exp_in;
    if shift = '1' then
        e := e - 1;
    end if;
    
    if carry_round = '1' then
        e := e + 1;
    end if;
    
    is_zero <= '0';
    is_inf <= '0';
    exp_out <= (others => '0');
    mant_out <= (others => '0');
    
    if e <= 0 then
        is_zero <= '1';
    elsif e>=255 then
        is_inf <= '1';
        exp_out <= x"FF";
    else
        exp_out <= std_logic_vector(to_unsigned(e,8));
        mant_out <= mant_round;
    end if;
end process;
end Behavioral;
