----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.02.2026 00:17:30
-- Design Name: 
-- Module Name: TOLYKCODE - Behavioral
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

entity TOLYKCODE is
    Port ( x1 : in STD_LOGIC;
           x2 : in STD_LOGIC;
           x3 : in STD_LOGIC;
           x4 : in STD_LOGIC;
           y1 : out STD_LOGIC;
           y2 : out STD_LOGIC;
           y3 : out STD_LOGIC;
           y4 : out STD_LOGIC;
           y5 : out STD_LOGIC);
end TOLYKCODE;

architecture Behavioral of TOLYKCODE is
component N
        Port ( A : in  STD_LOGIC;
               Y : out STD_LOGIC);
    end component;

    component NO2
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               Y : out STD_LOGIC);
    end component;

    component O3
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               C : in  STD_LOGIC;
               Y : out STD_LOGIC);
    end component;
    component NOA22
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               C : in  STD_LOGIC;
               D : in  STD_LOGIC;
               Y : out STD_LOGIC);
    end component;
    component NAOA2
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               C : in  STD_LOGIC;
               D : in  STD_LOGIC;
               Y : out STD_LOGIC);
    end component;
    component NOA3
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               C : in  STD_LOGIC;
               D : in  STD_LOGIC;
               Y : out STD_LOGIC);
    end component;
    component GND
        Port ( Y : out STD_LOGIC);
    end component;
    signal n_x1,n_x2,n_x3,n_x4 : STD_LOGIC;
    signal naoa2_out, n_naoa2_out, n_naoa2_top : STD_LOGIC;
    signal no2_top : STD_LOGIC;
    signal no2_bot : STD_LOGIC;
    signal o3_out : STD_LOGIC;
    signal noa22_out : STD_LOGIC;
    signal bot_naoa2_out,top_naoa2_out : STD_LOGIC;
    signal noa3_out : STD_LOGIC;
    signal gnd_y3 : STD_LOGIC;
    signal no2_out : STD_LOGIC;
    
begin
    U_NOT1_X1 : N port map ( A => x1, Y => n_x1);
    
    U_NOT2_NAOA2 : N port map (A => bot_naoa2_out, Y => n_naoa2_out);
    U_NO2_TOP : NO2 port map (A => x2, B => n_x1, Y => no2_top);
    U_NO2_BOT : NO2 port map (A => x3, B => x1, Y => no2_bot);
    
    U_NOT_N_NAOA2 : N port map (A => n_naoa2_out, Y => n_naoa2_top);
    U_O3 : O3 port map ( A => n_naoa2_out, B => x1, C => x2, Y =>  o3_out);
    U_NOA22 : NOA22 port map ( A => x3, B => no2_top, C => x2, D => no2_bot, Y =>  noa22_out);
    U_NOT_X2 : N port map (A => x2, Y => n_x2);
    U_NOT_X4 : N port map (A => x4, Y => n_x4);
    U_NOT_X3 : N port map (A => x3, Y => n_x3);
    
    U_NAOA2_TOP : NAOA2 port map (A => o3_out, B => x3, C => n_naoa2_top, D => x1, Y => top_naoa2_out);
    y1 <= top_naoa2_out;
    
    U_NAOA2_BOT : NAOA2 port map (A => noa22_out, B => x4, C => n_x2, D => x1, Y => bot_naoa2_out);
    y5 <= bot_naoa2_out;
    U_NOA3 : NOA3 port map (A => n_x4, B => x1, C => n_x3, D => x2, Y => noa3_out);
    y2 <= noa3_out;
    
    U_GND : GND port map (Y => gnd_y3);
    y3 <= gnd_y3;
    
    U_NO2 : NO2 port map (A => x4, B => n_x3, Y => no2_out);
    y4 <= no2_out;
end Behavioral;
