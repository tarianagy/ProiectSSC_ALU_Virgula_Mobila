----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/03/2026 11:04:28 AM
-- Design Name: 
-- Module Name: fp_div_mant - Behavioral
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

entity fp_div_mant is
  Port (clk: in std_logic; 
        rst: in std_logic;
        start: in std_logic;
        mant_a: in std_logic_vector(23 downto 0);
        mant_b: in std_logic_vector(23 downto 0);
        mant_res: out std_logic_vector(23 downto 0);
        g: out std_logic;
        r: out std_logic; 
        s: out std_logic; 
        shift_exp: out std_logic; 
        done: out std_logic
  );
end fp_div_mant;

architecture Behavioral of fp_div_mant is

type state_type is (IDLE,DIVIDE,FINISH);
signal state: state_type := IDLE; 

signal rest_reg: unsigned(24 downto 0);
signal divisor: unsigned(24 downto 0);
signal q: unsigned(25 downto 0);
signal count: integer range 0 to 25;

begin
    process(clk)
        variable rest_next: unsigned(24 downto 0);
        
    begin
        if rising_edge(clk) then
            if rst = '1' then
                state <= IDLE;
                rest_reg <= (others => '0');
                divisor <= (others => '0');
                q <= (others => '0');
                count <= 0;
                
                mant_res <= (others => '0');
                g <='0';
                r <= '0';
                s <= '0';
                shift_exp <= '0';
                done <= '0';
            else 
                done <= '0';
                case state is
                    when IDLE =>
                        if start = '1' then
                            divisor <= resize(unsigned(mant_b),25);
                            q <= (others => '0');
                            count <= 0;
                            
                            if unsigned(mant_b) = 0 then
                                mant_res <= (others => '0');
                                g <= '0';
                                r <= '0';
                                s <= '0';
                                shift_exp <= '0';
                                state <= FINISH;
                            else 
                                if unsigned(mant_a) < unsigned(mant_b) then
                                    rest_reg <= shift_left(resize(unsigned(mant_a),25),1);
                                    shift_exp <= '1';
                                else 
                                    rest_reg <= resize(unsigned(mant_a),25);
                                    shift_exp <= '0';
                                end if;
                                state <= DIVIDE;
                            end if;
                         end if;
                         
                    when DIVIDE => 
                            rest_next := rest_reg;
                           
                            if rest_next >= divisor then
                                rest_next := rest_next - divisor;
                                q(25 - count) <= '1';
                            else 
                                q(25 - count) <= '0';
                            end if;
                            
                           
                            if count = 25 then
                                rest_reg <= rest_next;
                                state <= FINISH;
                            else
                                rest_reg <= shift_left(rest_next, 1);
                                count <= count + 1;
                            end if;
                               
                    when FINISH =>
                            mant_res <= std_logic_vector(q(25 downto 2));
                            g <= q(1);
                            r <= q(0);
                            if rest_reg /=0 then
                                s <= '1';
                            else 
                                s <= '0';
                            end if;
                            
                            done <= '1';
                            state <= IDLE;  
               end case;
       end if;
    end if;
    
   end process;
                
end Behavioral;
