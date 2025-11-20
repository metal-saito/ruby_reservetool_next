export interface Reservation {
  id: string
  user_name: string
  resource_name: string
  starts_at: string
  ends_at: string
  status: 'booked' | 'cancelled'
}

export interface CreateReservationRequest {
  user_name: string
  resource_name: string
  starts_at: string
  ends_at: string
}

