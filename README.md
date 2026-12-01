# A3 Usabilidade

Avaliação A3 da unidade curricular Usabilidade, desenvolvimento web, mobile e jogos (2026/2) da UniBH.

# Cápsula
## Um novo jeito de guardar ideias
Uma insatisfação diária percebida pela desenvolvedora é constantemente ter ideias brilhantes sendo perdidas em diversos caderninhos, pedaços de papel e notas digitais no celular. 
O aplicativo **Cápsula** veio como uma proposta para mudar essa dinâmica. O objetivo é capturar as suas ideias com o clique de um botão, permitindo que você volte rapidamente ao que estava fazendo. 
O diferencial? **Cápsula** irá lembrá-lo de desenvolver as suas ideias nos seus horários livres, basta informar com qual urgência você deseja ser notificado.
Quando estiver com tempo, revisite a sua ideia e crie um projeto - uma página customizável na qual você poderá guardar listas de afazeres, textos e referências.

## Por que **Cápsula**?
Uma vez que você gravou a sua ideia, ela não poderá mais ser editada (apenas os seus atributos como título e frequência de notificação).
A proposta é que o _app_ sirva como uma cápsula do tempo, para que você lembre das suas ideias exatamente da forma como elas foram concebidas.

## Tecnologias e Pré-requisitos
* Flutter (Framework de programação na linguagem Dart)

## Como configurar e executar (Linux)
1. Clone este repositório para seu ambiente local
2. Siga o passo a passo da instalação do Flutter em [https://docs.flutter.dev/install](https://docs.flutter.dev/install)
3. Para instalar as dependências, execute o comando:

    ```bash
    flutter pub get
    ```
4. Para executar o back-end do projeto, acesse o repositório [A3 Sistemas Distribuídos](https://github.com/deborahsag/a3-sistemas-distribuidos) e siga as instruções. Execute em um terminal separado.
5. Para executar o front-end, rode o comando:
    ```bash
    flutter run -d web-server --web-port 8080
    ```
    O aplicativo executará em [http://localhost:8080](http://localhost:8080). Use, de preferência, o Microsoft Edge para acessá-lo.

    _Observação: a porta 8080 foi escolhida arbitrariamente como convenção para conectar o back-end ao front-end. Caso por alguma razão o app deva ser executado em outra porta, será necessário mudar a variável de ambiente no outro repositório._