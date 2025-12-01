class Menu < ApplicationRecord
  has_one_attached :image

  validates :title, :available_on, presence: true
  validates :available, inclusion: { in: [true, false] }

  scope :available_today, -> { where(available_on: Date.current, available: true) }

  def image_large
    return unless image.attached?

    # Try to process with the configured processor (ruby-vips) but be defensive:
    # if the native libvips library isn't available we might get a LoadError
    # from ruby-vips; rescue that and fall back to returning the unprocessed
    # variant object so the app doesn't crash on page render in dev/test.
    begin
      image.variant(resize_to_fill: [800, 450]).processed
    rescue ::LoadError, ::MiniMagick::Error, ::ImageProcessing::Error, ::Vips::Error, StandardError => e
      # If processing fails for any reason (missing native libvips, missing
      # ImageMagick binary, or processing errors), log the issue and fall back
      # to the original attachment so the view can still show an image.
      Rails.logger.warn("Image processing failed (#{e.class}): #{e.message}")
      image
    end
  end

  def image_small
    return unless image.attached?

    begin
      image.variant(resize_to_fill: [600, 338]).processed
    rescue ::LoadError, ::MiniMagick::Error, ::ImageProcessing::Error, ::Vips::Error, StandardError => e
      Rails.logger.warn("Image processing failed (#{e.class}): #{e.message}")
      image
    end
  end
end

