FactoryBot.define do
  factory :item do
    user
    name { 'バッグ' }
    description { '商品説明' }
    category_id { 2 }
    condition_id { 2 }
    shipping_fee_id { 2 }
    prefecture_id { 2 }
    shipping_day_id { 2 }
    price { 500 }
    after(:build) do |item|
      item.image.attach(
        io: File.open('spec/fixtures/files/test_image.png'),
        filename: 'test_image.png',
        content_type: 'image/png'
      )
    end
  end
end
