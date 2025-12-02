require "time"

module ReservationTool
  # 予約を表すドメインオブジェクト
  Reservation = Struct.new(
    :id,
    :user_name,
    :resource_name,
    :starts_at,
    :ends_at,
    :status,
    keyword_init: true
  ) do
    def to_h
      {
        id: id,
        user_name: user_name,
        resource_name: resource_name,
        starts_at: starts_at,
        ends_at: ends_at,
        status: status
      }
    end

    def period
      start_time = Time.parse(starts_at)
      end_time = Time.parse(ends_at)
      start_time..end_time
    end
  end
end


