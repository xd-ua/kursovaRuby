class Admin::BaseController < ApplicationController
  before_action :require_admin!
  layout "application"
end
