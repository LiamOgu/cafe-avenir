class Reservation < ApplicationRecord
  STATUSES = %w[pending confirmed seated cancelled].freeze

  validates :name, :email, :phone, :reserved_at, presence: true
  validates :party_size, numericality: { greater_than: 0 }
  validates :status, inclusion: { in: STATUSES }
end

