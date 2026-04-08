class Book 
    attr_accessor :title, :author, :status

    def initialize(title, author)
        @title = title
        @author = author
        @status = "available"
    end

    def borrow
        if @status == "available"
            puts "You have borrowed #{@title} by #{@author}."
            @status = "borrowed"
        else
            puts "Sorry, #{@title} is currently not available."
        end
    end

    def return_book
        if @status == "borrowed"
            @status = "available"
            puts "You have returned #{@title} by #{@author}."
        else
            puts "#{@title} was not borrowed."
        end
    end

    def display_info
        puts "Title: #{@title}, Author: #{@author}, Status: #{@status}"
    end

    def status
        @status
    end

    def self.available_books(books)
        books.select { |book| book.status == "available" }
    end

end

books = []
books << Book.new("The Great Gatsby", "F. Scott Fitzgerald")
books << Book.new("To Kill a Mockingbird", "Harper Lee")
books << Book.new("1984", "George Orwell")
books.each { |book| book.display_info }
books[0].borrow
books[1].borrow
books.each { |book| book.display_info }
books[0].return_book
books.each { |book| book.display_info }
puts "Available books:"
Book.available_books(books).each do |book|
  book.display_info
end