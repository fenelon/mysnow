class MagicLinksController < ApplicationController
  allow_unauthenticated_access
  rate_limit to: 5, within: 3.minutes, only: :create, with: -> { redirect_to new_magic_link_path, alert: "Too many requests. Try again later." }

  def new
  end

  def create
    user = User.find_or_create_by!(email_address: params[:email_address]) do |u|
      u.password = SecureRandom.hex(32)
    end

    AuthMailer.magic_link(user).deliver_later
    redirect_to new_magic_link_path, notice: "Check your email for a sign-in link."
  end
end
