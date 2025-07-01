class SessionsController < ApplicationController
  skip_before_action :require_authentication, only: [ :create, :destroy ]
  def create
    if user = User.authenticate_by(email_address: params[:email_address], password: params[:password])
      session = user.sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip)
      render json: { token: session.token }, status: :created
    else
      render json: { error: "Invalid credentials" }, status: :unauthorized
    end
  end

  def destroy
    if Current.user.nil?
      render json: { message: "Already logged out" }, status: :ok
    else
      Current.session.destroy
    end
  end
end
