module Api
  module V1
    class NotesController < ApplicationController
      before_action :authenticate_user!

      def index_async
        response = execute_async(RetrieveNotesWorker, current_user.id, index_async_params)
        async_custom_response(response)
      end

      private

      def index_async_params
        params.permit(:author)
      end
    end
  end
end
