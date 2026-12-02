# frozen_string_literal: true

module Curator
  module ControlledTerms
    module IdFromAuthAuthorityPresenceValidatable
      extend ActiveSupport::Concern

      included do
        validates_with Curator::ControlledTerms::IdFromAuthRequiresAuthorityValidator, on: :create
      end
    end
  end
end
