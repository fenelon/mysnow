class DailyAlertJob < ApplicationJob
  queue_as :default

  def perform
    User.joins(:subscriptions).distinct.find_each do |user|
      alerts = user.subscribed_resorts.filter_map do |resort|
        AlertConditionChecker.new(resort).alert_data
      end

      next if alerts.empty?

      AlertMailer.powder_alert(user, alerts).deliver_later
    end
  end
end
