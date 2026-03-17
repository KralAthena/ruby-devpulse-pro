require 'active_record'
require 'sqlite3'
require 'faker'
require 'terminal-table'
require 'colorize'
require 'tty-font'
require 'tty-cursor'

ActiveRecord::Base.establish_connection(
  adapter: 'sqlite3',
  database: 'db/ruby_devpulse.sqlite3'
)

class CreateSchema < ActiveRecord::Migration[7.0]
  def change
    create_table :developers, if_not_exists: true do |t|
      t.string :ad_soyad
      t.string :unvan
      t.integer :verimlilik_puani
      t.string :ana_dil
      t.timestamps
    end
  end
end

CreateSchema.new.change unless ActiveRecord::Base.connection.table_exists?(:developers)

class Developer < ActiveRecord::Base
  validates :ad_soyad, presence: true
end

class DevPulseEngine
  def initialize
    @cursor = TTY::Cursor
    @font = TTY::Font.new(:doom)
    @unvanlar = ["Junior Dev", "Middle Dev", "Senior Dev", "Lead Architect", "CTO"]
    @diller = ["Ruby", "Python", "JavaScript", "Go", "Rust"]
  end

  def temizle
    print @cursor.clear_screen
    print @cursor.move_to(0, 0)
  end

  def splash_ekrani
    temizle
    puts "\n" * 2
    baslik = @font.write("DEV - PULSE").colorize(:cyan)
    puts baslik
    puts " " * 10 + "Ruby Developer Yönetim Sistemi v2.0".bold.white
    puts " " * 10 + "-----------------------------------".cyan
    sleep 1.5
  end

  def veri_ekle
    puts " " * 5 + "🔄 Veriler Güncelleniyor...".yellow
    3.times do 
      Developer.create(
        ad_soyad: Faker::Name.name,
        unvan: @unvanlar.sample,
        verimlilik_puani: rand(60..100),
        ana_dil: @diller.sample
      )
    end
    sleep 0.5
  end

  def panel
    loop do
      temizle
      puts "┌" + "─" * 78 + "┐"
      puts "│" + " DEV-PULSE YÖNETİM PANELİ ".center(78).bold.white.on_cyan + "│"
      puts "└" + "─" * 78 + "┘"
      
      devs = Developer.last(12)
      rows = devs.map do |d|
        [d.id, d.ad_soyad.bold, d.unvan.colorize(:yellow), d.ana_dil.colorize(:green), "%#{d.verimlilik_puani}"]
      end

      table = Terminal::Table.new do |t|
        t.headings = ['ID', 'Yazılımcı', 'Ünvan', 'Ana Dil', 'Verimlilik']
        t.rows = rows
        t.style = { border_i: "+", border_x: "-", border_y: "|" }
      end

      puts table
      
      puts "\n" + " [E] Yeni Kayıt Ekle | [R] Rastgele Üret | [Q] Çıkış ".center(80).white.on_blue
      
      secim = gets.chomp.downcase
      case secim
      when 'r'
        veri_ekle
      when 'e'
        temizle
        puts "--- Yeni Yazılımcı Kaydı ---".bold.cyan
        print "Ad Soyad: "; ad = gets.chomp
        print "Ünvan (Jr/Mid/Sr/Lead): "; un = gets.chomp
        print "Ana Dil: "; dil = gets.chomp
        Developer.create(ad_soyad: ad, unvan: un, ana_dil: dil, verimlilik_puani: rand(70..100))
        puts "Kaydedildi!".green; sleep 1
      when 'q'
        break
      end
    end
  end

  def baslat
    splash_ekrani
    panel
  end
end

begin
  app = DevPulseEngine.new
  app.baslat
rescue Interrupt
  puts "\n\n👋 Sistem Kapatılıyor. İyi Çalışmalar!".bold.cyan
end
