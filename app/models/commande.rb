class Commande < ApplicationRecord
  STATUSES = %w[pending confirmed ready collected cancelled].freeze

  validates :name, :email, :phone, :pickup_at, :details, presence: true
  validates :status, inclusion: { in: STATUSES }
  validates :total, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end

