-- Copyright (C) 2018  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details.

-- *****************************************************************************
-- This file contains a Vhdl test bench with test vectors .The test vectors     
-- are exported from a vector file in the Quartus Waveform Editor and apply to  
-- the top level entity of the current Quartus project .The user can use this   
-- testbench to simulate his design using a third-party simulation tool .       
-- *****************************************************************************
-- Generated on "01/13/2026 09:19:51"
                                                             
-- Vhdl Test Bench(with test vectors) for design  :          processador
-- 
-- Simulation tool : 3rd Party
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY processador_vhd_vec_tst IS
END processador_vhd_vec_tst;
ARCHITECTURE processador_arch OF processador_vhd_vec_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL branch_v : STD_LOGIC;
SIGNAL clk_v : STD_LOGIC;
SIGNAL imed_3x8 : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL imed_5x8 : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL instrucao_v : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL jump_v : STD_LOGIC;
SIGNAL leitura_mem : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL memRead_v : STD_LOGIC;
SIGNAL memWrite_v : STD_LOGIC;
SIGNAL pc_saida_v : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL reg1_v : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL reg2_v : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL result_ula : STD_LOGIC_VECTOR(7 DOWNTO 0);
SIGNAL rst_v : STD_LOGIC;
SIGNAL ulaop_v : STD_LOGIC;
SIGNAL zero_v : STD_LOGIC;
COMPONENT processador
	PORT (
	branch_v : BUFFER STD_LOGIC;
	clk_v : IN STD_LOGIC;
	imed_3x8 : BUFFER STD_LOGIC_VECTOR(7 DOWNTO 0);
	imed_5x8 : BUFFER STD_LOGIC_VECTOR(7 DOWNTO 0);
	instrucao_v : BUFFER STD_LOGIC_VECTOR(7 DOWNTO 0);
	jump_v : BUFFER STD_LOGIC;
	leitura_mem : BUFFER STD_LOGIC_VECTOR(7 DOWNTO 0);
	memRead_v : BUFFER STD_LOGIC;
	memWrite_v : BUFFER STD_LOGIC;
	pc_saida_v : BUFFER STD_LOGIC_VECTOR(7 DOWNTO 0);
	reg1_v : BUFFER STD_LOGIC_VECTOR(7 DOWNTO 0);
	reg2_v : BUFFER STD_LOGIC_VECTOR(7 DOWNTO 0);
	result_ula : BUFFER STD_LOGIC_VECTOR(7 DOWNTO 0);
	rst_v : IN STD_LOGIC;
	ulaop_v : BUFFER STD_LOGIC;
	zero_v : BUFFER STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : processador
	PORT MAP (
-- list connections between master ports and signals
	branch_v => branch_v,
	clk_v => clk_v,
	imed_3x8 => imed_3x8,
	imed_5x8 => imed_5x8,
	instrucao_v => instrucao_v,
	jump_v => jump_v,
	leitura_mem => leitura_mem,
	memRead_v => memRead_v,
	memWrite_v => memWrite_v,
	pc_saida_v => pc_saida_v,
	reg1_v => reg1_v,
	reg2_v => reg2_v,
	result_ula => result_ula,
	rst_v => rst_v,
	ulaop_v => ulaop_v,
	zero_v => zero_v
	);

-- clk_v
t_prcs_clk_v: PROCESS
BEGIN
LOOP
	clk_v <= '0';
	WAIT FOR 5000 ps;
	clk_v <= '1';
	WAIT FOR 5000 ps;
	IF (NOW >= 1000000 ps) THEN WAIT; END IF;
END LOOP;
END PROCESS t_prcs_clk_v;

-- rst_v
t_prcs_rst_v: PROCESS
BEGIN
	rst_v <= '0';
	WAIT FOR 20000 ps;
	rst_v <= '1';
WAIT;
END PROCESS t_prcs_rst_v;
END processador_arch;
