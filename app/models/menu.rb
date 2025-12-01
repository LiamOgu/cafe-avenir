class Menu < ApplicationRecord
  validates :title, :available_on, presence: true
  validates :available, inclusion: { in: [true, false] }

  scope :available_today, -> { where(available_on: Date.current, available: true) }
end

