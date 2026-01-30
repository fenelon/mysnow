class ResortsController < ApplicationController
  allow_unauthenticated_access

  def index
    resorts = Resort.all
    resorts = resorts.search(params[:query]) if params[:query].present?
    @grouped_resorts = resorts.order(:name).group_by(&:country).sort_by { |country, _| country }
  end

  def show
    @resort = Resort.find(params[:id])
    @weather = @resort.latest_weather
  end
end
