class User < ApplicationRecord
  belongs_to :role, optional: true
  has_secure_password

  validates :email, presence: true, uniqueness: true

  def admin?
    role&.name == 'admin'
  end

  def manager?
    role&.name == 'manager'
  end

  def staff?
    role&.name == 'staff'
  end
end
