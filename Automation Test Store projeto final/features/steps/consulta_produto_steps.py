from multiprocessing import context

from behave import given, when, then
from selenium import webdriver
from selenium.webdriver.common.by import By
import time


@given(u'que acesso o site Automation Test Store')
def step_impl(context):
    # setup / inicialização 
    context.driver = webdriver.Chrome()                        # instancia o objeto do Selenium WebDriver especializado para o navegador Chrome 
    context.driver.maximize_window()                           # maximiza a janela do navegador
    context.driver.implicitly_wait(10)                         # tempo de espera padrão por encontrar elementos em 10 segundos
    # Passo em si
    context.driver.get("https://automationteststore.com/")           # abre o navegador e acessa o endereço do site alvo

@given(u'faco login com o usuario "{usuario}" e senha "{senha}"')
def step_impl(context, usuario, senha):
    context.driver.find_element(By.CSS_SELECTOR,'a[href*="account/login"]').click()

    context.driver.find_element(By.ID, "loginFrm_loginname").send_keys(usuario)     # preencher o usuario
    context.driver.find_element(By.ID, "loginFrm_password").send_keys(senha)        # preencher a senha
    context.driver.find_element(By.CSS_SELECTOR, 'button[title="Login"]').click()  

@when(u'acesso a categoria "APPAREL & ACCESSORIES"')
def step_impl(context):
    context.driver.find_element(By.CSS_SELECTOR, 'a[href*="path=68"]').click()

@then(u'devo visualizar o titulo "APPAREL & ACCESSORIES"')
def step_impl(context):
    assert context.driver.find_element(By.CSS_SELECTOR,"span.maintext").text == "APPAREL & ACCESSORIES"

@when(u'seleciono o produto "{produto}"')
def step_impl(context, produto):
    context.driver.find_element(By.CSS_SELECTOR,f'a.prdocutname[title="{produto}"]').click()

@then(u'o nome do produto na pagina deve ser "{produto}"')
def step_impl(context, produto):
    assert context.driver.find_element(By.CSS_SELECTOR,"span.bgnone").text == produto

@then(u'o preco do produto na pagina deve ser "{preco}"')
def step_impl(context, preco):
    #preco_tela = context.driver.find_element(By.CSS_SELECTOR,"div.productfilneprice").text.strip()
    #assert preco_tela == preco
    assert context.driver.find_element(By.CSS_SELECTOR,"div.productfilneprice").text.strip() == preco


@when(u'adiciono o produto ao carrinho')
def step_impl(context):
    context.driver.find_element(By.CSS_SELECTOR,"a.cart").click()

@then(u'o nome do produto no carrinho deve ser "{produto}"')
def step_impl(context, produto):
    assert context.driver.find_element(By.LINK_TEXT, produto).text == produto

@then(u'o valor final do produto no carrinho deve ser "{valor_final}"')
def step_impl(context, valor_final):
    totais = context.driver.find_elements(
        By.CSS_SELECTOR,
        "span.bold.totalamout"
    )

    for i, elemento in enumerate(totais):
        print(f"\nELEMENTO {i}: {elemento.text}")

    total = totais[-1].text.strip()

    print(f"\nVALOR ESPERADO: {valor_final}")
    print(f"VALOR ENCONTRADO: {total}")

    assert total == valor_final

@then(u'remove o produto do carrinho')
def step_impl(context):
    context.driver.find_element(By.CSS_SELECTOR,'a[href*="remove="]').click()

    context.driver.quit()  