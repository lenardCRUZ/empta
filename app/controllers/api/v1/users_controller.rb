class Api::V1::UsersController < Api::V1::BaseController
  def index
    @users = User.left_joins(:products)
                 .select("users.*, COUNT(products.id) AS products_count")
                 .group("users.id")

    render json: users_response_builder
  end
  
  def show
    @user = User.find(params[:id])
    render json: @user
  end
  
  def products
    @products = Product.by_user(params[:id])
    
    render json: @products
  end

  private

  def users_response_builder
   @users.map do |user|
      {
        id: user.id,
        name: user.name,
        email: user.email,
        age: user.age,
        city: user.city,
        products_count: user.products_count.to_i
      }
    end
  end
end