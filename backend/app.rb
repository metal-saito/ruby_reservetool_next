# frozen_string_literal: true

require "sinatra/base"
require "json"
require "rack/cors"

require_relative "lib/reservation_tool/errors"
require_relative "lib/reservation_tool/reservation"
require_relative "lib/reservation_tool/repository"
require_relative "lib/reservation_tool/params"
require_relative "lib/reservation_tool/service"

class ReservationAPI < Sinatra::Base
  use Rack::Cors do
    allow do
      origins "*"
      resource "*", headers: :any, methods: [:get, :post, :put, :delete, :options]
    end
  end

  configure do
    # インフラ層（リポジトリ）を一箇所で組み立てておき、
    # Sinatra の settings 経由でアプリケーション全体に注入する
    repo = ReservationTool::InMemoryReservationRepository.new

    set :reservation_repository, repo
    set :reservation_service, ReservationTool::ReservationService.new(repository: repo)

    set :show_exceptions, false
    set :raise_errors, false
  end

  before do
    content_type :json
  end

  helpers do
    # テストなどから差し替えやすいように、アクセサ経由で取得
    def reservation_repository
      settings.reservation_repository
    end

    def reservation_service
      settings.reservation_service
    end
  end

  # 予約一覧取得
  get "/api/v1/reservations" do
    JSON.dump(reservation_repository.all)
  end

  # 予約作成
  post "/api/v1/reservations" do
    data = JSON.parse(request.body.read)

    reservation = reservation_service.create(data)
    if reservation.is_a?(Hash) && reservation[:error]
      status 422
      return JSON.dump(reservation)
    end

    status 201
    JSON.dump(reservation)
  rescue JSON::ParserError
    status 400
    JSON.dump(error: "Invalid JSON")
  rescue ReservationTool::NotFound => e
    status 404
    JSON.dump(error: e.message)
  rescue StandardError => e
    status 500
    JSON.dump(error: e.message)
  end

  # 予約キャンセル
  delete "/api/v1/reservations/:id" do
    reservation_service.cancel(params[:id])
    status 204
    ""
  rescue ReservationTool::NotFound => e
    status 404
    JSON.dump(error: e.message)
  rescue StandardError => e
    status 500
    JSON.dump(error: e.message)
  end

  # ヘルスチェック
  get "/health" do
    JSON.dump(status: "ok")
  end

  error do
    status 500
    JSON.dump(error: env["sinatra.error"].message)
  end
end

