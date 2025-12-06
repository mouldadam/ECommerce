import { useState } from 'react'
import type { OrderItem } from '../../lib/api'

export default function CartPage() {
  const [items, setItems] = useState<OrderItem[]>([])
  return (
    <div className="container">
      <h1>Your Cart</h1>
      {items.length === 0 ? <p>Cart is empty</p> : (
        <ul>
          {items.map((it, idx) => <li key={idx}>{it.productId} x {it.quantity}</li>)}
        </ul>
      )}
    </div>
  )
}
