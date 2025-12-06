import Link from 'next/link'

export default function Header() {
  return (
    <header style={{ borderBottom: '1px solid #eee', padding: '0.5rem 0' }}>
      <div className="container">
        <nav>
          <Link href="/">Home</Link> | <Link href="/products">Products</Link> | <Link href="/cart">Cart</Link> | <Link href="/account/login">Login</Link>
        </nav>
      </div>
    </header>
  )
}
