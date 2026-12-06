require 'rails_helper'

RSpec.describe Item, type: :model do
  before do
    @item = FactoryBot.build(:item)
  end

  describe '商品出品' do
    context '出品できるとき' do
      it 'すべての情報が正しく入力されていれば出品できる' do
        expect(@item).to be_valid
      end
      it '価格が下限値（300）ちょうどでも出品できる' do
        @item.price = 300
        expect(@item).to be_valid
      end
      it '価格が上限値（9,999,999）ちょうどでも出品できる' do
        @item.price = 9_999_999
        expect(@item).to be_valid
      end
    end

    context '出品できないとき' do
      it '商品画像が最低１枚添付されていないと出品できない' do
        @item.image = nil
        @item.valid?
        expect(@item.errors.full_messages).to include "Image can't be blank"
      end
      it '商品名がないと出品できない' do
        @item.name = ''
        @item.valid?
        expect(@item.errors.full_messages).to include "Name can't be blank"
      end
      it '商品の説明がないと出品できない' do
        @item.description = ''
        @item.valid?
        expect(@item.errors.full_messages).to include "Description can't be blank"
      end
      it 'カテゴリーが選択されていないと出品できない' do
        @item.category_id = ''
        @item.valid?
        expect(@item.errors.full_messages).to include "Category can't be blank"
      end
      it 'カテゴリーで---を選択した場合出品できない' do
        @item.category_id = '1'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Category must be other than 1'
      end
      it '商品の状態が選択されていないと出品できない' do
        @item.condition_id = ''
        @item.valid?
        expect(@item.errors.full_messages).to include "Condition can't be blank"
      end
      it '商品の状態で---を選択した場合出品できない' do
        @item.condition_id = '1'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Condition must be other than 1'
      end
      it '配送料の負担が選択されていないと出品できない' do
        @item.shipping_fee_id = ''
        @item.valid?
        expect(@item.errors.full_messages).to include "Shipping fee can't be blank"
      end
      it '配送料の負担で---を選択した場合出品できない' do
        @item.shipping_fee_id = '1'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Shipping fee must be other than 1'
      end
      it '発送元の地域が選択されていないと出品できない' do
        @item.prefecture_id = ''
        @item.valid?
        expect(@item.errors.full_messages).to include "Prefecture can't be blank"
      end
      it '発送元の地域で---を選択した場合出品できない' do
        @item.prefecture_id = '1'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Prefecture must be other than 1'
      end
      it '発送までの日数が選択されていないと出品できない' do
        @item.shipping_day_id = ''
        @item.valid?
        expect(@item.errors.full_messages).to include "Shipping day can't be blank"
      end
      it '発送までの日数で---を選択した場合出品できない' do
        @item.shipping_day_id = '1'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Shipping day must be other than 1'
      end
      it '価格が入力されていないと出品できない' do
        @item.price = ''
        @item.valid?
        expect(@item.errors.full_messages).to include "Price can't be blank"
      end
      it '価格が数字以外だと出品できない' do
        @item.price = 'fivehundred'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Price before type cast is invalid'
      end
      it '価格が全角数字だと出品できない' do
        @item.price = '５００'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Price before type cast is invalid'
      end
      it '価格が小数の場合、出品できない' do
        @item.price = '500.5'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Price before type cast is invalid'
      end
      it '価格に数字と文字が混在すると出品できない' do
        @item.price = '500円'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Price before type cast is invalid'
      end
      it '価格に記号が含まれると出品できない' do
        @item.price = '¥500'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Price before type cast is invalid'
      end
      it '価格が下限未満（299以下）の場合、出品できない' do
        @item.price = '299'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Price must be greater than or equal to 300'
      end
      it '価格が上限より高い（10_000_000以上）場合、出品できない' do
        @item.price = '10000000'
        @item.valid?
        expect(@item.errors.full_messages).to include 'Price must be less than or equal to 9999999'
      end
      it 'ユーザーが紐づいていないと出品できない' do
        @item.user = nil
        @item.valid?
        expect(@item.errors.full_messages).to include 'User must exist'
      end
    end
  end
end
