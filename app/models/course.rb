class Course < ApplicationRecord
  has_many :assignments, dependent: :destroy
  validates :title, presence: true
end
