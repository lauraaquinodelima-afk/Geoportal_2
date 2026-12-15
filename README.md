# 🌍 GEOPORTAL PERNAMBUCO | WebQGIS Interativo

Geoportal completo, moderno e profissional desenvolvido para exploração, análise espacial e consulta interativa das camadas cartográficas do Estado de Pernambuco e da capital Recife.

---

## 🚀 Como Iniciar o Geoportal

Você tem duas formas extremamente simples de abrir o geoportal:

### 1. Início Rápido (Recomendado - 1 Clique)
Dê um duplo clique no arquivo:
```
iniciar_geoportal.bat
```
> O arquivo iniciará um servidor web leve local e abrirá automaticamente seu navegador em `http://localhost:8080/index.html`.

### 2. Abertura Direta
Dê um duplo clique diretamente no arquivo:
```
index.html
```
> O geoportal foi construído com dados pré-empacotados em `data/*.js` e bibliotecas locais em `lib/`, funcionando instantaneamente de forma **100% offline** e sem qualquer bloqueio de segurança do navegador!

---

## 🗺️ Camadas Incluídas da Pasta (`municipios`)

| Camada | Arquivo Original | Formatos no Geoportal | Descrição | Feições |
| :--- | :--- | :--- | :--- | :--- |
| **Municípios de Pernambuco (2025)** | `PE_Municipios_2025.shp` | `.shp`, `.geojson`, `.js` | Malha municipal oficial 2025 do IBGE com limites de todos os municípios de PE. | **185 municípios** |
| **Recife (Capital)** | `recife.geojson` | `.geojson`, `.js` | Limite territorial oficial do município do Recife. | **1 capital** |
| **Bairros do Recife** | `camada_recife.gpkg` | `.geojson`, `.js` | Malha detalhada dos bairros oficiais da capital pernambucana. | **94 bairros** |
| **Boa Viagem (Bairro)** | `b.v e pina\boa vi.gpkg` | `.gpkg`, `.geojson`, `.js` | Bairro oficial de Boa Viagem (Recife - PE). | **1 feição (8,34 km²)** |
| **Pina (Bairro)** | `b.v e pina\pina.gpkg` | `.gpkg`, `.geojson`, `.js` | Bairro oficial do Pina (Recife - PE). | **1 feição (6,63 km²)** |

---

## 🛰️ Mapas de Fundo (Basemaps) Disponíveis

O geoportal conta com **3 mapas de fundo principais** e 2 opções complementares com alternador visual rápido:

1. **OpenStreetMap Padrão (Ruas):** Cartografia urbana e malha viária completa.
2. **Satélite de Alta Resolução (Esri World Imagery):** Mosaico aéreo de alta fidelidade visual.
3. **CartoDB Positron (Claro / Minimalista):** Mapa neutro ideal para visualizações temáticas e relatórios.
4. **CartoDB Dark Matter (Noturno):** Mapa escuro para trabalho em ambientes com pouca luz e alto contraste.
5. **OpenTopoMap (Topografia & Relevo):** Curvas de nível e sombreado de relevo para análises geomorfológicas.

---

## ✨ Funcionalidades do Sistema (WebGIS Profissional)

- **🎨 Estilização Temática em Tempo Real:**
  - *Padrão:* Azul institucional moderno.
  - *Por Região Intermediária do IBGE:* Cores distintas para Recife, Caruaru, Garanhuns, Serra Talhada e Petrolina.
  - *Coroplético por Extensão Territorial (km²):* Gradiente em 5 classes de tamanho.
  - *Apenas Contornos:* Fundo transparente para sobreposição com imagens de satélite.
- **🎚️ Controle de Transparência:** Sliders de opacidade independentes para cada camada (0% a 100%).
- **🔍 Busca Inteligente & Autocompletar:** Localize qualquer município por nome ou código IBGE em tempo real com zoom animado suave (*flyTo*).
- **📋 Tabela de Atributos Completa (Estilo QGIS):**
  - Gaveta inferior expansível com listagem dos 185 municípios.
  - Filtro textual em tempo real.
  - Ordenação por colunas (Nome, Código IBGE, Região, Área).
  - Clique na linha para dar zoom direto no município correspondente no mapa.
  - Exportação dos dados para **CSV** e **GeoJSON**.
- **📊 Painel de Análise & Estatísticas (Dashboard):**
  - Indicadores principais (Total de municípios, Área total do estado, Maior e Menor município).
  - Gráfico de rosca: Distribuição de municípios por Região Geográfica Intermediária.
  - Gráfico de barras: Top 5 maiores municípios em área territorial.
- **📐 Ferramentas de Medição Espacial:**
  - Medição de distância linear multissegmentada (metros e quilômetros).
  - Medição de área poligonal com cálculo geodésico de alta precisão (km² e hectares).
- **📍 Ficha de Informações Flutuante:** Card detalhado ao clicar em qualquer município, com opções de *Zoom*, *Copiar Dados* e *Abrir no Google Maps*.
- **📷 Exportação & Impressão:** Captura do mapa em imagem PNG de alta resolução e layout de impressão técnico.
- **🎯 Coordenadas em Tempo Real:** Exibição contínua de Latitude e Longitude (SIRGAS 2000 / WGS84) e nível de Zoom na barra de status.
- **📥 Suporte a Novas Camadas:** Arraste e solte arquivos `.geojson` diretamente sobre o mapa para carregar dados adicionais.

---

## 📁 Estrutura de Arquivos do Projeto

```
c:\Users\lauralima\Downloads\municipios\
│
├── index.html                   # Página principal do Geoportal
├── iniciar_geoportal.bat        # Lançador de 1 clique no Windows
├── README.md                    # Documentação do projeto
│
├── css/
│   └── style.css                # Folha de estilos moderna (UI/UX)
│
├── js/
│   └── geoportal.js             # Lógica completa da aplicação WebGIS
│
├── lib/                         # Bibliotecas locais (100% autossuficiente)
│   ├── leaflet.js & css
│   ├── turf.min.js
│   ├── chart.min.js
│   ├── html2canvas.min.js
│   └── images/
│
├── data/                        # Dados espaciais otimizados
│   ├── pe_municipios.geojson & .js
│   ├── recife.geojson & .js
│   └── bairros_recife.geojson & .js
│
├── PE_Municipios_2025.shp       # Shapefile original da pasta
├── PE_Municipios_2025.dbf
├── PE_Municipios_2025.prj
├── PE_Municipios_2025.shx
├── PE_Municipios_2025.geojson   # GeoJSON gerado da camada original
├── recife.geojson               # GeoJSON original do Recife
└── webgis_dashboard.qgz         # Projeto original do QGIS
```

---
*Desenvolvido com tecnologia aberta e padrões OGC para máxima compatibilidade.*
