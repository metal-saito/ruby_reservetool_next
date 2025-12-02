require_relative "reservation"

module ReservationTool
  # 予約の永続化まわりのインターフェース
  class ReservationRepository
    def all
      raise NotImplementedError
    end

    def find(id)
      raise NotImplementedError
    end

    def save(reservation)
      raise NotImplementedError
    end

    def next_id
      raise NotImplementedError
    end

    def overlaps?(resource_name:, starts_at:, ends_at:)
      raise NotImplementedError
    end
  end

  # メモリ上だけで管理する簡易実装
  class InMemoryReservationRepository < ReservationRepository
    def initialize
      @reservations = []
      @id_counter = 1
    end

    # 一覧取得（API レスポンス向けに Hash の配列を返す）
    def all
      @reservations.map(&:to_h)
    end

    def find(id)
      @reservations.find { |r| r.id == id }
    end

    def save(reservation)
      index = @reservations.index { |r| r.id == reservation.id }
      if index
        @reservations[index] = reservation
      else
        @reservations << reservation
      end
      reservation
    end

    def next_id
      "RES-#{format('%04d', @id_counter)}".tap { @id_counter += 1 }
    end

    # 予約時間帯の重複チェック
    def overlaps?(resource_name:, starts_at:, ends_at:)
      @reservations.any? do |r|
        next false unless r.status == "booked"
        next false unless r.resource_name == resource_name

        existing_range = r.period
        starts_at < existing_range.end && existing_range.begin < ends_at
      end
    end

    # テストなどから状態をリセットしたいときに使うユーティリティ
    def reset!
      @reservations.clear
      @id_counter = 1
    end
  end
end


