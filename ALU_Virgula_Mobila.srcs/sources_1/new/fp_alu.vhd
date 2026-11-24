----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/18/2026 09:11:04 AM
-- Design Name: 
-- Module Name: fp_alu - Behavioral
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

entity fp_alu is
  Port (
        clk: in std_logic; 
        rst: in std_logic;  
        start: in std_logic; 
        a: in std_logic_vector(31 downto 0);
        b: in std_logic_vector(31 downto 0);
        op: in std_logic_vector(1 downto 0);
        result: out std_logic_vector(31 downto 0);
        done: out std_logic
        );
end fp_alu;

architecture Behavioral of fp_alu is
signal res_addsubb: std_logic_vector(31 downto 0);
signal res_mul: std_logic_vector(31 downto 0);
signal next_result: std_logic_vector(31 downto 0);

component fp_addsub is
  Port ( a: in std_logic_vector(31 downto 0);
         b: in std_logic_vector(31 downto 0);
         op: in std_logic; 
         result: out std_logic_vector(31 downto 0)
            );
end component;

component fp_mul is
  Port (
        a: in std_logic_vector(31 downto 0);  
        b: in std_logic_vector(31 downto 0); 
        res: out std_logic_vector(31 downto 0)
   );
end component;

begin
c1: fp_addsub port map(a,b,op(0),res_addsubb);
c2: fp_mul port map(a,b,res_mul);

process(op,res_addsubb,res_mul)
begin
    case op is 
        when "00" => next_result <= res_addsubb;
        when "01" => next_result <= res_addsubb;
        when "10" => next_result <= res_mul;
        when others => next_result <= x"7FC00000";
    end case;         
end process;

process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                result <= (others => '0');
                done <= '0';
            else
                done <= '0';
                if start = '1' then
                    result <= next_result;
                    done <= '1';
                end if;
         end if;
      end if;
    end process;

end Behavioral;
