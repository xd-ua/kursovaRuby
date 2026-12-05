require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  test "каталог відкривається" do
    get products_url
    assert_response :success
    assert_match products(:plaster).name, response.body
  end

  test "фільтр за категорією" do
    get products_url(category_id: categories(:glues).id)
    assert_response :success
    assert_match products(:glue).name, response.body
    assert_no_match products(:plaster).name, response.body
  end

  test "сторінка товару" do
    get product_url(products(:plaster))
    assert_response :success
  end

  test "калькулятор рахує кількість мішків" do
    # 10 м² * 5 мм * 1.5 кг = 75 кг -> 3 мішки по 25 кг
    get calculator_products_url, params: {
      product_id: products(:plaster).id, area: 10, layer_thickness: 5
    }
    assert_response :success
    assert_match "3 шт.", response.body
  end

    test "пошук за назвою" do
    get products_url(q: "штукатурка")
    assert_response :success
    assert_match products(:plaster).name, response.body
    assert_no_match products(:glue).name, response.body
  end

  test "сортування за ціною від дорогих" do
    get products_url(sort: "price_desc")
    assert_response :success
    assert_operator response.body.index(products(:glue).name), :<,
                    response.body.index(products(:plaster).name)
  end
  
end
