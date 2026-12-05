class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  STATUSES = %w[new processing shipped delivered cancelled].freeze
  DELIVERY_METHODS = {
    "nova_poshta" => "Нова Пошта",
    "courier"     => "Кур'єр",
    "pickup"      => "Самовивіз"
  }.freeze
  PAYMENT_METHODS = {
    "cash"   => "Накладений платіж / готівка",
    "card"   => "Оплата карткою (імітація)"
  }.freeze
  PAYMENT_STATUSES = %w[pending paid failed refunded].freeze

  validates :address, :phone, :customer_name, presence: true
  validates :status, inclusion: { in: STATUSES }
  validates :delivery_method, inclusion: { in: DELIVERY_METHODS.keys }
  validates :payment_method, inclusion: { in: PAYMENT_METHODS.keys }
  validates :payment_status, inclusion: { in: PAYMENT_STATUSES }

  before_validation :set_defaults, on: :create

  def delivery_method_name
    DELIVERY_METHODS[delivery_method]
  end

  def payment_method_name
    PAYMENT_METHODS[payment_method]
  end

  def paid?
    payment_status == "paid"
  end

  def mark_as_paid!
    update!(payment_status: "paid", status: "processing")
  end

  private

  def set_defaults
    self.status ||= "new"
    self.payment_status ||= "pending"
    self.delivery_method ||= "nova_poshta"
    self.payment_method ||= "cash"
  end
end
