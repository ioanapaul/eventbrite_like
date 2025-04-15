class UserMailer < ApplicationMailer
  default from: 'no-reply@eventbrite-like.fr'

  def welcome_email(user)
    @user = user
    @url = 'http://eventbrite-like.fr/login'
    mail(to: @user.email, subject: 'Bienvenue sur notre site Eventbrite-like!')
  end
end
