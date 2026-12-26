class PurchaseAddress
  include ActiveModel::Model
  attr_accessor :user_id, :item_id, :postal_code,
                :prefecture_id, :city, :address_line1,
                :address_line2, :phone_number, :token

  with_options presence: true do
    validates :user_id
    validates :item_id
    validates :postal_code, format: { with: /\A[0-9]{3}-[0-9]{4}\z/ }
    validates :city
    validates :address_line1
    validates :phone_number, format: { with: /\A[0-9]{10,11}\z/ }
    validates :token
  end

  validates :prefecture_id, presence: true,
                            numericality: { only_integer: true, other_than: 1 }

  def save
    purchase = Purchase.create(user_id: user_id, item_id: item_id)

    Address.create(
      purchase_id: purchase.id,
      postal_code: postal_code,
      prefecture_id: prefecture_id,
      city: city,
      address_line1: address_line1,
      address_line2: address_line2,
      phone_number: phone_number
    )
  end
end
