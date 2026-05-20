class OrdersController < ApplicationController
  # GET /orders
  def index
    orders = Order.where(user_id: current_user_id).order(created_at: :desc)
    render json: orders
  end

  # POST /orders
  def create
    order = Order.new(
      description: params[:description],
      user_id: current_user_id,
      status: "pending"
    )

    if order.save
      render json: { message: "Order created", order: order }, status: :created
    else
      render json: { errors: order.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /orders/:id
  def destroy
    order = Order.find_by(id: params[:id], user_id: current_user_id)

    if order.nil?
      return render json: { error: "Order not found" }, status: :not_found
    end

    order.update(status: "cancelled")
    render json: { message: "Order cancelled", order: order }
  end
end
