class OrderNotificationJob < ApplicationJob
  queue_as :default

  def perform(order_id, user_id)
    order = Order.find(order_id)

    # In real life: send an email here
    # For now: just log it so we can see async processing working
    Rails.logger.info("=============================================")
    Rails.logger.info("EMAIL SENT: Order ##{order.id} confirmed!")
    Rails.logger.info("To user: #{user_id}")
    Rails.logger.info("Order: #{order.description}")
    Rails.logger.info("Status: #{order.status}")
    Rails.logger.info("=============================================")
  end
end
