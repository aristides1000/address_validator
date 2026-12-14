# frozen_string_literal: true

RSpec.shared_context 'with sample shipment address' do
  let(:raw_address) { { 'street' => '  Av.   Reforma 222  ', 'postal_code' => '06600' } }
end
