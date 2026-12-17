library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Zamek3 is
    Port ( Clk      : in  STD_LOGIC;
           Reset    : in  STD_LOGIC;
           Key      : in  STD_LOGIC_VECTOR (7 downto 0);
           E0       : in  STD_LOGIC;
           F0       : in  STD_LOGIC;
           Key_Rdy  : in  STD_LOGIC;
           Busy     : in  STD_LOGIC;
           ASCII    : out STD_LOGIC_VECTOR (6 downto 0);
           ASCII_WE : out STD_LOGIC;
           Y        : out STD_LOGIC);
end Zamek3;

architecture Behavioral of Zamek3 is
    constant K1 : STD_LOGIC_VECTOR (7 downto 0) := X"1C";
    constant K2 : STD_LOGIC_VECTOR (7 downto 0) := X"42";
    constant K3 : STD_LOGIC_VECTOR (7 downto 0) := X"23";
    constant K4 : STD_LOGIC_VECTOR (7 downto 0) := X"42";
    constant A1 : STD_LOGIC_VECTOR (6 downto 0) := "1000001";
    constant A2 : STD_LOGIC_VECTOR (6 downto 0) := "1001011";

    type state_type is (S0, S1, S2, S3, W, S4);
    signal state, next_state : state_type := S0;
begin
    process1: process (Clk)
    begin
        if rising_edge(Clk) then
            if Reset = '1' then
                state <= S0;
            else
                state <= next_state;
            end if;
        end if;
    end process process1;

    process2: process (state, Key, E0, F0, Key_Rdy, Busy)
    begin
        next_state <= state;
        if state = W then
            if Busy = '0' then
                next_state <= S4;
            end if;
        elsif Key_Rdy = '1' and E0 = '0' then
            case state is
                when S0 =>
                    if F0 = '1' and Key = K1 then
                        next_state <= S1;
                    end if;
                when S1 =>
                    if F0 = '1' then
                        if Key = K2 then
                            next_state <= S2;
                        elsif Key = K1 then
                            next_state <= S1;
                        else
                            next_state <= S0;
                        end if;
                    end if;
                when S2 =>
                    if F0 = '1' then
                        if Key = K3 then
                            next_state <= S3;
                        elsif Key = K1 then
                            next_state <= S1;
                        else
                            next_state <= S0;
                        end if;
                    end if;
                when S3 =>
                    if F0 = '1' then
                        if Key = K4 then
                            next_state <= W;
                        elsif Key = K1 then
                            next_state <= S1;
                        else
                            next_state <= S0;
                        end if;
                    end if;
                when W =>
                    null;
                when S4 =>
                    if F0 = '0' then
                        next_state <= S0;
                    end if;
            end case;
        end if;
    end process process2;

    process3: process (state, next_state)
    begin
        Y <= '0';
        ASCII <= A1;
        ASCII_WE <= '0';
        if state = S4 then
            Y <= '1';
        end if;
        if state = W then
            ASCII <= A2;
        end if;
        if state = S3 and next_state = W then
            ASCII_WE <= '1';
        end if;
        if state = W and next_state = S4 then
            ASCII_WE <= '1';
        end if;
    end process process3;
end Behavioral;
