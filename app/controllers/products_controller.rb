class ProductsController < ApplicationController
  before_action :authenticate_user!
  
  def index
    @products = params[:search].present? ? Product.with_attached_image.where("name LIKE ?", "%#{params[:search]}%") : Product.with_attached_image.all
    @favourite_products = current_user.favourite_products.pluck(:product_id)
    @order = current_order
  end

  def add_to_order
    @product = Product.find(params[:id])
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to products_path
    else
      render :new
    end
  end

  def edit
    @product = Product.find(params[:id])
  end

  def update
    @product = Product.find(params[:id])
  end

  private

  def product_params
    params.require(:product).permit(:name)
  end
end
