class FavouriteProductsController < ApplicationController
  def update
    @product = Product.find(params[:product_id])
    @favourite_product = current_user.favourite_products.find_or_initialize_by(product_id: @product.id)

    if @favourite_product.persisted?
      @favourite_product.destroy
      flash[:notice] = "Product removed from favourites."
    else
      @favourite_product.save
      flash[:notice] = "Product added to favourites."
    end

    redirect_to products_path
  end
end
