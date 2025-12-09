module UtilityService
  module North
    class RequestMapper < UtilityService::RequestMapper
      def retrieve_books(params)
        {
          autor: params['author']
        }
      end

      def retrieve_notes(params)
        url = utility.notes_data_url
        query = {
          author: params['author'],
          page: params['page'],
          per_page: params['per_page']
        }
        [url, query]
      end
    end
  end
end
