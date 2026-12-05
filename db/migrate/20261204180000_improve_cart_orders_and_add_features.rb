class ImproveCartOrdersAndAddFeatures < ActiveRecord::Migration[8.1]
  def change
    # Прив'язка кошика до користувача (optional — для гостей null)
    add_reference :carts, :user, null: true, foreign_key: true

    # Поля доставки та оплати в замовленнях
    add_column :orders, :delivery_method, :string, default: "nova_poshta"
    add_column :orders, :payment_method, :string, default: "cash"
    add_column :orders, :payment_status, :string, default: "pending"
    add_column :orders, :customer_name, :string
    add_column :orders, :comment, :text

    # Змінюємо дефолтний статус замовлення
    change_column_default :orders, :status, from: nil, to: "new"

    # Відгуки користувачів
    create_table :reviews do |t|
      t.references :user, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :rating, null: false
      t.text :body
      t.timestamps
    end
    add_index :reviews, [ :user_id, :product_id ], unique: true

    # Зворотний зв'язок
    create_table :contact_messages do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :phone
      t.string :subject
      t.text :body, null: false
      t.boolean :processed, default: false
      t.timestamps
    end
  end
end
