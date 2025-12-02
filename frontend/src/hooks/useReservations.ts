import { useCallback, useEffect, useState } from 'react'
import { reservationApi } from '../api/reservationApi'
import type { Reservation, CreateReservationRequest } from '../types/reservation'

// 予約一覧取得やキャンセルをまとめたカスタムフック
// UI コンポーネント側は、このフックが提供する値と関数だけを意識すればよいようにする
export function useReservations() {
  const [reservations, setReservations] = useState<Reservation[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)

  const loadReservations = useCallback(async () => {
    try {
      setLoading(true)
      setError(null)
      const data = await reservationApi.getAll()
      setReservations(data)
    } catch (err) {
      setError(err instanceof Error ? err.message : '予約の取得に失敗しました')
    } finally {
      setLoading(false)
    }
  }, [])

  const cancelReservation = useCallback(
    async (id: string) => {
      await reservationApi.cancel(id)
      await loadReservations()
    },
    [loadReservations],
  )

  useEffect(() => {
    loadReservations()
  }, [loadReservations])

  return {
    reservations,
    loading,
    error,
    reload: loadReservations,
    cancel: cancelReservation,
  }
}


