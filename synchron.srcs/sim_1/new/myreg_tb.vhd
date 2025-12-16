library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity myreg_tb is
end myreg_tb;

architecture Behavioral of myreg_tb is

    -- Component Declaration for the Unit Under Test (UUT)
    component myreg is
        generic (
            C_S00_AXI_DATA_WIDTH : integer := 32;
            C_S00_AXI_ADDR_WIDTH : integer := 5
        );
        port (
            Input1 : in std_logic_vector(63 downto 0);
            Input3 : in std_logic_vector(0 downto 0);
            Input4 : in std_logic_vector(0 downto 0);
            Input5 : in std_logic_vector(0 downto 0);
            Input6 : in std_logic_vector(31 downto 0);
            Input7 : in std_logic_vector(31 downto 0);
            Input8 : in std_logic_vector(0 downto 0);
            s00_axi_aclk    : in std_logic;
            s00_axi_aresetn : in std_logic;
            s00_axi_awaddr  : in std_logic_vector(4 downto 0);
            s00_axi_awprot  : in std_logic_vector(2 downto 0);
            s00_axi_awvalid : in std_logic;
            s00_axi_awready : out std_logic;
            s00_axi_wdata   : in std_logic_vector(31 downto 0);
            s00_axi_wstrb   : in std_logic_vector(3 downto 0);
            s00_axi_wvalid  : in std_logic;
            s00_axi_wready  : out std_logic;
            s00_axi_bresp   : out std_logic_vector(1 downto 0);
            s00_axi_bvalid  : out std_logic;
            s00_axi_bready  : in std_logic;
            s00_axi_araddr  : in std_logic_vector(4 downto 0);
            s00_axi_arprot  : in std_logic_vector(2 downto 0);
            s00_axi_arvalid : in std_logic;
            s00_axi_arready : out std_logic;
            s00_axi_rdata   : out std_logic_vector(31 downto 0);
            s00_axi_rresp   : out std_logic_vector(1 downto 0);
            s00_axi_rvalid  : out std_logic;
            s00_axi_rready  : in std_logic
        );
    end component;

    -- Clock and Reset
    signal clk : std_logic := '0';
    signal resetn : std_logic := '0';
    
    -- Hardware Inputs (simulating GPS system outputs)
    signal input1_sig : std_logic_vector(63 downto 0) := (others => '0');
    signal input3_sig : std_logic_vector(0 downto 0) := "0";  -- holdover
    signal input4_sig : std_logic_vector(0 downto 0) := "0";  -- internal_pps
    signal input5_sig : std_logic_vector(0 downto 0) := "0";  -- pps_in
    signal input6_sig : std_logic_vector(31 downto 0) := (others => '0');  -- phase_error
    signal input7_sig : std_logic_vector(31 downto 0) := X"028F5C28";  -- nco_frequency
    signal input8_sig : std_logic_vector(0 downto 0) := "0";  -- pps_valid
    
    -- AXI Write Address Channel
    signal axi_awaddr  : std_logic_vector(4 downto 0) := (others => '0');
    signal axi_awprot  : std_logic_vector(2 downto 0) := "000";
    signal axi_awvalid : std_logic := '0';
    signal axi_awready : std_logic;
    
    -- AXI Write Data Channel
    signal axi_wdata  : std_logic_vector(31 downto 0) := (others => '0');
    signal axi_wstrb  : std_logic_vector(3 downto 0) := "1111";
    signal axi_wvalid : std_logic := '0';
    signal axi_wready : std_logic;
    
    -- AXI Write Response Channel
    signal axi_bresp  : std_logic_vector(1 downto 0);
    signal axi_bvalid : std_logic;
    signal axi_bready : std_logic := '0';
    
    -- AXI Read Address Channel
    signal axi_araddr  : std_logic_vector(4 downto 0) := (others => '0');
    signal axi_arprot  : std_logic_vector(2 downto 0) := "000";
    signal axi_arvalid : std_logic := '0';
    signal axi_arready : std_logic;
    
    -- AXI Read Data Channel
    signal axi_rdata  : std_logic_vector(31 downto 0);
    signal axi_rresp  : std_logic_vector(1 downto 0);
    signal axi_rvalid : std_logic;
    signal axi_rready : std_logic := '0';
    
    -- Clock period
    constant clk_period : time := 10 ns;  -- 100 MHz
    
    -- Simulation control
    signal sim_done : boolean := false;
    
    -- Microsecond counter (simulating hardware counter)
    signal us_counter : unsigned(63 downto 0) := (others => '0');

    -- Helper function to convert std_logic_vector to hex string
    function to_hex_string(slv : std_logic_vector) return string is
        variable hex_str : string(1 to slv'length/4);
        variable nibble : std_logic_vector(3 downto 0);
        variable hex_char : character;
    begin
        for i in 0 to (slv'length/4)-1 loop
            nibble := slv(slv'length-1-i*4 downto slv'length-4-i*4);
            case nibble is
                when "0000" => hex_char := '0';
                when "0001" => hex_char := '1';
                when "0010" => hex_char := '2';
                when "0011" => hex_char := '3';
                when "0100" => hex_char := '4';
                when "0101" => hex_char := '5';
                when "0110" => hex_char := '6';
                when "0111" => hex_char := '7';
                when "1000" => hex_char := '8';
                when "1001" => hex_char := '9';
                when "1010" => hex_char := 'A';
                when "1011" => hex_char := 'B';
                when "1100" => hex_char := 'C';
                when "1101" => hex_char := 'D';
                when "1110" => hex_char := 'E';
                when "1111" => hex_char := 'F';
                when others => hex_char := 'X';
            end case;
            hex_str(i+1) := hex_char;
        end loop;
        return hex_str;
    end function;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: myreg
        generic map (
            C_S00_AXI_DATA_WIDTH => 32,
            C_S00_AXI_ADDR_WIDTH => 5
        )
        port map (
            Input1 => input1_sig,
            Input3 => input3_sig,
            Input4 => input4_sig,
            Input5 => input5_sig,
            Input6 => input6_sig,
            Input7 => input7_sig,
            Input8 => input8_sig,
            s00_axi_aclk    => clk,
            s00_axi_aresetn => resetn,
            s00_axi_awaddr  => axi_awaddr,
            s00_axi_awprot  => axi_awprot,
            s00_axi_awvalid => axi_awvalid,
            s00_axi_awready => axi_awready,
            s00_axi_wdata   => axi_wdata,
            s00_axi_wstrb   => axi_wstrb,
            s00_axi_wvalid  => axi_wvalid,
            s00_axi_wready  => axi_wready,
            s00_axi_bresp   => axi_bresp,
            s00_axi_bvalid  => axi_bvalid,
            s00_axi_bready  => axi_bready,
            s00_axi_araddr  => axi_araddr,
            s00_axi_arprot  => axi_arprot,
            s00_axi_arvalid => axi_arvalid,
            s00_axi_arready => axi_arready,
            s00_axi_rdata   => axi_rdata,
            s00_axi_rresp   => axi_rresp,
            s00_axi_rvalid  => axi_rvalid,
            s00_axi_rready  => axi_rready
        );

    -- Clock generation
    clk_process: process
    begin
        while not sim_done loop
            clk <= '0';
            wait for clk_period/2;
            clk <= '1';
            wait for clk_period/2;
        end loop;
        wait;
    end process;

    -- Simulate hardware inputs (GPS system behavior)
    hardware_sim: process(clk)
    begin
        if rising_edge(clk) then
            if resetn = '1' then
                -- Increment microsecond counter every clock
                us_counter <= us_counter + 1;
                input1_sig <= std_logic_vector(us_counter);
                
                -- Simulate GPS PPS pulse every 100,000 cycles
                if us_counter mod 100000 = 0 then
                    input8_sig <= "1";  -- pps_valid pulse
                    input3_sig <= "0";  -- locked
                else
                    input8_sig <= "0";
                end if;
                
                -- Simulate phase error changing
                if us_counter mod 50000 = 0 then
                    input6_sig <= std_logic_vector(to_unsigned(to_integer(us_counter mod 100000), 32));
                end if;
            end if;
        end if;
    end process;

    -- Main test stimulus
    stim_proc: process
    begin
        -- Reset
        resetn <= '0';
        wait for clk_period * 10;
        resetn <= '1';
        wait for clk_period * 5;
        
        report "===== Starting AXI Register Test =====" severity note;
        
        -- Test: Read from address 0x00 (timestamp high)
        report "Reading address 0x00..." severity note;
        axi_araddr <= "00000";
        axi_arvalid <= '1';
        wait until rising_edge(clk) and axi_arready = '1';
        axi_arvalid <= '0';
        axi_rready <= '1';
        wait until rising_edge(clk) and axi_rvalid = '1';
        report "Read 0x00: " & integer'image(to_integer(unsigned(axi_rdata))) severity note;
        axi_rready <= '0';
        wait for clk_period * 2;
        
        -- Read from address 0x04 (timestamp low)
        report "Reading address 0x04..." severity note;
        axi_araddr <= "00100";
        axi_arvalid <= '1';
        wait until rising_edge(clk) and axi_arready = '1';
        axi_arvalid <= '0';
        axi_rready <= '1';
        wait until rising_edge(clk) and axi_rvalid = '1';
        report "Read 0x04: " & integer'image(to_integer(unsigned(axi_rdata))) severity note;
        axi_rready <= '0';
        wait for clk_period * 2;
        
        -- Read from address 0x0C (holdover)
        report "Reading address 0x0C (holdover)..." severity note;
        axi_araddr <= "01100";
        axi_arvalid <= '1';
        wait until rising_edge(clk) and axi_arready = '1';
        axi_arvalid <= '0';
        axi_rready <= '1';
        wait until rising_edge(clk) and axi_rvalid = '1';
        report "Read 0x0C: " & integer'image(to_integer(unsigned(axi_rdata))) severity note;
        axi_rready <= '0';
        wait for clk_period * 2;
        
        -- Read from address 0x14 (phase_error)
        report "Reading address 0x14 (phase_error)..." severity note;
        axi_araddr <= "10100";
        axi_arvalid <= '1';
        wait until rising_edge(clk) and axi_arready = '1';
        axi_arvalid <= '0';
        axi_rready <= '1';
        wait until rising_edge(clk) and axi_rvalid = '1';
        report "Read 0x14: " & integer'image(to_integer(signed(axi_rdata))) severity note;
        axi_rready <= '0';
        wait for clk_period * 2;
        
        -- Read from address 0x18 (nco_frequency)
        report "Reading address 0x18 (NCO)..." severity note;
        axi_araddr <= "11000";
        axi_arvalid <= '1';
        wait until rising_edge(clk) and axi_arready = '1';
        axi_arvalid <= '0';
        axi_rready <= '1';
        wait until rising_edge(clk) and axi_rvalid = '1';
        report "Read 0x18: 0x" & to_hex_string(axi_rdata) severity note;
        axi_rready <= '0';
        wait for clk_period * 2;
        
        -- Read from address 0x1C (pps_valid)
        report "Reading address 0x1C (pps_valid)..." severity note;
        axi_araddr <= "11100";
        axi_arvalid <= '1';
        wait until rising_edge(clk) and axi_arready = '1';
        axi_arvalid <= '0';
        axi_rready <= '1';
        wait until rising_edge(clk) and axi_rvalid = '1';
        report "Read 0x1C: " & integer'image(to_integer(unsigned(axi_rdata))) severity note;
        axi_rready <= '0';
        wait for clk_period * 2;
        
        -- Wait some time and read timestamp again
        report "Waiting 1000 cycles..." severity note;
        wait for clk_period * 1000;
        
        axi_araddr <= "00100";
        axi_arvalid <= '1';
        wait until rising_edge(clk) and axi_arready = '1';
        axi_arvalid <= '0';
        axi_rready <= '1';
        wait until rising_edge(clk) and axi_rvalid = '1';
        report "Timestamp after delay: " & integer'image(to_integer(unsigned(axi_rdata))) severity note;
        axi_rready <= '0';
        
        wait for clk_period * 10;
        
        report "===== AXI Register Test Complete =====" severity note;
        sim_done <= true;
        wait;
    end process;

end Behavioral;