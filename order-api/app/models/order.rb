class Order < ApplicationRecord
  validates :description, presence: true
  validates :user_id, presence: true
  validates :status, inclusion: { in: %w[pending confirmed cancelled] }

  after_create :schedule_notification

  private

  def schedule_notification
    OrderNotificationJob.perform_later(id, user_id)
  end
end
