import Link from 'next/link'
import { Product } from '../lib/api'

export default function ProductCard({ product }: { product: Product }) {
  return (
    <div className="card">
      <h3>{product.name}</h3>
      <p>{product.description}</p>
      <p><strong>GBP{product.price.toFixed(2)}</strong></p>
      <Link href={`/products/${product.id}`}>View</Link>
    </div>
  )
}
