library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Zamek_tb is
end Zamek_tb;

architecture Behavioral of Zamek_tb is
    component Zamek
        Port ( Clk     : in  STD_LOGIC;
               Reset   : in  STD_LOGIC;
               Key     : in  STD_LOGIC_VECTOR (7 downto 0);
               Key_Rdy : in  STD_LOGIC;
               Y       : out STD_LOGIC);
    end component;

    constant T : time := 10 ns;

    constant A : STD_LOGIC_VECTOR (7 downto 0) := X"1C";
    constant B : STD_LOGIC_VECTOR (7 downto 0) := X"42";
    constant C : STD_LOGIC_VECTOR (7 downto 0) := X"23";
    constant D : STD_LOGIC_VECTOR (7 downto 0) := X"42";

    type key_array is array (0 to 16) of STD_LOGIC_VECTOR (7 downto 0);
    constant Keys : key_array := (X"15", X"1D", A, B, C, D, X"24", X"2D",
                                  A, B, C, A, B, C, D, X"2C", X"35");

    signal Clk     : STD_LOGIC := '0';
    signal Reset   : STD_LOGIC := '0';
    signal Key     : STD_LOGIC_VECTOR (7 downto 0) := X"00";
    signal Key_Rdy : STD_LOGIC := '0';
    signal Y       : STD_LOGIC;
begin
    UUT: Zamek port map ( Clk => Clk, Reset => Reset, Key => Key, Key_Rdy => Key_Rdy, Y => Y );

    Clk <= not Clk after T / 2;

    Stim: process
    begin
        wait for T;
        Reset <= '1';
        wait for T;
        Reset <= '0';
        wait for T;
        for i in Keys'range loop
            Key <= Keys(i);
            Key_Rdy <= '1', '0' after T;
            wait for 4 * T;
            Key <= X"F0";
            Key_Rdy <= '1', '0' after T;
            wait for 2 * T;
            Key <= Keys(i);
            Key_Rdy <= '1', '0' after T;
            wait for 8 * T;
        end loop;
        wait;
    end process;
end Behavioral;
