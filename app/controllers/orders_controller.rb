class OrdersController < ApplicationController
  before_action :authenticate_user!, only: [:index]
  before_action :set_item, only: [:index]
  before_action :prevent_self_purchase, only: [:index]
  def index
    @purchase = Purchase.new
  end

  private

  def set_item
    @item = Item.find(params[:item_id])
  end

  def prevent_self_purchase
    return if current_user.id != @item.user_id

    redirect_to root_path
  end
end
