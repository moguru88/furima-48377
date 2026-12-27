FactoryBot.define do
  factory :purchase_address do
    postal_code { '123-4567' }
    prefecture_id { 14 }
    city { '新宿区' }
    address_line1 { '1-1' }
    address_line2 { '東京ハイツ' }
    phone_number { '09012345678' }
    token { 'dummy_token' }
  end
end
