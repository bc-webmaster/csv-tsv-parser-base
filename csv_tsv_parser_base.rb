
# A general csv parser that's reusable
# - So I don't have to keep looking up boilerplate
# - Use optparse
#   - --s1 --s2 --s3 are the options for slurping files
#     - or maybe --slurp/-s with multiple files possible?
#   - --p1 --p2 --p3 are the options for progressive reading files (line by line)
#     - or maybe --progressive/-p with multiple files possible?
# - Do the slurps before the progressives
# - Include an easy way in the code to specify headers or not
#   - Assume headers by default?
# - What other things can I build in?
#   - Maybe some misc helper functions, like mark_up_pct() and mark_up_amt()
#   - Maybe some default parsings, like the monsoon one?
# - Try to keep it to one smallish file so it's easy to understand AND easy to move from place to place?
#   - Maybe if you have any complicated things, like a default monsoon processor, it can be a separate file that you need to #include ?
#     - Would this need a plugin system? Or is that overkill?
# - Can it be designed in such a way that it becomes the base file in all my processors?
#   - Use the same base file in all processors with only minor tweaks between them
#     - Like renaming --p1 to be relevant
#   - Use additional files for the main differences

# line by line, memory efficient: ----------------

require 'csv'

CSV.foreach("data.csv") do |row|
  # Each row is parsed as an Array of strings
  puts "Name: #{row[0]}, Age: #{row[1]}"
end

# all in one go: -------------------

require 'csv'

# Returns a two-dimensional Array of Arrays
data = CSV.read("data.csv")
puts data[1][0] # Accesses row 2, column 1


# parse headers --------------------

require 'csv'

CSV.foreach("data.csv", headers: true) do |row|
  # Access values by their column header string
  puts "User: #{row["Name"]} works as a #{row["Role"]}"
end

# useful options:

# `col_sep: '\t'`
#   Changes the column delimiter to tabs if your file uses tabs instead of commas.

# `header_converters: :symbol`
#   Converts your header names into clean Ruby symbols (e.g., row[:name]).

# `converters: :numeric`
#   Automatically converts integer and float string fields into true Ruby integers and floats.

# `liberal_parsing: true`
#   Read a CSV file leniently, recover gracefully from common data formatting errors, such as unescaped or misplaced double quotes.

# `quote_char: nil`
#   Entirely disables quote parsing if the file has unclosed or raw double quotes throughout the text.

# `invalid: :replace`
#   Safely skips or replaces corrupted or malformed byte sequences inside the file stream
