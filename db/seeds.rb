require "benchmark"
#GC.disable

result = Benchmark.measure do
  artist_records = 500.times.map do |i|
    {
      name: "Artist #{i}",
      description: "Description for artist #{i}",
      wikipedia: "https://en.wikipedia.org/wiki/Artist_#{i}",
      website: "https://artist#{i}.com"
    }
  end
  Artist.insert_all(artist_records)

  album_records = 1000.times.map do |i|
    {
      title: "Album #{i}",
      artist_id: (i % 500) + 1,
    }
  end
  Album.insert_all(album_records)

  Shrine.storages[:cache].clear!
  Shrine.storages[:store].clear!
  image_benchmark = Benchmark.measure do
    Album.find_each do |album|
      cover_name = "Cover.jpg"
      cover_path = Rails.root.join(cover_name)
      raise "Could not find cover file #{cover_name}" unless FileTest.exist?(cover_name)

      # Local cover upload.
      album.cover = File.open(cover_path)
      album.cover_derivatives! # Generate derivatives via libvips.
      album.save
    end
  end
  puts "\n=== Image Processing Only ==="
  puts "User CPU: #{image_benchmark.utime}s"
  puts "System CPU: #{image_benchmark.stime}s"
  puts "Real time: #{image_benchmark.real}s"
  puts "==============================\n"

  Shrine.storages[:cache].clear!
end

puts "\n=== Benchmark Results ==="
puts "User CPU: #{result.utime}s"
puts "System CPU: #{result.stime}s"
puts "Real time: #{result.real}s"
puts "========================\n"
