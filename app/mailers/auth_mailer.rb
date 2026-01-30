class AuthMailer < ApplicationMailer
  def magic_link(user)
    @user = user
    @token = user.generate_token_for(:magic_link)
    @url = magic_session_url(token: @token)

    mail to: user.email_address, subject: "Sign in to MySnow"
  end
end
