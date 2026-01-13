-- Testbench para validação funcional do Processador MIPS de 8 bits
-- Este arquivo cria um cenário de teste automatizado sem necessidade de pinos físicos
library IEEE;
use IEEE.std_logic_1164.all;

-- Entidade do Testbench: note que é vazia, pois a simulação ocorre internamente
ENTITY processador_tb IS
    constant e : integer    := 2; -- Parâmetro de endereçamento (4 registradores)
    constant n : integer := 8;    -- Parâmetro de largura de dados (8 bits)
END ENTITY processador_tb;

-- Arquitetura voltada exclusivamente para simulação
ARCHITECTURE simula OF processador_tb IS
    -- Sinais de estímulo (Entradas do processador)
    signal clk_v            :    std_logic;
    signal rst_v            :    std_logic := '0'; -- Inicializa o sistema em Reset
    
    -- Sinais de observação (Saídas para monitoramento no Waveform)
    signal pc_saida_v       :    std_logic_vector(n-1 downto 0);
    signal instrucao_v      :    std_logic_vector(n-1 downto 0);
    signal reg1_v, reg2_v   :    std_logic_vector(n-1 downto 0);
    signal imed_3x8         :    std_logic_vector(n-1 downto 0);
    signal result_ula       :    std_logic_vector(n-1 downto 0);
    signal leitura_mem      :    std_logic_vector(n-1 downto 0);
    signal zero_v           :    std_logic;
    signal jump_v           :    std_logic;
    signal branch_v         :    std_logic;
    signal memWrite_v       :    std_logic;
    signal memRead_v        :    std_logic;
    signal ulaop_v          :    std_logic;
    signal imed_5x8         :    std_logic_vector(n-1 downto 0);
    
    -- Definição do período do clock (50 ns equivale a uma frequência de 20 MHz)
    constant clk_period     :    time    :=    50 ns;

BEGIN
    
    -- Instanciação do Componente em Teste (DUT - Device Under Test)
    -- Conecta o processador real aos sinais gerados por este Testbench
    dut: entity work.processador 
        generic map (e, n) 
        port map(
            clk_v, rst_v, pc_saida_v, instrucao_v, reg1_v, reg2_v, 
            imed_3x8, result_ula, leitura_mem, zero_v, jump_v, 
            branch_v, memWrite_v, memRead_v, ulaop_v, imed_5x8
        );
        
    
    -- Processo responsável pela geração automática do sinal de clock
    gerar_clk: process
    begin
        clk_v <= '0';
        wait for clk_period / 2; -- Metade do tempo em nível baixo
        clk_v <= '1';
        wait for clk_period / 2; -- Metade do tempo em nível alto
    end process gerar_clk;
    
    -- Liberação do sinal de Reset para iniciar a execução do programa
    -- Como o reset é '0' ativo no componente PC, aqui ele é mantido em '1' para operar
    rst_v <= '1';
    
END ARCHITECTURE simula;