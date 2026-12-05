class Product < ApplicationRecord
  belongs_to :category
  has_many :cart_items, dependent: :destroy
  has_many :order_items, dependent: :destroy
  has_many :reviews, dependent: :destroy

  has_one_attached :image

  validates :name, :price, :weight, :consumption, presence: true
  validates :price, :weight, :consumption, numericality: { greater_than: 0 }

  def average_rating
    return 0 if reviews.empty?
    reviews.average(:rating).round(1)
  end

  def reviews_count
    reviews.count
  end
end
