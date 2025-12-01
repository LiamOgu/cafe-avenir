# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

## Image processing (libvips)

This app uses Active Storage variants via the `image_processing` gem. In production our
Docker image installs the native `libvips` library so the `ruby-vips` backend
can be used. On many developer machines `libvips` is not available — that leads
to runtime errors like:

```
LoadError (Could not open library 'vips.so.42': vips.so.42: cannot open shared object file: No such file or directory)
```

To avoid that locally you have two options:

1. Install the native libvips library on your machine. Examples:

	- Debian/Ubuntu (apt):

```bash
sudo apt-get update
sudo apt-get install -y libvips
```

	- macOS (Homebrew):

```bash
brew install vips
```

2. Use MiniMagick locally (recommended for development and CI)

	The project includes `mini_magick` in the development/test groups and the
	development and test environments are configured to use `:mini_magick` as the
	`config.active_storage.variant_processor`. That means on machines without
	libvips you can install ImageMagick instead. Note that the MiniMagick gem
	is a wrapper around the ImageMagick CLI; the `convert` or `magick` binary
	must be present on your PATH. When the CLI isn't available the app will log
	a warning at boot and will fall back to serving the original uploaded image
	(without applying resize/crop variants):

```bash
# Debian/Ubuntu
sudo apt-get install -y imagemagick

# macOS (Homebrew)
brew install imagemagick
```

If you prefer to use `libvips` in development, remove or change the
`config.active_storage.variant_processor` in `config/environments/development.rb`.

If you run into problems please check the logs — the app now logs a warning when
image processing fails and will gracefully fall back in places where we previously
crashed.

<!-- Carousel feature removed: homepage slides previously available via CarouselSlide have been removed. -->
