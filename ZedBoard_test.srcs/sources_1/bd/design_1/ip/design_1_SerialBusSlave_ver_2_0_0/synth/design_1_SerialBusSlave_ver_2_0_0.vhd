-- (c) Copyright 1995-2026 Xilinx, Inc. All rights reserved.
-- 
-- This file contains confidential and proprietary information
-- of Xilinx, Inc. and is protected under U.S. and
-- international copyright and other intellectual property
-- laws.
-- 
-- DISCLAIMER
-- This disclaimer is not a license and does not grant any
-- rights to the materials distributed herewith. Except as
-- otherwise provided in a valid license issued to you by
-- Xilinx, and to the maximum extent permitted by applicable
-- law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
-- WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
-- AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
-- BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
-- INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
-- (2) Xilinx shall not be liable (whether in contract or tort,
-- including negligence, or under any other theory of
-- liability) for any loss or damage of any kind or nature
-- related to, arising under or in connection with these
-- materials, including for any direct, or any indirect,
-- special, incidental, or consequential loss or damage
-- (including loss of data, profits, goodwill, or any type of
-- loss or damage suffered as a result of any action brought
-- by a third party) even if such damage or loss was
-- reasonably foreseeable or Xilinx had been advised of the
-- possibility of the same.
-- 
-- CRITICAL APPLICATIONS
-- Xilinx products are not designed or intended to be fail-
-- safe, or for use in any application requiring fail-safe
-- performance, such as life-support or safety devices or
-- systems, Class III medical devices, nuclear facilities,
-- applications related to the deployment of airbags, or any
-- other applications that could lead to death, personal
-- injury, or severe property or environmental damage
-- (individually and collectively, "Critical
-- Applications"). Customer assumes the sole risk and
-- liability of any use of Xilinx products in Critical
-- Applications, subject only to applicable laws and
-- regulations governing limitations on product liability.
-- 
-- THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
-- PART OF THIS FILE AT ALL TIMES.
-- 
-- DO NOT MODIFY THIS FILE.

-- IP VLNV: setcorp:user:SerialBusSlave_ver_2_0:1.0
-- IP Revision: 4

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY design_1_SerialBusSlave_ver_2_0_0 IS
  PORT (
    clk : IN STD_LOGIC;
    sbclk : IN STD_LOGIC;
    sbdatain : IN STD_LOGIC;
    sbdataout : OUT STD_LOGIC;
    addressregister : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    dataout : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
    datain : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    rw : OUT STD_LOGIC;
    dataready : OUT STD_LOGIC;
    enableaddressdevice : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    enableaddressregister : IN STD_LOGIC_VECTOR(15 DOWNTO 0)
  );
END design_1_SerialBusSlave_ver_2_0_0;

ARCHITECTURE design_1_SerialBusSlave_ver_2_0_0_arch OF design_1_SerialBusSlave_ver_2_0_0 IS
  ATTRIBUTE DowngradeIPIdentifiedWarnings : STRING;
  ATTRIBUTE DowngradeIPIdentifiedWarnings OF design_1_SerialBusSlave_ver_2_0_0_arch: ARCHITECTURE IS "yes";
  COMPONENT SerialBusSlave_ver_2_0 IS
    GENERIC (
      ADDRESS_DEVICE_BUS_WIDTH : INTEGER;
      ADDRESS_REG_BUS_WIDTH : INTEGER;
      DATA_BUS_WIDTH : INTEGER;
      COUNT_RESET : INTEGER;
      COUNT_TIMEOUT : INTEGER
    );
    PORT (
      clk : IN STD_LOGIC;
      sbclk : IN STD_LOGIC;
      sbdatain : IN STD_LOGIC;
      sbdataout : OUT STD_LOGIC;
      addressregister : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
      dataout : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
      datain : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
      rw : OUT STD_LOGIC;
      dataready : OUT STD_LOGIC;
      enableaddressdevice : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
      enableaddressregister : IN STD_LOGIC_VECTOR(15 DOWNTO 0)
    );
  END COMPONENT SerialBusSlave_ver_2_0;
  ATTRIBUTE X_CORE_INFO : STRING;
  ATTRIBUTE X_CORE_INFO OF design_1_SerialBusSlave_ver_2_0_0_arch: ARCHITECTURE IS "SerialBusSlave_ver_2_0,Vivado 2019.1";
  ATTRIBUTE CHECK_LICENSE_TYPE : STRING;
  ATTRIBUTE CHECK_LICENSE_TYPE OF design_1_SerialBusSlave_ver_2_0_0_arch : ARCHITECTURE IS "design_1_SerialBusSlave_ver_2_0_0,SerialBusSlave_ver_2_0,{}";
  ATTRIBUTE IP_DEFINITION_SOURCE : STRING;
  ATTRIBUTE IP_DEFINITION_SOURCE OF design_1_SerialBusSlave_ver_2_0_0_arch: ARCHITECTURE IS "package_project";
  ATTRIBUTE X_INTERFACE_INFO : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER : STRING;
  ATTRIBUTE X_INTERFACE_PARAMETER OF clk: SIGNAL IS "XIL_INTERFACENAME clk, FREQ_HZ 5e+07, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK1, INSERT_VIP 0";
  ATTRIBUTE X_INTERFACE_INFO OF clk: SIGNAL IS "xilinx.com:signal:clock:1.0 clk CLK";
BEGIN
  U0 : SerialBusSlave_ver_2_0
    GENERIC MAP (
      ADDRESS_DEVICE_BUS_WIDTH => 4,
      ADDRESS_REG_BUS_WIDTH => 4,
      DATA_BUS_WIDTH => 16,
      COUNT_RESET => 180,
      COUNT_TIMEOUT => 550
    )
    PORT MAP (
      clk => clk,
      sbclk => sbclk,
      sbdatain => sbdatain,
      sbdataout => sbdataout,
      addressregister => addressregister,
      dataout => dataout,
      datain => datain,
      rw => rw,
      dataready => dataready,
      enableaddressdevice => enableaddressdevice,
      enableaddressregister => enableaddressregister
    );
END design_1_SerialBusSlave_ver_2_0_0_arch;
