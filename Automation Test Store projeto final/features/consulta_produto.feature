Feature: Consulta de produtos

Scenario Outline: Consultar um produto e validar no carrinho
    Given que acesso o site Automation Test Store
    And faco login com o usuario "<usuario>" e senha "<senha>"

    When acesso a categoria "APPAREL & ACCESSORIES"
    Then devo visualizar o titulo "APPAREL & ACCESSORIES"

    When seleciono o produto "<produto>"
    Then o nome do produto na pagina deve ser "<produto>"
    And o preco do produto na pagina deve ser "<preco>"

    When adiciono o produto ao carrinho
    Then o nome do produto no carrinho deve ser "<produto>"
    Then o valor final do produto no carrinho deve ser "<valor_final>"

    Then remove o produto do carrinho 


Examples:
    | usuario      | senha         | produto                                           | preco | valor_final    |
    | yagovictor22 | Yagovictor22# | Jersey Cotton Striped Polo Shirt                  | $6.75 | $9.75          |
    | yagovictor22 | Yagovictor22# | Fruit of the Loom T-Shirts 5 Pack - Super Premium | $9.99 | $11.99         |