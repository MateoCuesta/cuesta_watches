class Product < ApplicationRecord
  belongs_to : brand
  belongs_to :collection

  validates :name, :slug, :price, presence: true
  validates :slug, uniqueness: true
end
