class Invite < ApplicationRecord
  belongs_to :inviter, class_name: 'User', foreign_key: 'inviter_id'
  belongs_to :invitee, class_name: 'User', foreign_key: 'invitee_id', optional: true

  scope :left, -> { where(email: nil) }
  scope :used, -> { where.not(email: nil) }

  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP },
                    allow_nil: true
end
