begin
  # Try to load the ruby-vips bindings if present. If the native libvips
  # library is missing this will raise LoadError and we log a helpful warning
  # so developers see a clear message on boot instead of a stack trace later.
  require "vips"
rescue LoadError => e
  if defined?(Rails)
    Rails.logger.warn("vips library couldn't be loaded: #{e.message}. " \
                      "If you intended to use ruby-vips, install the system 'libvips' package; " \
                      "or configure Active Storage to use mini_magick in development/test (see README).")
  else
    warn("vips library couldn't be loaded: #{e.message}. See README for install instructions.")
  end
end

# If we are configured to use MiniMagick in this environment, check that the
# ImageMagick CLI (convert or magick) exists — otherwise image processing will
# raise at runtime. This helps developers see a clear message at boot.
begin
  if defined?(Rails) && Rails.configuration.respond_to?(:active_storage) &&
     Rails.configuration.active_storage.respond_to?(:variant_processor) &&
     Rails.configuration.active_storage.variant_processor == :mini_magick

    has_convert = system("which convert >/dev/null 2>&1") || system("which magick >/dev/null 2>&1")
    unless has_convert
      Rails.logger.warn("Active Storage variant_processor is set to :mini_magick but ImageMagick (convert/magick) was not found in PATH. Install ImageMagick to enable variant processing, or change config.active_storage.variant_processor.")
    end
  end
rescue => e
  Rails.logger.debug("mini_magick presence check failed: #{e.class} #{e.message}") if defined?(Rails)
end
