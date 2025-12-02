# frozen_string_literal: true

require_relative "spec_helper"

RSpec.describe ReservationAPI do
  before do
    # 各テストケースごとにクリーンなリポジトリとサービスを注入する
    repo = ReservationTool::InMemoryReservationRepository.new
    described_class.set :reservation_repository, repo
    described_class.set :reservation_service, ReservationTool::ReservationService.new(repository: repo)
  end

  describe "GET /api/v1/reservations" do
    it "returns empty array when no reservations" do
      get "/api/v1/reservations"
      expect(last_response.status).to eq(200)
      expect(JSON.parse(last_response.body)).to eq([])
    end
  end

  describe "POST /api/v1/reservations" do
    let(:payload) do
      {
        user_name: "Alice",
        resource_name: "Room-A",
        starts_at: "2025-01-02T09:00:00Z",
        ends_at: "2025-01-02T10:00:00Z"
      }
    end

    it "creates a reservation" do
      post "/api/v1/reservations", payload.to_json, { "CONTENT_TYPE" => "application/json" }
      expect(last_response.status).to eq(201)
      body = JSON.parse(last_response.body)
      expect(body["id"]).to eq("RES-0001")
      expect(body["user_name"]).to eq("Alice")
    end

    it "returns 422 for invalid payload" do
      post "/api/v1/reservations", { user_name: "" }.to_json, { "CONTENT_TYPE" => "application/json" }
      expect(last_response.status).to eq(422)
    end

    it "returns 422 for overlapping reservations" do
      post "/api/v1/reservations", payload.to_json, { "CONTENT_TYPE" => "application/json" }
      expect(last_response.status).to eq(201)

      post "/api/v1/reservations", payload.to_json, { "CONTENT_TYPE" => "application/json" }
      expect(last_response.status).to eq(422)
    end
  end

  describe "DELETE /api/v1/reservations/:id" do
    it "cancels a reservation" do
      post "/api/v1/reservations", {
        user_name: "Alice",
        resource_name: "Room-A",
        starts_at: "2025-01-02T09:00:00Z",
        ends_at: "2025-01-02T10:00:00Z"
      }.to_json, { "CONTENT_TYPE" => "application/json" }
      reservation_id = JSON.parse(last_response.body)["id"]

      delete "/api/v1/reservations/#{reservation_id}"
      expect(last_response.status).to eq(204)
    end

    it "returns 404 for unknown id" do
      delete "/api/v1/reservations/UNKNOWN"
      expect(last_response.status).to eq(404)
    end
  end
end

