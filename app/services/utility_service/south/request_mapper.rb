module UtilityService
  module South
    class RequestMapper < UtilityService::RequestMapper
      def retrieve_books(params)
        {
          Autor: params['author']
        }
      end

      def retrieve_notes(params)
        url = utility.notes_data_url
        query = {
          author: params['author']
        }
        [url, query]
      end
    end
  end
end
