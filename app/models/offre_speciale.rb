class OffreSpeciale < ApplicationRecord
  validates :title, :price, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
  validates :active, inclusion: { in: [true, false] }

  scope :current, lambda {
    today = Date.current
    where(active: true)
      .where("starts_on IS NULL OR starts_on <= ?", today)
      .where("ends_on IS NULL OR ends_on >= ?", today)
  }
end

