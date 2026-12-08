<div align="center">

# LIROS | LiDAR & ROS 2

[![Repository Validation](https://github.com/b4rbos4x/LIDAR/actions/workflows/validation.yml/badge.svg)](https://github.com/b4rbos4x/LIDAR/actions/workflows/validation.yml)
[![ROS 2 Build](https://github.com/b4rbos4x/LIDAR/actions/workflows/ros2-build.yml/badge.svg)](https://github.com/b4rbos4x/LIDAR/actions/workflows/ros2-build.yml)
![ROS 2](https://img.shields.io/badge/ROS%202-Humble-blue)
![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04-orange)
![Docker](https://img.shields.io/badge/Docker-Supported-2496ED)



![LiDAR](https://img.shields.io/badge/LiDAR-LD19-teal)
![IFSP](https://img.shields.io/badge/IFSP-2026-green)
![Release](https://img.shields.io/github/v/release/b4rbos4x/LIDAR?include_prereleases)


### Desenvolvimento de Sistema de Mapeamento 2D com Sensor LiDAR e ROS 2 para Robôs Móveis Autônomos

![ROS2](https://img.shields.io/badge/ROS2-Humble-22314E?style=for-the-badge&logo=ros)
![Raspberry Pi](https://img.shields.io/badge/Raspberry_Pi-3-A22846?style=for-the-badge&logo=raspberrypi)
![Arduino](https://img.shields.io/badge/Arduino-Nano-00979D?style=for-the-badge&logo=arduino)
![Status](https://img.shields.io/badge/Status-Experimental-yellow?style=for-the-badge)

**Instituto Federal de São Paulo — Campus Cubatão**

**Iniciação Científica | 2026**

</div>

---

## Sobre o projeto

O projeto LIROS consiste no desenvolvimento e na validação
de uma plataforma experimental de robótica móvel para
mapeamento bidimensional de ambientes internos, utilizando
um sensor LiDAR integrado ao framework ROS 2.

A pesquisa busca consolidar uma infraestrutura técnica
e científica para futuros trabalhos em robótica móvel,
sistemas embarcados e navegação autônoma.

## Informações acadêmicas

| Informação | Descrição |
|---|---|
| Instituição | IFSP — Campus Cubatão |
| Curso | Engenharia de Controle e Automação |
| Pesquisador | Gustavo dos Santos Barbosa |
| Orientador | Anderson Alves de Oliveira |
| Modalidade | Iniciação Científica |
| Período | 01/03/2026 a 30/11/2026 |

## Objetivos

- Integração do sensor LiDAR LD19 ao ROS 2.
- Desenvolvimento de um sistema de mapeamento 2D.
- Comunicação distribuída entre sistemas embarcados.
- Implementação do SLAM Toolbox.
- Visualização de mapas em tempo real pelo RViz2.
- Validação experimental em ambientes internos.
- Documentação para futuros pesquisadores.
- Preparação da infraestrutura para integração com Nav2.

## Hardware

| Componente | Especificação |
|---|---|
| Processamento embarcado | Raspberry Pi 3 |
| Microcontrolador | Arduino Nano |
| Sensor | LiDAR LD19 |
| Alcance | Até 12 metros |
| Frequência de varredura | Aproximadamente 10 Hz |
| Plataforma | Robô de tração diferencial |
| Atuadores | Motores CC com encoders |
| Comunicação | Wi-Fi e USB Serial |

## Arquitetura do sistema

```mermaid
flowchart TD
    L[LiDAR LD19] --> R[Raspberry Pi 3]
    A[Arduino Nano] <--> R
    A <--> M[Motores e Encoders]
    R <-->|Wi-Fi / DDS| P[Computador de Apoio]
    P --> S[SLAM Toolbox]
    S --> V[RViz2]
    S --> O[Mapa de Ocupação 2D]
```

## Tecnologias utilizadas

- ROS 2 Humble Hawksbill
- Ubuntu 22.04 LTS
- SLAM Toolbox
- RViz2
- ros2_control
- TF2
- Python
- C++
- Arduino
- Windows / WSL2
- Git e GitHub

## Estrutura e organização do projeto LIROS

O repositório está organizado para facilitar a instalação,
manutenção, reprodução e continuidade da pesquisa.

| Diretório | Descrição |
|---|---|
| [`.github/`](.github/) | Automação e validação contínua |
| [`backup/`](backup/) | Verificação de integridade do backup |
| [`config/`](config/) | Configurações do sistema e SLAM Toolbox |
| [`dependencies/`](dependencies/) | Inventário e versionamento das dependências |
| [`docs/`](docs/) | Documentação técnica e científica |
| [`docker/`](docker/) | Ambiente isolado ROS 2 Humble |
| [`firmware/`](firmware/) | Firmware do Arduino |
| [`images/`](images/) | Diretório reservado para fotografias e diagramas |
| [`launch/`](launch/) | Diretório reservado para inicialização |
| [`maps/`](maps/) | Mapas de ocupação experimentais |
| [`results/`](results/) | Diretório reservado para resultados experimentais |
| [`scripts/`](scripts/) | Scripts de instalação, configuração e diagnóstico |
| [`src/`](src/) | Código-fonte do projeto LIROS |
| [`tutorials/`](tutorials/) | Tutoriais de instalação e utilização |

### Arquivos principais

| Arquivo | Finalidade |
|---|---|
| [`README.md`](README.md) | Apresentação geral do projeto |
| [`CHANGELOG.md`](CHANGELOG.md) | Histórico de versões |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | Orientações para contribuições |
| [`ROADMAP.md`](ROADMAP.md) | Planejamento e trabalhos futuros |
| [`.gitignore`](.gitignore) | Controle dos arquivos versionados |

### Pacote ROS 2

O código-fonte principal está localizado em
[`src/mogbe-main/`](src/mogbe-main/).

Os arquivos de inicialização ROS 2 estão disponíveis em
[`src/mogbe-main/launch/`](src/mogbe-main/launch/).


## Principais tópicos ROS 2

| Tópico | Descrição |
|---|---|
| /scan | Dados do sensor LiDAR |
| /map | Mapa de ocupação |
| /map_updates | Atualizações do mapa |
| /diff_cont/odom | Odometria |
| /tf | Transformadas dinâmicas |
| /tf_static | Transformadas estáticas |
| /pose | Estimativa de posição |
| /joint_states | Estado das articulações |

## Resultados experimentais

- Integração do LiDAR ao ecossistema ROS 2.
- Comunicação entre Raspberry Pi e computador remoto.
- Aquisição de dados com frequência próxima de 10 Hz.
- Geração de mapas de ocupação bidimensionais.
- Visualização em tempo real utilizando RViz2.
- Mapeamento parcial do ambiente interno do campus.
- Consolidação de uma plataforma experimental de pesquisa.

## Desafios técnicos

- Conflitos de comunicação serial.
- Sincronização temporal entre dispositivos.
- Atrasos nas transformadas TF.
- Limitações computacionais da Raspberry Pi 3.
- Interferências eletromagnéticas.
- Instabilidade da alimentação elétrica.
- Calibração da odometria.
- Renderização gráfica no WSL2.

## Roadmap

- [x] Integração do sensor LiDAR
- [x] Configuração do ROS 2
- [x] Comunicação distribuída
- [x] Implementação do SLAM Toolbox
- [x] Visualização pelo RViz2
- [x] Geração de mapas 2D
- [x] Validação experimental inicial
- [x] Relatório científico
- [x] Artigo científico
- [x] Publicação dos códigos neste repositório
- [ ] Aprimoramento da odometria
- [ ] Aprimoramento da alimentação elétrica
- [ ] Implementação do Nav2
- [ ] Navegação totalmente autônoma

## Produção científica

Trabalho desenvolvido no Programa de Iniciação
Científica do IFSP em 2026 e submetido ao
17º Congresso de Inovação, Ciência e Tecnologia
do IFSP (CONICT).

## Referências

- [ROS 2 Humble](https://docs.ros.org/en/humble/)
- [SLAM Toolbox](https://github.com/SteveMacenski/slam_toolbox)
- [Navigation2](https://navigation.ros.org/)
- [ros2_control](https://control.ros.org/)
- [Raspberry Pi](https://www.raspberrypi.com/)
- [Arduino](https://www.arduino.cc/)

## Autoria

**Gustavo dos Santos Barbosa**

Engenharia de Controle e Automação — IFSP

[Perfil no GitHub](https://github.com/b4rbos4x)

## Orientação

Prof. Anderson Alves de Oliveira

## Licenciamento

Licenciamento sujeito às permissões dos autores,
da instituição e dos componentes de terceiros.

---

<div align="center">

**LIROS — Robótica, Mapeamento e Inovação**

IFSP Campus Cubatão | 2026

</div>

## Acervo digital da Iniciação Científica

Os materiais complementares do projeto LIROS estão
disponíveis no Google Drive da pesquisa.

[![Google Drive](https://img.shields.io/badge/Google_Drive-Acessar_Acervo-4285F4?style=for-the-badge&logo=googledrive&logoColor=white)](https://drive.google.com/drive/u/0/folders/1-k0-AekfvJx1-rnLyAKYzY1vChZfKGRX)

O acervo complementa a documentação técnica e científica
disponibilizada neste repositório, auxiliando na continuidade
das pesquisas em robótica móvel no IFSP Campus Cubatão.

O acesso aos arquivos está sujeito às permissões do Google Drive.

## Documentação técnica e científica

| Documento | Acesso |
|---|---|
| Relatório final de Iniciação Científica | [PDF](docs/relatorio-final.pdf) |
| Guia de Funcionamento do LIROS | [Manual operacional](tutorials/Guia%20de%20Funcionamento%20do%20Lidar.docx) |
| Materiais complementares | [Google Drive](https://drive.google.com/drive/u/0/folders/1-k0-AekfvJx1-rnLyAKYzY1vChZfKGRX) |

### Manual operacional

O guia contempla:

- Conexão remota via SSH.
- Inicialização da Raspberry Pi.
- Comunicação com o Arduino.
- Integração do LiDAR LD19.
- Odometria diferencial.
- Controle remoto por teclado.
- Mapeamento com SLAM Toolbox.
- Configuração do RViz2.
- Script de inicialização automatizada.

## Backup e preservação do projeto

O backup foi preparado para facilitar a continuidade
da pesquisa por futuros bolsistas e pesquisadores.

- Data: 05/12/2026.
- Arquivo: BACKUP_IC_LIROS_2026-12-05.tar.gz
- Algoritmo de verificação: SHA-256.
- [Arquivo de verificação de integridade](backup/BACKUP_IC_LIROS_2026-12-05.sha256)

Para verificar a integridade do backup, coloque o arquivo
compactado e o arquivo SHA-256 no mesmo diretório e execute:

```bash
sha256sum -c BACKUP_IC_LIROS_2026-12-05.sha256
```

## Instalação e reprodução do projeto

### Requisitos

- Ubuntu 22.04 LTS
- ROS 2 Humble
- Python 3
- Colcon
- Raspberry Pi
- Arduino Nano
- Sensor LiDAR LD19

### Instalação do workspace

Com o ROS 2 Humble previamente instalado, execute:

    git clone https://github.com/b4rbos4x/LIDAR.git
    cd LIDAR
    bash scripts/instalar_dependencias.sh
    bash scripts/instalar_workspace.sh
    bash scripts/configurar_ambiente.sh

Após entrar novamente na sessão do Ubuntu:

    bash scripts/verificar_instalacao.sh

### Recursos técnicos

| Componente | Localização |
|---|---|
| Pacote ROS 2 | [Código-fonte](src/mogbe-main/) |
| Firmware Arduino | [Firmware](firmware/) |
| Configurações SLAM | [Configurações](config/) |
| Scripts | [Scripts](scripts/) |
| Dependências | [Dependências](dependencies/) |
| Créditos | [Licenciamento](docs/CREDITOS.md) |
| Documentação | [Scripts README](scripts/README.md) |

### Limitações

Os modelos de simulação, recursos visuais e mapas internos
permanecem preservados no backup original.

A instalação automatizada ainda necessita de validação
em Ubuntu 22.04 com ROS 2 Humble.

As revisões das dependências externas estão registradas
em dependencies/repos.lock e ainda requerem validação funcional.

## Central de documentação técnica

| Documento | Acesso |
|---|---|
| Tutoriais completos | [Tutoriais](tutorials/README.md) |
| Instalação no PC | [Tutorial 01](tutorials/01-INSTALACAO-PC.md) |
| Raspberry Pi | [Tutorial 02](tutorials/02-INSTALACAO-RASPBERRY.md) |
| LiDAR LD19 | [Tutorial 03](tutorials/03-CONFIGURACAO-LIDAR.md) |
| Arduino | [Tutorial 04](tutorials/04-CONFIGURACAO-ARDUINO.md) |
| SLAM Toolbox | [Tutorial 05](tutorials/05-MAPEAMENTO-SLAM.md) |
| Salvamento de mapas | [Tutorial 06](tutorials/06-SALVAR-MAPAS.md) |
| Arquitetura | [Arquitetura](docs/ARQUITETURA.md) |
| Solução de problemas | [Troubleshooting](docs/TROUBLESHOOTING.md) |
| Continuidade da IC | [Continuidade](docs/CONTINUIDADE.md) |

Os procedimentos documentados devem ser validados
no ambiente experimental antes da utilização definitiva.


## Manutenção e continuidade

| Documento | Finalidade |
|---|---|
| [CHANGELOG](CHANGELOG.md) | Histórico das versões |
| [CONTRIBUTING](CONTRIBUTING.md) | Orientações para contribuições |
| [ROADMAP](ROADMAP.md) | Planejamento e trabalhos futuros |
| [Validação técnica](docs/VALIDACAO.md) | Registro dos testes |
| [Arquitetura](docs/ARQUITETURA.md) | Estrutura do sistema |
| [Continuidade](docs/CONTINUIDADE.md) | Orientações aos próximos bolsistas |
| [Troubleshooting](docs/TROUBLESHOOTING.md) | Diagnóstico de problemas |
| [Tutoriais](tutorials/README.md) | Guias de instalação e operação |
| [Dependências](dependencies/README.md) | Inventário e versionamento |


## Qualidade, seguranca e reprodutibilidade

| Recurso | Descricao |
|---|---|
| [Docker](docker/Dockerfile) | Ambiente ROS 2 Humble |
| [Compilacao automatizada](.github/workflows/ros2-build.yml) | Validacao de compilacao |
| [Validacao estrutural](.github/workflows/validation.yml) | Verificacao dos arquivos |
| [Seguranca](SECURITY.md) | Politica de seguranca |
| [Licenciamento](docs/LICENCIAMENTO.md) | Direitos e licencas |
| [Simulacao](docs/SIMULACAO.md) | Recursos e limitacoes |
| [Modelos externos](dependencies/gazebo_models.txt) | Inventario de modelos |
| [Issues](https://github.com/b4rbos4x/LIDAR/issues) | Problemas e melhorias |
| [Pull Requests](https://github.com/b4rbos4x/LIDAR/pulls) | Contribuicoes |
| [Validacao tecnica](docs/VALIDACAO.md) | Registro dos testes |


A compilacao automatizada nao substitui a validacao
experimental supervisionada no hardware real.
