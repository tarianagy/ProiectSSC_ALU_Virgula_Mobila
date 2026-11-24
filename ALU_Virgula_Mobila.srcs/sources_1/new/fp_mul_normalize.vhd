----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/24/2026 12:22:02 PM
-- Design Name: 
-- Module Name: fp_mul_normalize - Behavioral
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

entity fp_mul_normalize is
  Port (
            exp_in: in integer range -127 to 383; 
            mant_in: in std_logic_vector(23 downto 0);
            shift: in std_logic;  
            g: in std_logic; 
            r: in std_logic; 
            s: in std_logic; 
            exp_out: out std_logic_vector(7 downto 0); 
            mant_out: out std_logic_vector(23 downto 0); 
            is_zero: out std_logic;  
            is_inf: out std_logic
   );
end fp_mul_normalize;

architecture Behavioral of fp_mul_normalize is

signal mant_round: std_logic_vector(23 downto 0); 
signal carry: std_logic; 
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
c1: fp_round port map (mant_in, g,r,s,mant_round,carry,open);

process(exp_in, shift,mant_round, carry)
    variable e: integer;
    begin
        e := exp_in; 
        exp_out <= (others => '0');
        mant_out <= (others => '0');
        is_zero <= '0';
        is_inf <= '0';
        
        if shift = '1' then 
            e := e + 1;
        end if; 
        
        if e < 1 then 
            is_zero <= '1';
        else 
            if carry = '1' then 
                e:=e+1;
            end if; 
            
            if e>=255 then 
                is_inf <= '1'; 
                exp_out <= x"FF";
            else 
                exp_out <= std_logic_vector(to_unsigned(e,8));
                if carry = '1' then 
                    mant_out <= x"800000";
                else 
                    mant_out <= mant_round;
                end if;
            end if;
          end if;
       
        
end process;

end Behavioral;
