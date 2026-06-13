class ProductsController < ApplicationController

    def index
        @products = Product.all
        # render json: @products
    end

    def show
        @product = Product.find(params[:id])
        render json: @product
    end

     def new
        @product = Product.new
    end

    def create
       @product = Product.new(product_params)
        
       if @product.save
        redirect_to products_path, notice: "Product created successfully."
       else
        render :new, status: :unprocessable_entity
       end
    end

    private
    def product_params
        params.require(:product).permit(:name, :description, :price, :stock, :mrp)
    end
end
