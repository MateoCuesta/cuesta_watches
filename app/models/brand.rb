class Brand < ApplicationRecord
  has_many :products, dependent: :destroy
  has_many :collections, dependent: :destroy
  has_one_attached :logo

  validates :name, :slug, presence: true
  validates :slug, uniqueness: true
end
