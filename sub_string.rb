def substrings(string ,dictionary)
  result =Hash.new(0)

  words = string.downcase.split

  words.each do |word|
    dictionary.each do |dict_word|
      if word.include?(dict_word)
        result[dict_word]+=1
      end
    end
  end

  result
end

dictionary = [
  "below", "down", "go", "going", "horn", "how",
  "howdy", "it", "i", "low", "own", "part",
  "partner", "sit"
]

puts substrings("below", dictionary)

puts substrings("Howdy partner, sit down! How's it going?", dictionary)