namespace :default_image_to_users do
  task add_avatar: :environment do
    users = User.all
    users.each do |user|
      unless user.avatar.attached?
        user.avatar.attach(io: File.open(Rails.root.join("public", "cover.jpg")), filename: "cover.jpg", content_type: "image/jpg")
        user.save
      end
    end
  end
end
