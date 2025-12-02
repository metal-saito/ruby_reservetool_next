require_relative "errors"
require_relative "reservation"
require_relative "repository"
require_relative "params"

module ReservationTool
  # 予約のユースケース（アプリケーションサービス）を担うクラス
  class ReservationService
    def initialize(repository:)
      @repository = repository
    end

    # 予約を新規作成する
    #
    # 戻り値:
    # - 成功時: 予約 Hash
    # - 入力エラー時: { error: "..." }
    def create(raw_params)
      params = ReservationParams.new(raw_params)
      params.validate!

      starts_at = parse_time(params.starts_at)
      ends_at = parse_time(params.ends_at)

      if ends_at <= starts_at
        raise ValidationError, "終了時刻は開始時刻より後である必要があります"
      end

      if @repository.overlaps?(resource_name: params.resource_name, starts_at:, ends_at:)
        raise ValidationError, "既存の予約と時間が重複しています"
      end

      reservation = Reservation.new(
        id: @repository.next_id,
        user_name: params.user_name,
        resource_name: params.resource_name,
        starts_at: params.starts_at,
        ends_at: params.ends_at,
        status: "booked"
      )

      @repository.save(reservation)
      reservation.to_h
    rescue ValidationError => e
      { error: e.message }
    end

    # 予約をキャンセルする
    def cancel(id)
      reservation = @repository.find(id)
      raise NotFound, "Reservation not found" unless reservation

      reservation.status = "cancelled"
      @repository.save(reservation)
      nil
    end

    private

    def parse_time(str)
      Time.parse(str)
    rescue ArgumentError => e
      raise ValidationError, "日付の形式が正しくありません: #{e.message}"
    end
  end
end


