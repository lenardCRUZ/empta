class Api::V1::ProductsController < Api::V1::BaseController
  def index
    @products = Product.includes(:user)

    render json: response_builder
  end

  private

  def response_builder
    @products.map do |product|
      {
        id: product.id,
        name: product.name,
        description: product.description,
        price: product.price,
        user: {
          id: product.user.id,
          name: product.user.name,
          email: product.user.email
        },
        is_expensive: product.price > 100
      }
    end
  end
end