# frozen_string_literal: true

RSpec.shared_examples 'id_from_auth_authority_presence_validatable', type: :model do
  describe 'Validations' do
    subject(:nomenclature) { build(factory_key_for(described_class), term_data: term_data, authority: authority) }

    it { is_expected.to be_valid }

    context 'when invalid' do
      subject!(:invalid_nomenclature) { build(factory_key_for(described_class), term_data: term_data, authority: nil) }

      let!(:expected_error_message_key) { :authority_id }
      let!(:expected_error_message) { "Authority can't be blank if id_from_auth(#{id_from_auth}) is present for #{described_class}!" }

      before(:each) do
        invalid_nomenclature.valid?
      end

      it { is_expected.not_to be_valid }

      it 'expects nomenclature to have errors' do
        expect(invalid_nomenclature.errors).to have_key(expected_error_message_key)
        expect(invalid_nomenclature.errors.full_messages).to include(expected_error_message)
      end
    end
  end
end