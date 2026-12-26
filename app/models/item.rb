class Item < ApplicationRecord
  extend ActiveHash::Associations::ActiveRecordExtensions

  belongs_to :user
  belongs_to :category
  belongs_to :condition
  belongs_to :shipping_fee
  belongs_to :shipping_day
  belongs_to :prefecture
  has_one :purchase

  has_one_attached :image

  with_options presence: true do
    validates :name
    validates :description
    validates :category_id,
              :condition_id,
              :shipping_fee_id,
              :prefecture_id,
              :shipping_day_id,
              numericality: { other_than: 1 }
    validates :price
    validates :image
  end
  validates :price_before_type_cast,
            format: { with: /\A[0-9]+\z/ },
            allow_blank: true
  validates :price,
            numericality: { greater_than_or_equal_to: 300, less_than_or_equal_to: 9_999_999, only_integer: true },
            if: -> { price_before_type_cast.to_s.match?(/\A[0-9]+\z/) }

  def sold_out?
    purchase.present?
  end
end
