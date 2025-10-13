class UserMailer < ApplicationMailer
  def send_generated_password(user, generated_password)
    @user = user
    @generated_password = generated_password
    mail(to: @user.email, subject: "Tu cuenta ha sido creada")
  end
end
