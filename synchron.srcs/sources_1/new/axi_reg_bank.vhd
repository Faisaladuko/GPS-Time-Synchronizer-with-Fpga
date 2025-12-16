-- File: axi_reg_bank.vhd
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity axi_reg_bank is
    Generic (
        C_S_AXI_DATA_WIDTH : integer := 32;
        C_S_AXI_ADDR_WIDTH : integer := 6
    );
    Port (
        s_axi_aclk    : in  STD_LOGIC;
        s_axi_aresetn : in  STD_LOGIC;
        s_axi_awaddr  : in  STD_LOGIC_VECTOR(C_S_AXI_ADDR_WIDTH-1 downto 0);
        s_axi_awvalid : in  STD_LOGIC;
        s_axi_awready : out STD_LOGIC;
        s_axi_wdata   : in  STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH-1 downto 0);
        s_axi_wstrb   : in  STD_LOGIC_VECTOR(3 downto 0);
        s_axi_wvalid  : in  STD_LOGIC;
        s_axi_wready  : out STD_LOGIC;
        s_axi_bresp   : out STD_LOGIC_VECTOR(1 downto 0);
        s_axi_bvalid  : out STD_LOGIC;
        s_axi_bready  : in  STD_LOGIC;
        s_axi_araddr  : in  STD_LOGIC_VECTOR(C_S_AXI_ADDR_WIDTH-1 downto 0);
        s_axi_arvalid : in  STD_LOGIC;
        s_axi_arready : out STD_LOGIC;
        s_axi_rdata   : out STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH-1 downto 0);
        s_axi_rresp   : out STD_LOGIC_VECTOR(1 downto 0);
        s_axi_rvalid  : out STD_LOGIC;
        s_axi_rready  : in  STD_LOGIC;

        -- Custom registers
        reg_out       : out STD_LOGIC_VECTOR(511 downto 0);  -- 16 x 32-bit
        reg_in        : in  STD_LOGIC_VECTOR(511 downto 0)
    );
end axi_reg_bank;

architecture Behavioral of axi_reg_bank is
    type reg_array is array(0 to 15) of STD_LOGIC_VECTOR(31 downto 0);
    signal regs_wr : reg_array := (others => (others => '0'));
    signal regs_rd : reg_array;
begin
    -- Write logic
    process(s_axi_aclk)
    begin
        if rising_edge(s_axi_aclk) then
            if s_axi_aresetn = '0' then
                regs_wr <= (others => (others => '0'));
            elsif s_axi_wvalid = '1' and s_axi_awvalid = '1' then
                if to_integer(unsigned(s_axi_awaddr(5 downto 2))) < 16 then
                    regs_wr(to_integer(unsigned(s_axi_awaddr(5 downto 2)))) <= s_axi_wdata;
                end if;
            end if;
        end if;
    end process;

    -- Read mux
    process(s_axi_aclk)
    begin
        if rising_edge(s_axi_aclk) then
            if to_integer(unsigned(s_axi_araddr(5 downto 2))) < 16 then
                s_axi_rdata <= reg_in(32*(to_integer(unsigned(s_axi_araddr(5 downto 2)))) + 31 downto
                                      32*(to_integer(unsigned(s_axi_araddr(5 downto 2)))));
            else
                s_axi_rdata <= (others => '0');
            end if;
        end if;
    end process;

    -- AXI handshaking (simplified)
    s_axi_awready <= '1';
    s_axi_wready  <= '1';
    s_axi_bresp   <= "00";
    s_axi_bvalid  <= s_axi_wvalid when s_axi_awvalid = '1' else '0';
    s_axi_arready <= '1';
    s_axi_rresp   <= "00";
    s_axi_rvalid  <= s_axi_arvalid;

    -- Output
    gen_out: for i in 0 to 15 generate
        reg_out(32*i + 31 downto 32*i) <= regs_wr(i);
    end generate;
end Behavioral;