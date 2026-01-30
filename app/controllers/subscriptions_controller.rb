class SubscriptionsController < ApplicationController
  include ActionView::RecordIdentifier

  def create
    resort = Resort.find(params[:resort_id])
    subscription = Current.user.subscriptions.create(resort: resort)

    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.replace(dom_id(resort), partial: "resorts/resort_card", locals: { resort: resort }) }
      format.html { redirect_to resort, notice: "Subscribed to #{resort.name}." }
    end
  end

  def destroy
    subscription = Current.user.subscriptions.find(params[:id])
    resort = subscription.resort
    subscription.destroy

    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.replace(dom_id(resort), partial: "resorts/resort_card", locals: { resort: resort }) }
      format.html { redirect_to resort, notice: "Unsubscribed from #{resort.name}." }
    end
  end
end
