library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity Cyclone2 is
port
(
    clk   : in  std_logic;
    reset : in  std_logic;
    leds1 : out std_logic_vector(2 downto 0);
    leds2 : out std_logic_vector(2 downto 0)
);
end Cyclone2;

architecture rtl of Cyclone2 is

    constant CLK_FREQ  : integer := 50000000;
    constant MAX_COUNT : integer := CLK_FREQ - 1;

    signal div_count : std_logic_vector(25 downto 0) := (others => '0');
    signal clk_1hz   : std_logic := '0';
    signal state     : std_logic_vector(2 downto 0) := "000";
    signal sec_count : std_logic_vector(3 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if (rising_edge(clk)) then
            if (reset = '1') then
                div_count <= (others => '0');
                clk_1hz   <= '0';
            elsif (div_count = conv_std_logic_vector(MAX_COUNT, 26)) then
                div_count <= (others => '0');
                clk_1hz   <= '1';
            else
                div_count <= div_count + '1';
                clk_1hz   <= '0';
            end if;
        end if;
    end process;

    process(clk)
    begin
        if (rising_edge(clk)) then
            if (reset = '1') then
                state     <= "000";
                sec_count <= (others => '0');
            elsif (clk_1hz = '1') then
                case (state) is
                    when "000" =>
                        if (sec_count = conv_std_logic_vector(4, 4)) then
                            state     <= "001";
                            sec_count <= (others => '0');
                        else
                            sec_count <= sec_count + '1';
                        end if;
                    when "001" =>
                        if (sec_count = conv_std_logic_vector(1, 4)) then
                            state     <= "010";
                            sec_count <= (others => '0');
                        else
                            sec_count <= sec_count + '1';
                        end if;
                    when "010" =>
                        if (sec_count = conv_std_logic_vector(0, 4)) then
                            state     <= "011";
                            sec_count <= (others => '0');
                        else
                            sec_count <= sec_count + '1';
                        end if;
                    when "011" =>
                        if (sec_count = conv_std_logic_vector(4, 4)) then
                            state     <= "100";
                            sec_count <= (others => '0');
                        else
                            sec_count <= sec_count + '1';
                        end if;
                    when "100" =>
                        if (sec_count = conv_std_logic_vector(1, 4)) then
                            state     <= "101";
                            sec_count <= (others => '0');
                        else
                            sec_count <= sec_count + '1';
                        end if;
                    when "101" =>
                        if (sec_count = conv_std_logic_vector(0, 4)) then
                            state     <= "000";
                            sec_count <= (others => '0');
                        else
                            sec_count <= sec_count + '1';
                        end if;
                    when others =>
                        state     <= "000";
                        sec_count <= (others => '0');
                end case;
            end if;
        end if;
    end process;

    process(clk)
        begin
            if (rising_edge(clk)) then
                case (state) is
                    when "000" =>
                        leds1 <= "001";
                        leds2 <= "100";
                    when "001" =>
                        leds1 <= "010";
                        leds2 <= "100";
                    when "010" =>
                        leds1 <= "100";
                        leds2 <= "100";
                    when "011" =>
                        leds1 <= "100";
                        leds2 <= "001";
                    when "100" =>
                        leds1 <= "100";
                        leds2 <= "010";
                    when "101" =>
                        leds1 <= "100";
                        leds2 <= "100";
                    when others =>
                        leds1 <= "100";
                        leds2 <= "100";
                end case;
            end if;
        end process;
    
    end rtl;
