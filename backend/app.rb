# frozen_string_literal: true

require "sinatra/base"
require "json"
require "rack/cors"

class ReservationAPI < Sinatra::Base
  use Rack::Cors do
    allow do
      origins "*"
      resource "*", headers: :any, methods: [:get, :post, :put, :delete, :options]
    end
  end

  configure do
    set :show_exceptions, false
    set :raise_errors, false
  end

  before do
    content_type :json
  end

  # メモリストア（簡易実装）
  @@reservations = []
  @@id_counter = 1

  # 予約一覧取得
  get "/api/v1/reservations" do
    JSON.dump(@@reservations)
  end

  # 予約作成
  post "/api/v1/reservations" do
    data = JSON.parse(request.body.read)
    
    reservation = create_reservation(data)
    if reservation[:error]
      status 422
      return JSON.dump(reservation)
    end

    @@reservations << reservation
    status 201
    JSON.dump(reservation)
  rescue JSON::ParserError
    status 400
    JSON.dump(error: "Invalid JSON")
  rescue StandardError => e
    status 500
    JSON.dump(error: e.message)
  end

  # 予約キャンセル
  delete "/api/v1/reservations/:id" do
    id = params[:id]
    reservation = @@reservations.find { |r| r[:id] == id }

    unless reservation
      status 404
      return JSON.dump(error: "Reservation not found")
    end

    reservation[:status] = "cancelled"
    status 204
    ""
  end

  # ヘルスチェック
  get "/health" do
    JSON.dump(status: "ok")
  end

  error do
    status 500
    JSON.dump(error: env["sinatra.error"].message)
  end

  private

  def create_reservation(data)
    user_name = data["user_name"] || data[:user_name]
    resource_name = data["resource_name"] || data[:resource_name]
    starts_at_str = data["starts_at"] || data[:starts_at]
    ends_at_str = data["ends_at"] || data[:ends_at]

    if user_name.nil? || user_name.empty?
      return { error: "user_name is required" }
    end
    if resource_name.nil? || resource_name.empty?
      return { error: "resource_name is required" }
    end
    if starts_at_str.nil? || starts_at_str.empty?
      return { error: "starts_at is required" }
    end
    if ends_at_str.nil? || ends_at_str.empty?
      return { error: "ends_at is required" }
    end

    begin
      starts_at = Time.parse(starts_at_str)
      ends_at = Time.parse(ends_at_str)
    rescue ArgumentError => e
      return { error: "Invalid date format: #{e.message}" }
    end

    if ends_at <= starts_at
      return { error: "ends_at must be after starts_at" }
    end

    # 重複チェック
    @@reservations.each do |r|
      next unless r[:status] == "booked"
      next unless r[:resource_name] == resource_name

      r_start = Time.parse(r[:starts_at])
      r_end = Time.parse(r[:ends_at])
      if starts_at < r_end && r_start < ends_at
        return { error: "Time slot overlaps with existing reservation" }
      end
    end

    {
      id: "RES-#{format("%04d", @@id_counter)}",
      user_name: user_name,
      resource_name: resource_name,
      starts_at: starts_at_str,
      ends_at: ends_at_str,
      status: "booked"
    }.tap { @@id_counter += 1 }
  end
end

