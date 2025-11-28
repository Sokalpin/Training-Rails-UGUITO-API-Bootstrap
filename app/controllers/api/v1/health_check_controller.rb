module Api
  module V1
    class HealthCheckController < ApplicationController
      def show
        render json: { status: 'ok' }
      end
    end
  end
end
