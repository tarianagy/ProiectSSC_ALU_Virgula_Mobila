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
signal res_div: std_logic_vector(31 downto 0);


signal start_div, done_div: std_logic; 
signal busy: std_logic;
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

component fp_div is
  Port (clk: in std_logic;  
        rst: in std_logic; 
        start: in std_logic; 
        a: in std_logic_vector(31 downto 0);
        b: in std_logic_vector(31 downto 0); 
        res: out std_logic_vector(31 downto 0); 
        done: out std_logic
   );
end component;
begin
c1: fp_addsub port map(a,b,op(0),res_addsubb);
c2: fp_mul port map(a,b,res_mul);
c3: fp_div port map(clk,rst,start_div,a,b,res_div,done_div);

start_div <= start when op = "11" and busy = '0' else '0';

process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                result <= (others => '0');
                done <= '0';
                busy <= '0';
            else
                done <= '0';
                if busy = '1' then
                    if done_div = '1' then
                        result <= res_div;
                        done <= '1';
                        busy <= '0';
                    end if;
                elsif start = '1' then
                     case op is 
                        when "00" => result <= res_addsubb; done <= '1';
                        when "01" => result <= res_addsubb; done <= '1';
                        when "10" => result <= res_mul; done <= '1';
                        when "11" => busy <= '1';
                        when others => result <= x"7FC00000";
                end case;    
                end if;
         end if;
      end if;
    end process;

end Behavioral;
