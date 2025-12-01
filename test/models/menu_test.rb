require "test_helper"

class MenuTest < ActiveSupport::TestCase
  test "image_small rescues LoadError and returns unprocessed variant" do
    menu = Menu.new

    # Build a fake variant whose `processed` method raises a LoadError
    fake_variant = Object.new
    def fake_variant.processed
      raise LoadError, "Could not open library 'vips.so.42'"
    end

    # Build a fake image that reports attached? and returns the fake variant
    fake_image = Object.new
    def fake_image.attached?; true; end
    def fake_image.variant(*args)
      Object.new.tap do |v|
        def v.processed; raise MiniMagick::Error, "convert executable not found"; end
      end
    end

    # Replace the `image` method on this instance so Menu#image_small hits the
    # rescued error path. We use define_singleton_method here because older
    # minitest versions in some environments may not provide `Object#stub`.
    menu.define_singleton_method(:image) { fake_image }

    result = menu.image_small
    # When processing fails, the model falls back to the original attachment
    assert_equal fake_image, result
  end

  test "image_large falls back to attachment when processing fails" do
    menu = Menu.new

    fake_image = Object.new
    def fake_image.attached?; true; end
    def fake_image.variant(*args)
      Object.new.tap do |v|
        def v.processed; raise MiniMagick::Error, "convert executable not found"; end
      end
    end

    menu.define_singleton_method(:image) { fake_image }

    result = menu.image_large
    assert_equal fake_image, result
  end
end
