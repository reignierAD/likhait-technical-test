class Expense < ApplicationRecord
  belongs_to :category

  # Expenses record money already spent, so a future date is never valid.
  # This mirrors the client-side guard so the rule holds even if a request
  # bypasses the UI. (BONUS-001)
  validate :date_cannot_be_in_the_future

  private

  def date_cannot_be_in_the_future
    return if date.blank?

    errors.add(:date, "can't be in the future") if date > Date.current
  end
end
