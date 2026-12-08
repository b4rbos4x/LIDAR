# Validacao tecnica do LIROS

## Objetivo

Registrar a validacao da versao disponibilizada
no repositorio GitHub.

## Ambiente de referencia

- Ubuntu 22.04 LTS
- ROS 2 Humble
- Raspberry Pi 3
- Arduino Nano
- LiDAR LD19

## Validacao estrutural

- [x] Verificacao dos arquivos obrigatorios
- [x] Sintaxe dos scripts Bash
- [x] Sintaxe dos arquivos Python
- [x] Estrutura XML e Xacro
- [ ] Links da documentacao
- [x] GitHub Actions
- [x] Integridade do backup SHA-256

## Validacao de software

- [ ] Instalacao das dependencias
- [ ] Resolucao de dependencias com rosdep
- [ ] Compilacao com colcon
- [ ] Identificacao do pacote mogbe
- [ ] Processamento do modelo URDF/Xacro
- [ ] Visualizacao no RViz2
- [ ] Verificacao dos frames TF

## Validacao experimental supervisionada

- [ ] Comunicacao PC e Raspberry Pi
- [ ] Comunicacao com Arduino
- [ ] Identificacao do LiDAR LD19
- [ ] Publicacao do topico /scan
- [ ] Verificacao da odometria
- [ ] Funcionamento do SLAM Toolbox
- [ ] Geracao do mapa de ocupacao
- [ ] Salvamento do mapa

## Registro dos testes

Data:

Responsavel:

Commit testado:

Sistema operacional:

Resultado:

Problemas encontrados:

Observacoes:

## Situacao

A validacao estrutural nao substitui os testes
de compilacao e funcionamento no hardware real.


## Auditoria estrutural de 08/12/2026

| Indicador | Resultado |
|---|---|
| Commit analisado | 97dbafe |
| Arquivos versionados | 104 |
| Commits | 12 |
| Problemas estruturais | 0 |
| GitHub Actions estrutural | 4 execucoes aprovadas |
| Backup SHA-256 | Aprovado |
| Compilacao ROS 2 | Pendente |
| Validacao experimental | Pendente |

A verificacao XML e Xacro foi estrutural.
O processamento completo do modelo ainda requer testes.


## Validacao computacional - 08/12/2026

Commit validado: `69eacd0`

### Ambiente

- Ubuntu 22.04.5 LTS
- ROS 2 Humble
- Arquitetura x86_64
- Ambiente isolado Docker
- Imagem: liros:humble

### Resultados

| Teste | Resultado |
|---|---|
| Instalacao das dependencias | Aprovado |
| Resolucao das dependencias ROS 2 | Aprovado |
| Compilacao serial | Aprovado |
| Compilacao ldlidar_stl_ros2 | Aprovado |
| Compilacao mogbe | Aprovado |
| Compilacao diffdrive_arduino | Aprovado |
| Criacao da imagem Docker | Aprovado |
| Execucao do conteiner | Aprovado |
| Identificacao dos pacotes ROS 2 | Aprovado |
| GitHub Actions estrutural | Aprovado |
| GitHub Actions compilacao | Aprovado |

### Indicadores

- Pacotes compilados: 4 de 4
- Erros de compilacao: 0
- Tempo de compilacao local: 37,4 segundos
- Tempo do job GitHub Actions: 4 minutos e 17 segundos

### Evidencias

- [Validacao estrutural](https://github.com/b4rbos4x/LIDAR/actions/runs/48101700630)
- [Compilacao ROS 2 Humble](https://github.com/b4rbos4x/LIDAR/actions/runs/48101700401)

### Limitacoes

A validacao computacional nao comprova o funcionamento
integral do hardware, a precisao do mapeamento ou a
compatibilidade de todos os ambientes de simulacao.

A validacao experimental supervisionada permanece pendente.


## Validacao complementar - 08/12/2026

| Teste | Resultado |
|---|---|
| Testes de integridade LIROS | 9/9 aprovados |
| Validacao estrutural | 0 problemas |
| Processamento Xacro padrao | Aprovado |
| Geracao URDF | Aprovada |
| check_urdf | Aprovado |
| Links do modelo | 11 |
| Juntas do modelo | 10 |
| Gazebo | 11.10.2 |
| Estrutura XML dos ambientes | 4/4 aprovados |
| Modelos externos localizados | 2/80 |
| Modelos externos nao localizados | 78/80 |
| Testes MOGBE | 1/4 aprovados |
| Testes LDLiDAR | 3/8 aprovados |
| Testes Serial | Falhas em investigacao |
| Validacao experimental | Pendente |

A autorizacao do orientador para divulgacao foi
confirmada pelo bolsista.

A revisao das licencas de terceiros permanece pendente.

A compilacao foi aprovada anteriormente, mas os
testes de qualidade ainda apresentam falhas.

A simulacao completa e a validacao fisica nao
foram comprovadas nesta etapa.
