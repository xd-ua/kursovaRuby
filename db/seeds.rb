unless Rails.env.production?
  OrderItem.delete_all
  Order.delete_all
  Review.delete_all
  ContactMessage.delete_all
  CartItem.delete_all
  Cart.delete_all
  Product.delete_all
  Category.delete_all
  User.delete_all
end

admin_password = ENV.fetch("ADMIN_PASSWORD") { Rails.env.production? ? SecureRandom.hex(12) : "password" }
user_password  = ENV.fetch("DEMO_USER_PASSWORD") { Rails.env.production? ? SecureRandom.hex(12) : "password" }

User.find_or_create_by!(email: "admin@example.com") do |u|
  u.password = admin_password
  u.password_confirmation = admin_password
  u.admin = true
end

User.find_or_create_by!(email: "user@example.com") do |u|
  u.password = user_password
  u.password_confirmation = user_password
  u.admin = false
end

puts "Адміністратор готовий: admin@example.com"
puts "Тестовий покупець готовий: user@example.com"

cat1 = Category.find_or_create_by!(name: "Штукатурки") do |c|
  c.description = "Суміші для вирівнювання стін та стель"
end

cat2 = Category.find_or_create_by!(name: "Клейові суміші") do |c|
  c.description = "Для плитки, газоблоків та утеплювачів"
end

cat3 = Category.find_or_create_by!(name: "Стяжки та наливні підлоги") do |c|
  c.description = "Для вирівнювання підлоги"
end

products_data = [
  {
    name: "Цементно-піщана штукатурка Мастер",
    description: "Високоякісна суміш для внутрішніх і зовнішніх робіт. Фракція 0.63 мм.",
    price: 150.0, weight: 25.0, consumption: 1.5, category: cat1,
    image_url: "https://cdn.27.ua/799/de/b0/122544_4.jpeg"
  },
  {
    name: "Гіпсова штукатурка Старт",
    description: "Еластична штукатурка для якісного ручного вирівнювання стін у приміщеннях.",
    price: 210.0, weight: 25.0, consumption: 1.2, category: cat1,
    image_url: "https://cdn.27.ua/799/eb/19/125721_4.jpeg"
  },
  {
    name: "Клей для плитки Ceresit CM 11",
    description: "Призначений для облицювання стін і підлог керамічною плиткою всередині будівель.",
    price: 280.0, weight: 25.0, consumption: 1.3, category: cat2,
    image_url: "https://cdn.27.ua/799/6c/f9/27897_2.jpeg"
  },
  {
    name: "Клей для газоблоків Будмастер",
    description: "Тонкошарова кладочна суміш для піно- та газобетонних блоків з високою адгезією.",
    price: 195.0, weight: 25.0, consumption: 1.4, category: cat2,
    image_url: "https://cdn.27.ua/799/bf/dd/6864861_3.jpeg"
  },
  {
    name: "Самовирівнююча суміш для підлоги Anserglob",
    description: "Для виготовлення підлог під укладання лінолеуму, ламінату, плитки та паркету.",
    price: 340.0, weight: 25.0, consumption: 1.8, category: cat3,
    image_url: "https://budmajster.shop/content/images/38/415x825l80mc0/sumish-tsementna-samovyrivniuiucha-anserglob-lff-74-25kh-45227427127746.webp"
  },
  {
    name: "Цементна стяжка для підлоги Полімін",
    description: "Високоміцна суміш для влаштування стяжок всередині та ззовні будівель.",
    price: 175.0, weight: 25.0, consumption: 2.0, category: cat3,
    image_url: "https://content.rozetka.com.ua/goods/images/big/675993197.png"
  }
]

products_data.each do |attrs|
  Product.find_or_create_by!(name: attrs[:name]) do |p|
    p.assign_attributes(attrs)
  end
end

puts "Успішно додано товарів: #{Product.count}"
puts "Категорій: #{Category.count}"
