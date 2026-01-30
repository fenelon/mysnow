class AlertMailer < ApplicationMailer
  def powder_alert(user, alerts)
    @user = user
    @alerts = alerts

    mail to: user.email_address, subject: "Powder Alert! #{alerts.size} resort#{'s' if alerts.size > 1} with fresh snow"
  end
end
