class User < ApplicationRecord
    # 1. Validate the presence of all fields
    validates :name, :dob, :email, :phone_number, presence: true

    # 2. Validate email structure using RegEx
    validates :email, format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }

    # 3. Validate email uniqueness at the model level (case-insensitive)
    validates :email, uniqueness: { case_sensitive: false }

end
