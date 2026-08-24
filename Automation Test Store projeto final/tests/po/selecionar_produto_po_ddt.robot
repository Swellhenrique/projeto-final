*** Settings ***
Library     SeleniumLibrary
Resource    ../../pages/base_page.robot
Resource    ../../variables/variables.robot
Test Setup       Abrir navegador
Test Teardown    Fechar navegador

Test Template    Selecionar produto

*** Test Cases ***
TC001    ${USUARIO}    ${SENHA}    Jersey Cotton Striped Polo Shirt   $6.75     $9.75
TC002    ${USUARIO}    ${SENHA}    Designer Men Casual Formal Double Cuffs Grandad Band Collar Shirt Elegant Tie   $32.00    $34.00




*** Keywords ***
Selecionar produto
    [Arguments]
    ...    ${usuario}    ${senha}    ${produto}    ${preco}    ${total}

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

    Clicar No Produto    ${produto} 

    Validar Produto    ${produto} 
    Validar Preco Do Produto    ${preco}
    Tirar Screenshot    5-Produto selecionado

    Clicar No Botao Add To Cart
    Tirar Screenshot    6-Produto adicionado ao carrinho

    Validar Tela Do Carrinho
    Validar Produto No Carrinho    ${produto}    
    Validar Total Do Carrinho    ${total}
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
