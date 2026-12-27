class OrdersController < ApplicationController
  before_action :authenticate_user!, only: [:index, :create]
  before_action :set_item, only: [:index, :create]
  before_action :prevent_self_purchase, only: [:index, :create]
  before_action :prevent_sold_out_action, only: [:index, :create]
  def index
    @purchase_address = PurchaseAddress.new
    gon.public_key = ENV['PAYJP_PUBLIC_KEY']
  end

  def create
    @purchase_address = PurchaseAddress.new(purchase_address_params)
    if @purchase_address.valid?
      pay_item
      @purchase_address.save
      redirect_to root_path
    else
      gon.public_key = ENV['PAYJP_PUBLIC_KEY']
      render :index, status: :unprocessable_entity
    end
  end

  private

  def set_item
    @item = Item.find(params[:item_id])
  end

  def prevent_self_purchase
    return if current_user.id != @item.user_id

    redirect_to root_path
  end

  def purchase_address_params
    params.require(:purchase_address)
          .permit(:postal_code, :prefecture_id, :city, :address_line1, :address_line2, :phone_number)
          .merge(user_id: current_user.id, item_id: @item.id, token: params[:token])
  end

  def prevent_sold_out_action
    return unless @item.sold_out?

    redirect_to root_path
  end

  def pay_item
    Payjp.api_key = ENV['PAYJP_SECRET_KEY']
    Payjp::Charge.create(
      amount: @item.price,
      card: @purchase_address.token,
      currency: 'jpy'
    )
  end
end
