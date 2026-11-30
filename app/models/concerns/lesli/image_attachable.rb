# frozen_string_literal: true

module Lesli
    # Shared validation for native Active Storage image associations.
    module ImageAttachable
        extend ActiveSupport::Concern

        class_methods do
            def validates_image(name, max_size: 5.megabytes)
                validate do
                    image = public_send(name)
                    next unless image.attached?

                    unless %w[image/jpeg image/png image/webp].include?(image.blob.content_type)
                        errors.add(name, I18n.t("lesli.images.invalid_format"))
                    end
                    if image.blob.byte_size > max_size
                        errors.add(name, I18n.t("lesli.images.too_large", megabytes: max_size / 1.megabyte))
                    end
                end
            end
        end
    end
end
