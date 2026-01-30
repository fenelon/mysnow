class MagicSessionsController < ApplicationController
  allow_unauthenticated_access

  def show
    user = User.find_by_token_for(:magic_link, params[:token])

    if user
      start_new_session_for(user)
      redirect_to after_authentication_url, notice: "Signed in successfully."
    else
      redirect_to new_magic_link_path, alert: "Invalid or expired link. Please request a new one."
    end
  end
end
