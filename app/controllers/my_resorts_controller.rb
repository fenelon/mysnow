class MyResortsController < ApplicationController
  def index
    @resorts = Current.user.subscribed_resorts.order(:name)
  end
end
