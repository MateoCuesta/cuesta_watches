class CreateProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.references :brand, null: false, foreign_key: true
      t.references :collection, null: false, foreign_key: true
      t.boolean :featured, default: false, null: false
      t.boolean :active, default: true, null: false

      t.timestamps
    end

    add_index :products, :slug, unique: true
  end
end