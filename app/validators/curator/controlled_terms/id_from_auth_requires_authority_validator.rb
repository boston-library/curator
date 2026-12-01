# frozen_string_literal: true


module Curator
  class ControlledTerms::IdFromAuthRequiresAuthorityValidator < ActiveModel::Validator
    def validate(record)
      return if record.id_from_auth.blank?

      record.errors.add(:id_from_auth, "Authority can't be blank if id_from_auth(#{record.id_from_auth}) is present for #{record.class}!") if record.authority.blank?
    end
  end
end
