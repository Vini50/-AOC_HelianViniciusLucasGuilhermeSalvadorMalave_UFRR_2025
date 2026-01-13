-- Memória de Dados (Memória RAM do Processador)
-- Este componente armazena as variáveis e dados processados durante a execução.
-- Segue a Arquitetura Harvard, possuindo barramento de dados independente da memória de instruções.

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all; -- Biblioteca para conversão de endereços em índices inteiros

ENTITY memoria_dados IS

    generic(    n    :    integer    := 8); -- Largura de dados e endereços (padrão 8 bits)
    
    port(
        -- Entrada: Endereço de memória calculado pela ULA
        endereco:    in        std_logic_vector(n-1 downto 0);
        
        -- Entrada: Dado vindo do Banco de Registradores para ser gravado (Instrução SW)
        escDado    :    in        std_logic_vector(n-1 downto 0);
        
        -- Saída: Dado lido da memória para ser enviado ao Banco de Registradores (Instrução LW)
        lerDado    :    out        std_logic_vector(n-1 downto 0);
        
        -- Sinais de Controle da Unidade de Controle
        memWrite:    in        std_logic; -- Habilita a escrita na memória
        memRead    :    in        std_logic; -- Habilita a leitura da memória
        
        -- Sinal de Sincronismo para escrita
        clk        :    in        std_logic
    );
    
END ENTITY memoria_dados;

-- Lógica de Comportamento da Memória RAM
ARCHITECTURE behavioral OF memoria_dados IS
    
    signal lerDado_temp    :    std_logic_vector(n-1 downto 0);
    
    -- Definição da estrutura física da RAM como um Array (Matriz)
    type ram is array(0 to 2**n-1) of std_logic_vector(n-1 downto 0);
    
    -- Inicialização da memória com valores padrão para testes
    signal mem_dados: ram    :=    (
        0 => "00000101", -- Posição 0: Valor 5 (decimal)
        1 => "00000111", -- Posição 1: Valor 7 (decimal)
        2 => "00000111", -- Posição 2: Valor 7 (decimal)
        
        others => (others => '0') -- Restante da memória inicializada com zero
    );
BEGIN
    
    -- Atribuição da saída de leitura
    lerDado <= lerDado_temp;
    
    -- Lógica de LEITURA COMBINACIONAL (Assíncrona)
    -- O dado é disponibilizado assim que memRead é ativado e o endereço é fornecido.
    lerDado_temp <= mem_dados(to_integer(unsigned(endereco))) when memRead = '1' else (others => 'Z');
    
    -- Processo de ESCRITA SÍNCRONA
    -- A gravação física do dado só ocorre na borda de subida do clock se memWrite estiver ativo.
    escrita:    process(clk)
    begin
        if rising_edge(clk) then
            if memWrite = '1' then
                -- Converte o vetor de endereço para inteiro e armazena o dado de entrada
                mem_dados(to_integer(unsigned(endereco))) <= escDado;
            end if;
        end if;
    end process escrita;
    
END ARCHITECTURE behavioral;