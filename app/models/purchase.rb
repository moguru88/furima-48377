class Purchase < ApplicationRecord
  belongs_to :items
  belongs_to :users
  has_one :address
end
