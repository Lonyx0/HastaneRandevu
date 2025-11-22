class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum role: { admin: 0, doctor: 1, patient: 2 }

  has_one :doctor, dependent: :destroy
  has_one :patient, dependent: :destroy

  after_create :create_profile

  private

  def create_profile
    Doctor.create(user: self) if doctor?
    Patient.create(user: self) if patient?
  end
end
