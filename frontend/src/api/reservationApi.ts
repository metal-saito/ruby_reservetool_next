import axios from 'axios'
import type { Reservation, CreateReservationRequest } from '../types/reservation'

const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:9292'

// 他の API モジュールからも再利用しやすい、共通 Axios インスタンス
export const apiClient = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    'Content-Type': 'application/json',
  },
})

// 予約 API 用の薄いラッパー
export const reservationApi = {
  async getAll(): Promise<Reservation[]> {
    const response = await apiClient.get<Reservation[]>('/api/v1/reservations')
    return response.data
  },

  async create(data: CreateReservationRequest): Promise<Reservation> {
    try {
      const response = await apiClient.post<Reservation>('/api/v1/reservations', data)
      return response.data
    } catch (error: any) {
      if (error.response?.data?.error) {
        throw new Error(error.response.data.error)
      }
      throw error
    }
  },

  async cancel(id: string): Promise<void> {
    await apiClient.delete(`/api/v1/reservations/${id}`)
  },
}

