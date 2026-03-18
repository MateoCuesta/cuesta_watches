class HomeController < ApplicationController
  def index
    @brands = Brand.with_attached_logo
  end
end
