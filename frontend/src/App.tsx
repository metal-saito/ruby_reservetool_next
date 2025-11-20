import { Routes, Route } from 'react-router-dom'
import ReservationList from './components/ReservationList'
import ReservationForm from './components/ReservationForm'
import './App.css'

function App() {
  return (
    <div className="App">
      <header className="App-header">
        <h1>予約管理システム</h1>
      </header>
      <main className="App-main">
        <Routes>
          <Route path="/" element={<ReservationList />} />
          <Route path="/new" element={<ReservationForm />} />
        </Routes>
      </main>
    </div>
  )
}

export default App

