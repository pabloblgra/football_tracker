class User < ApplicationRecord
  has_secure_password
  has_many :favorite_teams, dependent: :destroy
  has_many :teams, through: :favorite_teams

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true

  before_create :set_registration_date

  private

  def set_registration_date
    self.registration_date ||= Time.current
  end
end
