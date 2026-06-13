class Product < ApplicationRecord
  has_many :order_items

  validates :name, presence: true, uniqueness: true
  validates :description, :price, :stock, :mrp, presence: true

  validates :price, :mrp, numericality: { greater_than_or_equal_to: 0 }
  validates :stock, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  validates :mrp,
          comparison: {
            greater_than_or_equal_to: :price,
            message: "must be greater than or equal to selling price"
          }
end