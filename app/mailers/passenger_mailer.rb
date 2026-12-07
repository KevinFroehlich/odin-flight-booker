class PassengerMailer < ApplicationMailer
  default from: "notifications@example.com"

  def confirmation_mail
    @passenger = params[:passenger]
    @url  = "http://example.com/login"
    mail(to: @passenger.email, subject: "Welcome to My Awesome Site")
  end
end
