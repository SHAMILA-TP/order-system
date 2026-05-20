class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.integer :user_id,     null: false
      t.string  :description, null: false
      t.string  :status,      null: false, default: "pending"

      t.timestamps
    end

    add_index :orders, :user_id
  end
end
