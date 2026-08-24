*** Settings ***
Library    SeleniumLibrary

Resource    ../../pages/base_page.robot


*** Variables ***
${PRODUCT_NAME}    Jersey Cotton Striped Polo Shirt
${TOTAL}           $9.75
${PRICE}           $6.75
${USUARIO}         yagovictor22
${SENHA}           Yagovictor22#


*** Test Cases ***

Selecionar produto
    Abrir navegador
    Tirar Screenshot    1-Abrir navegador

    Clicar Para Ir A Pagina De Login
    Element Text Should Be    css:span.maintext    ACCOUNT LOGIN

    Preencher Usuario    ${USUARIO}
    Preencher Senha    ${SENHA}
    Tirar Screenshot    2-login preenchido

    Clicar No Botao De Login
    Validar Login
    Element Should Be Visible    ${LOGO}
    Tirar Screenshot    3-Login realizado

    Clicar Para Ir De Roupas E Acessorios
    Tirar Screenshot    4-Roupas e acessorios visualizadas

    Clicar No Produto    ${PRODUCT_NAME}

    Validar Produto    ${PRODUCT_NAME}
    Validar Preco Do Produto    ${PRICE}
    Tirar Screenshot    5-Produto selecionado

    Clicar No Botao Add To Cart
    Tirar Screenshot    6-Produto adicionado ao carrinho

    Validar Tela Do Carrinho
    Validar Produto No Carrinho    ${PRODUCT_NAME}   
    Validar Total Do Carrinho    ${TOTAL}
    Tirar Screenshot    7-Total do carrinho verificado

    Clicar No Botao De Checkout

    Validar Confirmacao Do Pedido
    Clicar Em Confirmar Pedido
    Clicar No Botao Continue
    Tirar Screenshot    8-Confirmacao do pedido realizada

    Clicar No Account
    Validar Pagina Account
    Clicar No Logout 
    Tirar Screenshot    8-Logout realizado

    Fechar navegador