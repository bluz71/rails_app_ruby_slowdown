class CoverUploader < Shrine
  Attacher.derivatives do |original|
    vips = ImageProcessing::Vips.source(original)
    {
      small: vips.resize_to_limit!(300, 300),
      medium: vips.resize_to_limit!(500, 500)
    }
  end

  Attacher.validate do
    validate_max_size 1 * 1024 * 1024
    validate_extension ["jpg", "jpeg"]
    validate_mime_type ["image/jpeg"]
  end
end
