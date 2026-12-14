# frozen_string_literal: true

require 'json'

# Normalizes delivery addresses, validates postal codes, and exports JSON.
module AddressValidator
  class InvalidAddressError < StandardError; end

  POSTAL_PATTERN = /^\d{5}$/

  def self.normalize(raw_hash:)
    raise InvalidAddressError, 'Address must be a Hash' unless raw_hash.is_a?(Hash)

    street = clean_text(raw_hash[:street] || raw_hash['street'])
    postal = clean_text(raw_hash[:postal_code] || raw_hash['postal_code'])
    raise InvalidAddressError, 'Invalid postal code format' unless POSTAL_PATTERN.match?(postal)

    { street: street, postal_code: postal, status: :verified }
  end

  def self.to_json_payload(raw_hash:)
    JSON.generate(normalize(raw_hash: raw_hash).transform_keys(&:to_s))
  end

  def self.clean_text(value)
    value.to_s.strip.gsub(/\s+/, ' ')
  end
  private_class_method :clean_text
end
