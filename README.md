# NOVER CRAFT — Android launcher project

Este pacote prepara uma versão personalizada do launcher Android usando o motor aberto
Amethyst (sucessor do PojavLauncher). Ele NÃO contém o código completo do motor nem um APK
pré-compilado: o script baixa o código oficial e aplica a marca NOVER CRAFT antes da compilação.

## Requisitos
- Computador com Windows, Linux ou macOS
- Git com suporte a submodules
- JDK/Temurin configurado em `JAVA_HOME`
- Android SDK/NDK conforme exigido pelo projeto Amethyst
- Espaço livre e internet para baixar o código e componentes

> Compilar todo o motor Java para Android é um trabalho grande. O Pydroid 3 sozinho não substitui
> Android Studio/JDK/Android SDK para esse processo.

## Compilar no Windows
1. Extraia o ZIP para uma pasta sem espaços no caminho.
2. Abra a pasta extraída.
3. Execute `build_windows.bat`.
4. Aguarde o download do motor, dependências e compilação.
5. Se a compilação terminar corretamente, o APK ficará em:
   `Amethyst-Android/app_pojavlauncher/build/outputs/apk/debug/`

## Compilar no Linux/macOS
```bash
chmod +x build_unix.sh
./build_unix.sh
```

## Personalização
O script `scripts/brand.py` tenta alterar apenas o nome visível do aplicativo nos recursos
Android. Ele não renomeia pacotes internos, não remove créditos e não altera avisos de licença.

## Versões
O motor Amethyst declara suporte a uma faixa ampla de versões do Minecraft Java, inclusive
versões antigas e snapshots recentes. “Todas as versões” não significa garantia de que toda
versão funcione em todo celular: versões diferentes exigem runtimes Java, memória e recursos
gráficos diferentes. Forge/Fabric também dependem da versão escolhida.

## Desempenho
- Comece com a memória recomendada pelo próprio launcher; não reserve toda a RAM do aparelho.
- Feche aplicativos pesados antes de jogar.
- Use configurações gráficas compatíveis com o aparelho.
- Mods e shaders podem reduzir bastante o desempenho.
- Não existe uma configuração universal que aumente FPS em todos os celulares.

## Conta e jogo
Use sua própria conta Microsoft/Minecraft e os arquivos oficiais do jogo. Este projeto não
fornece contas, arquivos proprietários do Minecraft nem mecanismos para contornar autenticação.

## Projeto-base e licença
- Amethyst Android: https://github.com/AngelAuraMC/Amethyst-Android
- Licença declarada pelo projeto: GNU LGPL v3. Preserve os avisos e cumpra as condições da licença
  ao redistribuir versões modificadas.
- Instruções oficiais de compilação: https://github.com/AngelAuraMC/Amethyst-Android#building

Este pacote é um kit de preparação e personalização, não um APK pronto.
