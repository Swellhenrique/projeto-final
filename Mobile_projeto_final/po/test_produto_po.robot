*** Settings ***
Resource    ../resources/setup.robot
Resource    ../pages/menu_page.robot
Resource    ../pages/home_page.robot
Resource    ../pages/products_page.robot
Resource    ../pages/cart_page.robot

*** Variables ***
${REMOTE_URL}     https://${SAUCE_USERNAME}:%{SAUCE_ACCESS_KEY}@ondemand.us-west-1.saucelabs.com:443/wd/hub 

*** Test Cases ***
Adicionar Dois Produtos Ao Carrinho

    Abrir Aplicativo
    # Catálogo
    Validar Logo

    # Menu
    Abrir Menu
    Validar Opcoes Do Menu
    Abrir Catalogo

    # Primeiro produto - Sauce Labs Backpack
    Selecionar Produto
    Validar Nome Do Produto    Sauce Labs Backpack
    Swipe Para Adicionar Ao Carrinho
    Validar Preco Do Produto   $ 29.99
    Adicionar Produto Ao Carrinho

    # Voltar para o catálogo
    Abrir Menu
    Abrir Catalogo

    # Segundo produto
    Selecionar Segundo Produto
    Validar Nome Do Produto    Sauce Labs Backpack (orange)
    Swipe Para Adicionar Ao Carrinho
    Validar Preco Do Produto   $ 29.99
    Adicionar Produto Ao Carrinho

    # Carrinho
    Abrir Carrinho
    Validar Valor Total    $ 59.98
    
    Fechar Aplicativo
