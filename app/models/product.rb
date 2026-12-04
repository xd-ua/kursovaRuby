class Product < ApplicationRecord
  belongs_to :category
  has_many :cart_items, dependent: :destroy
  has_many :order_items, dependent: :destroy

  # ActiveStorage для зображення товару
  has_one_attached :image 

  validates :name, :price, :weight, :consumption, presence: true
end