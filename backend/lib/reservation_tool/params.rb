require_relative "errors"

module ReservationTool
  # 必須パラメータ定義とアクセサを DSL 的に定義するためのモジュール
  module ParamDefinition
    def required_attributes(definitions)
      @required_attributes = definitions

      # メタプログラミングで、定義されたキーごとにアクセサを自動生成
      definitions.each_key do |name|
        define_method(name) do
          fetch(name)
        end
      end
    end

    def required_attributes_definitions
      @required_attributes || {}
    end
  end

  # 予約作成用のパラメータオブジェクト
  #
  # - Hash（文字列キー/シンボルキー両対応）から値を取り出し
  # - 必須チェックをまとめて行う
  class ReservationParams
    extend ParamDefinition

    # 日本語ラベル付きで必須項目を定義
    required_attributes(
      user_name: "利用者名",
      resource_name: "リソース名",
      starts_at: "開始時刻",
      ends_at: "終了時刻"
    )

    def initialize(data)
      @data = data || {}
    end

    def validate!
      self.class.required_attributes_definitions.each do |key, label|
        value = public_send(key)
        next unless value.nil? || value.to_s.strip.empty?

        raise ValidationError, "#{label}は必須です"
      end
    end

    private

    # 文字列キー/シンボルキー両方に対応して値を取り出す
    def fetch(key)
      @data[key] || @data[key.to_s]
    end
  end
end


