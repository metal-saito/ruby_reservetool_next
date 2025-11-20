import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { reservationApi } from '../api/reservationApi'
import type { Reservation } from '../types/reservation'
import './ReservationList.css'

function ReservationList() {
  const [reservations, setReservations] = useState<Reservation[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    loadReservations()
  }, [])

  const loadReservations = async () => {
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
  }

  const handleCancel = async (id: string) => {
    if (!confirm('この予約をキャンセルしますか？')) {
      return
    }

    try {
      await reservationApi.cancel(id)
      await loadReservations()
    } catch (err) {
      alert(err instanceof Error ? err.message : 'キャンセルに失敗しました')
    }
  }

  if (loading) {
    return <div className="loading">読み込み中...</div>
  }

  if (error) {
    return <div className="error">エラー: {error}</div>
  }

  const activeReservations = reservations.filter((r) => r.status === 'booked')

  return (
    <div className="reservation-list">
      <div className="reservation-list-header">
        <h2>予約一覧</h2>
        <Link to="/new" className="btn btn-primary">
          新規予約
        </Link>
      </div>

      {activeReservations.length === 0 ? (
        <div className="empty-state">
          <p>予約はまだありません。</p>
          <Link to="/new" className="btn btn-primary">
            最初の予約を作成
          </Link>
        </div>
      ) : (
        <table className="reservation-table">
          <thead>
            <tr>
              <th>ID</th>
              <th>利用者</th>
              <th>リソース</th>
              <th>開始時刻</th>
              <th>終了時刻</th>
              <th>操作</th>
            </tr>
          </thead>
          <tbody>
            {activeReservations.map((reservation) => (
              <tr key={reservation.id}>
                <td>{reservation.id}</td>
                <td>{reservation.user_name}</td>
                <td>{reservation.resource_name}</td>
                <td>{new Date(reservation.starts_at).toLocaleString('ja-JP')}</td>
                <td>{new Date(reservation.ends_at).toLocaleString('ja-JP')}</td>
                <td>
                  <button
                    className="btn btn-danger"
                    onClick={() => handleCancel(reservation.id)}
                  >
                    キャンセル
                  </button>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      )}
    </div>
  )
}

export default ReservationList

