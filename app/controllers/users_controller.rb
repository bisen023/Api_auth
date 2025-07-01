class UsersController < ApplicationController
  skip_before_action :require_authentication, only: [ :create, :index, :update, :show ]
  before_action do
    ActiveStorage::Current.url_options = { protocol: request.protocol, host: request.host, port: request.port }
  end

  def index
    @users = User.all
    render json: {
                    data: ActiveModelSerializers::SerializableResource.new(
                      @users, { each_serializer: UserSerializer }
                    ).as_json
                  }.merge(current_time: Time.now)
  end

  def create
    @user = User.new(users_params)
    if @user.save
      session = @user.sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip)
      render json: { token: session.token }, status: :created
    else
      render json: @user.errors, status: :unprocessable_entity
    end
  end

  def update
    @user = User.find(params[:id])
    if @user.update(users_params)
      render json: { user: @user }
    else
      render json: @user.errors, status: :unprocessable_entity
    end
  end

  def show
    @user = User.find(params[:id])
    render json: {
      user: {
        name: @user.fullname,
        email: @user.email_address,
        avatar_url: url_for(@user.avatar)
      }
    }
  end

  private

  def users_params
    params.require(:user).permit(:email_address, :password_digest, :fullname, :avatar)
  end
end
