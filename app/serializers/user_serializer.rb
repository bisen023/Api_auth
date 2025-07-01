class UserSerializer < ActiveModel::Serializer
  attributes :id, :fullname, :email_address, :added_time?, :avatar_url
  has_many :projects

  def added_time?
    object.created_at
  end

  def is_current_time
    instance_options[:current_time]
  end

  def avatar_url
    object.avatar.url
  end
end
