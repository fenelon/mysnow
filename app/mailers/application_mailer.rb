class ApplicationMailer < ActionMailer::Base
  default from: "MySnow <alert@mysnow.info>"
  layout "mailer"
end
