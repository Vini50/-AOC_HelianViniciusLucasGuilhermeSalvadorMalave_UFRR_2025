-- Unidade de Armazenamento Interno: Banco de Registradores
-- Responsável por guardar os dados temporários que a ULA processa.
-- Permite leitura simultânea de dois registradores e escrita em um.

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL; -- Necessário para converter endereços de vetor para inteiro

ENTITY banco_de_registradores IS
    
    generic( 
        N    :    integer    := 8; -- Largura de cada registrador (8 bits)
        E    :    integer    := 2  -- Bits de endereço (2 bits = 4 palavras/registradores)
    );

    PORT(
        -- Sinais de Sincronismo e Controle
        CLOCK, REG_WRITE   : IN STD_LOGIC; -- Clock e Habilitação de escrita
        
        -- Endereços de leitura e escrita
        REG1_IN, REG2_IN   : IN STD_LOGIC_VECTOR(E-1 DOWNTO 0);
        
        -- Barramento de entrada para gravação de dados
        WRITE_DATA         : IN STD_LOGIC_VECTOR(N-1 DOWNTO 0);
        
        -- Barramentos de saída para os dados lidos (Operandos para a ULA)
        REG1_OUT, REG2_OUT : OUT STD_LOGIC_VECTOR(N-1 DOWNTO 0)
    );
END banco_de_registradores;

-- Lógica de Comportamento do Banco de Registradores
ARCHITECTURE BEHAVIOR OF banco_de_registradores IS
    -- Definição da estrutura de memória como uma Matriz (ARRAY) de 4 posições x 8 bits
    TYPE memoria_array IS ARRAY(0 TO 2**E-1) OF STD_LOGIC_VECTOR(N-1 DOWNTO 0);
    
    -- Inicialização dos registradores com valor zero
    SIGNAL MEM_BANCO_REG : memoria_array    :=    (    
        "00000000", -- Registrador 00
        "00000000", -- Registrador 01
        "00000000", -- Registrador 10
        "00000000"  -- Registrador 11
    );
BEGIN
    -- Processo responsável pela gerência de leitura e escrita
    PROCESS(CLOCK, REG1_IN, REG2_IN, MEM_BANCO_REG)
    BEGIN
        -- Operação de ESCRITA SÍNCRONA: ocorre apenas na borda de subida do clock
        IF RISING_EDGE(CLOCK) THEN
            -- Verifica se a Unidade de Controle autorizou a gravação (REG_WRITE = '1')
            IF (REG_WRITE = '1') THEN
                -- Converte o endereço binário para inteiro e salva o dado no registrador alvo
                MEM_BANCO_REG(TO_INTEGER(UNSIGNED(REG1_IN))) <= WRITE_DATA;
            END IF;
        END IF;

        -- Operação de LEITURA ASSÍNCRONA: os dados são disponibilizados continuamente para a ULA
        -- Assim que o endereço (REG1_IN/REG2_IN) muda, o dado correspondente aparece na saída
        REG1_OUT <= MEM_BANCO_REG(TO_INTEGER(UNSIGNED(REG1_IN)));
        REG2_OUT <= MEM_BANCO_REG(TO_INTEGER(UNSIGNED(REG2_IN)));
        
    END PROCESS;
END;