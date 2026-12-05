class Review < ApplicationRecord
  belongs_to :user
  belongs_to :product

  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :body, length: { maximum: 2000 }
  validates :user_id, uniqueness: { scope: :product_id, message: "ви вже залишили відгук на цей товар" }
end
