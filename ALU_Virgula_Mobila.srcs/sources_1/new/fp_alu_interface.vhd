----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/04/2026 12:54:19 PM
-- Design Name: 
-- Module Name: fp_alu_interface - Behavioral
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

entity fp_alu_interface is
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
end fp_alu_interface;

architecture Behavioral of fp_alu_interface is

signal start_prev : std_logic; 
signal start_alu: std_logic; 
signal done_alu: std_logic;
signal busy: std_logic; 

component fp_alu is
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
end component;

begin
c1: fp_alu port map (clk, rst, start_alu, a, b, op, result, done_alu);
start_alu <= start and not start_prev and not busy;

process(clk)
begin
    if rising_edge(clk) then
        if rst = '1' then
            start_prev <= '0';
            done <= '0';
            busy <= '0';
        else 
            start_prev <= start;
            if start_alu = '1' then
                done <= '0';
                busy <= '1';
            elsif done_alu = '1' then
                done <= '1';
                busy <= '0';
           end if;
       end  if;
    end if;
end process;
            

end Behavioral;
