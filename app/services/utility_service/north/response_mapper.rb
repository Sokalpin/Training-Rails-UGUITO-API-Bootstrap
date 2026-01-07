module UtilityService
  module North
    class ResponseMapper < UtilityService::ResponseMapper
      def map_notes(response)
        Array(response['notes']).map do |note|
          {
            id: note['id'],
            title: note['title'],
            content: note['content'],
            author: note['author']
          }
        end
      end

      def retrieve_books(_response_code, response_body)
        { books: map_books(response_body['libros']) }
      end

      private

      def map_books(books)
        books.map do |book|
          {
            id: book['id'],
            title: book['titulo'],
            author: book['autor'],
            genre: book['genero'],
            image_url: book['imagen_url'],
            publisher: book['editorial'],
            year: book['año']
          }
        end
      end
    end
  end
end
