import { useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { reservationApi } from '../api/reservationApi'
import type { CreateReservationRequest } from '../types/reservation'
import './ReservationForm.css'

function ReservationForm() {
  const navigate = useNavigate()
  const [formData, setFormData] = useState<CreateReservationRequest>({
    user_name: '',
    resource_name: '',
    starts_at: '',
    ends_at: '',
  })
  const [error, setError] = useState<string | null>(null)
  const [submitting, setSubmitting] = useState(false)

  const handleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const { name, value } = e.target
    setFormData((prev) => ({ ...prev, [name]: value }))
    setError(null)
  }

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setError(null)
    setSubmitting(true)

    try {
      // datetime-localの値をISO8601形式に変換
      const startsAt = new Date(formData.starts_at).toISOString()
      const endsAt = new Date(formData.ends_at).toISOString()

      await reservationApi.create({
        ...formData,
        starts_at: startsAt,
        ends_at: endsAt,
      })
      navigate('/')
    } catch (err: any) {
      if (err?.response?.data?.error) {
        setError(err.response.data.error)
      } else if (err instanceof Error) {
        setError(err.message)
      } else {
        setError('予約の作成に失敗しました')
      }
    } finally {
      setSubmitting(false)
    }
  }

  return (
    <div className="reservation-form">
      <div className="form-header">
        <h2>新規予約</h2>
        <button className="btn btn-secondary" onClick={() => navigate('/')}>
          戻る
        </button>
      </div>

      {error && <div className="error-message">{error}</div>}

      <form onSubmit={handleSubmit}>
        <div className="form-group">
          <label htmlFor="user_name">利用者名 *</label>
          <input
            type="text"
            id="user_name"
            name="user_name"
            value={formData.user_name}
            onChange={handleChange}
            required
            placeholder="例: 山田太郎"
          />
        </div>

        <div className="form-group">
          <label htmlFor="resource_name">リソース名 *</label>
          <input
            type="text"
            id="resource_name"
            name="resource_name"
            value={formData.resource_name}
            onChange={handleChange}
            required
            placeholder="例: 会議室A"
          />
        </div>

        <div className="form-group">
          <label htmlFor="starts_at">開始時刻 *</label>
          <input
            type="datetime-local"
            id="starts_at"
            name="starts_at"
            value={formData.starts_at}
            onChange={handleChange}
            required
          />
        </div>

        <div className="form-group">
          <label htmlFor="ends_at">終了時刻 *</label>
          <input
            type="datetime-local"
            id="ends_at"
            name="ends_at"
            value={formData.ends_at}
            onChange={handleChange}
            required
          />
        </div>

        <div className="form-actions">
          <button type="submit" className="btn btn-primary" disabled={submitting}>
            {submitting ? '作成中...' : '予約を作成'}
          </button>
          <button
            type="button"
            className="btn btn-secondary"
            onClick={() => navigate('/')}
          >
            キャンセル
          </button>
        </div>
      </form>
    </div>
  )
}

export default ReservationForm

