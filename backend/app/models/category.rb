class Category < ApplicationRecord
  has_many :expenses, dependent: :destroy

  # Category names are user-facing labels and back a unique index, so they must
  # be present and unique (case-insensitively, to avoid "Food" vs "food"). (FEATURE-001)
  validates :name, presence: true,
                   uniqueness: { case_sensitive: false },
                   length: { maximum: 100 }
end
