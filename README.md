# README - PROJETO PROCESSADOR RISC 8-BITS

## Descricao Geral

Este projeto consiste na implementacao de um processador de 8 bits com arquitetura RISC simplificada, desenvolvido em linguagem VHDL. 

## Autores

Helain Silva, Salvador de Jesus, Lucas Guilherme

## Especificacoes Tecnicas

* **Largura de Dados**: 8 bits.
* **Largura de Enderecos**: 8 bits.
* **Banco de Registradores**: 4 registradores de 8 bits cada.
* **Unidade Logica e Aritmetica (ULA)**: Realiza operacoes de soma e subtracao, com geracao de flag zero para desvios condicionais.
* **Instrucoes Suportadas**: ADD, SUB, LW, SW, BEQ e JUMP.

## Estrutura de Arquivos

* **processador.vhd**: Arquivo principal (Top-Level) que interconecta todos os componentes do sistema.
* **unidade_controle.vhd**: Decodifica o OpCode e gera os sinais de controle para o hardware.
* **ula.vhd**: Realiza os calculos matematicos e comparacoes logicas.
* **banco_de_registradores.vhd**: Gerencia o armazenamento volatil interno de dados.
* **memoria_instrucao.vhd**: Funciona como a ROM, armazenando o codigo binario do programa.
* **memoria_dados.vhd**: Funciona como a RAM, permitindo leitura e escrita de dados durante a execucao.
* **pc.vhd**: Registrador responsavel por armazenar o endereco da instrucao atual.
* **somador.vhd**: Realiza o incremento do PC e calculos de desvio.
* **mux_2x1.vhd**: Seleciona caminhos de dados baseando-se em sinais de controle.
* **extensores (3x8 e 5x8)**: Adaptam o tamanho de imediatos contidos na instrucao para o barramento de 8 bits.

## Requisitos de Software

* **Intel Quartus Prime 18.0** ou superior.
* **ModelSim-Altera** para simulacao funcional.

## Como Executar

1. Importe todos os arquivos .vhd para um novo projeto no Quartus.
2. Defina o arquivo `processador.vhd` como a entidade de nivel superior (Top-Level Entity).
3. Realize a compilacao completa do projeto para gerar a Netlist de simulacao.
4. Abra o arquivo de waveform (`.vwf`) para visualizar o comportamento dos sinais.
5. Execute a **Functional Simulation** atraves do Simulator Tool para validar a execucao das instrucoes.
