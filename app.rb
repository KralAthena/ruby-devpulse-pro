require 'sinatra'
require 'active_record'
require 'sqlite3'
require 'json'

ActiveRecord::Base.establish_connection(
  adapter: 'sqlite3',
  database: 'db/ruby_devpulse.sqlite3'
)

class Developer < ActiveRecord::Base; end

set :port, 4567
set :server, :webrick

get '/' do
  if ActiveRecord::Base.connection.table_exists?(:developers)
    @arama = params[:search]
    if @arama && !@arama.empty?
      @yazilimcilar = Developer.where("ad_soyad LIKE ?", "%#{@arama}%").order(created_at: :desc)
    else
      @yazilimcilar = Developer.order(created_at: :desc).limit(15)
    end
    
    @toplam_kisi = Developer.count
    @ort_verimlilik = @toplam_kisi > 0 ? (Developer.sum(:verimlilik_puani) / @toplam_kisi) : 0
    @unvan_dagilimi = Developer.group(:unvan).count.to_json
    @dil_dagilimi = Developer.group(:ana_dil).count.to_json
  else
    @yazilimcilar = []
    @toplam_kisi = 0
    @ort_verimlilik = 0
    @unvan_dagilimi = "{}".to_json
    @dil_dagilimi = "{}".to_json
  end
  erb :index
end

get '/api/durum' do
  content_type :json
  {
    sistem: "AKTİF",
    toplam_kayit: Developer.count,
    son_guncelleme: Time.now.strftime("%H:%M:%S")
  }.to_json
end
