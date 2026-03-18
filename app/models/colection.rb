class Collection < ApplicationRecord
  belongs_to :brand
  has_many :products, dependent: :destroy

  validates :name, :slug, presence: true
  validates :slug, uniqueness: true
end
