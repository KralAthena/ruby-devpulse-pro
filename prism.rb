require 'colorize'
require 'tty-font'
require 'tty-box'
require 'tty-cursor'

# Ekranı temizle ve gizli imleç
cursor = TTY::Cursor
print cursor.hide
print cursor.clear_screen

font = TTY::Font.new(:doom)
colors = [:red, :light_red, :yellow, :light_yellow, :green, :light_green, :cyan, :light_cyan, :blue, :light_blue, :magenta, :light_magenta]

# Parçacık sınıfı
class Particle
  attr_accessor :x, :y, :char, :color, :speed_y

  def initialize(width, height)
    @width = width
    @height = height
    reset
  end

  def reset
    @x = rand(2..@width-2)
    @y = rand(0..@height-1)
    @char = ["*", "o", "+", ".", "x"].sample
    @color = [:red, :yellow, :green, :cyan, :blue, :magenta].sample
    @speed_y = rand(0.1..0.5)
  end

  def move
    @y += @speed_y
    reset if @y >= @height - 1
  end
end

width = 80
height = 24
particles = Array.new(20) { Particle.new(width, height) }

begin
  loop do
    # Tam ekran tamponu (buffer) oluştur
    grid = Array.new(height) { Array.new(width, " ") }
    
    # Parçacıkları hareket ettir ve yerleştir
    particles.each do |p|
      p.move
      py = p.y.to_i
      px = p.x.to_i
      if py >= 0 && py < height && px >= 0 && px < width
        grid[py][px] = p.char.colorize(p.color)
      end
    end
    
    # Başlığı ortaya yerleştir
    title_text = "RUBY PRISM"
    title_rendered = font.write(title_text).split("\n")
    start_y = (height / 2) - (title_rendered.size / 2)
    
    title_rendered.each_with_index do |line, i|
      gy = (start_y + i).to_i
      next if gy < 0 || gy >= height
      
      line_start_x = (width / 2) - (line.length / 2)
      line.chars.each_with_index do |char, j|
        gx = (line_start_x + j).to_i
        next if gx < 0 || gx >= width
        grid[gy][gx] = char.colorize(colors[(Time.now.to_f * 5).to_i % colors.size])
      end
    end

    # Manuel Kutu Çizimi (TTY::Box hatasını önlemek için)
    border_color = :cyan
    top_border = "┌ RUBY PRISM ".colorize(border_color) + ("─" * (width - 15)).colorize(border_color) + "┐".colorize(border_color)
    bottom_border = "└".colorize(border_color) + ("─" * (width - 10)).colorize(border_color) + " CTRL+C ┘".colorize(border_color)

    print cursor.move_to(0, 0)
    puts top_border
    grid.each do |row|
      print "│".colorize(border_color)
      print row.join
      puts "│".colorize(border_color)
    end
    puts bottom_border
    
    STDOUT.flush
    sleep 0.1
  end
rescue Interrupt
  print cursor.clear_screen
  print cursor.show
  puts "\n\n  Görüşürüz! Ruby ile kal.\n".bold.cyan
end
