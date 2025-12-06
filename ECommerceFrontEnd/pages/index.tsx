import Link from 'next/link'

export default function Home() {
  return (
    <div className="container">
      <h1>Welcome to ECommerce</h1>
      <p><Link href="/products">Browse products</Link></p>
    </div>
  )
}
