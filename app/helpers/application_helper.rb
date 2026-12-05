module ApplicationHelper
  STATUS_LABELS = {
    "new"        => [ "Нове",        "primary" ],
    "processing" => [ "В обробці",   "info" ],
    "shipped"    => [ "Відправлено", "warning" ],
    "delivered"  => [ "Доставлено",  "success" ],
    "cancelled"  => [ "Скасовано",   "danger" ]
  }.freeze

  PAYMENT_LABELS = {
    "pending"  => [ "Очікує оплати", "warning" ],
    "paid"     => [ "Оплачено",      "success" ],
    "failed"   => [ "Помилка оплати", "danger" ],
    "refunded" => [ "Повернено",     "secondary" ]
  }.freeze

  # Формат ціни: 1 250 грн
  def money(amount)
    number_to_currency(amount, unit: "грн", format: "%n %u", delimiter: " ", precision: 2, strip_insignificant_zeros: true)
  end

  def order_status_badge(status)
    label, color = STATUS_LABELS.fetch(status.to_s, [ status.to_s, "secondary" ])
    content_tag(:span, label, class: "badge text-bg-#{color}")
  end

  def payment_status_badge(status)
    label, color = PAYMENT_LABELS.fetch(status.to_s, [ status.to_s, "secondary" ])
    content_tag(:span, label, class: "badge text-bg-#{color}")
  end

  # ivan.petrenko@gmail.com -> iv***@gmail.com
  def masked_email(email)
    local, domain = email.to_s.split("@", 2)
    return email.to_s if domain.nil?
    "#{local.first(2)}***@#{domain}"
  end

  def star_rating(rating)
    rating = rating.to_i.clamp(0, 5)
    content_tag(:span, "★" * rating + "☆" * (5 - rating), class: "stars", "aria-label": "#{rating} з 5")
  end
end
