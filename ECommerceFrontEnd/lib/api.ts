export type Product = {
  id: number
  name: string
  description?: string
  price: number
  imageUrl?: string | null
}

// For client-side, NEXT_PUBLIC_API_URL is used. For server-side use API_SERVER_URL or fallback to localhost HTTP.
const clientApiUrl = process.env.NEXT_PUBLIC_API_URL || 'http://localhost:3000'
const serverApiUrl = process.env.API_SERVER_URL || process.env.NEXT_PUBLIC_API_URL || 'http://localhost:5221'

const isServer = typeof window === 'undefined'
const apiUrl = isServer ? serverApiUrl : clientApiUrl

if (isServer) {
  console.log('lib/api running on server, using apiUrl=', apiUrl)
}

function mapProduct(api: any): Product {
  return {
    id: api.id ?? api.Id,
    name: api.name ?? api.Name,
    description: api.description ?? api.Description ?? null,
    price: api.price ?? api.Price ?? 0,
    imageUrl: api.imageUrl ?? api.ImageUrl ?? null
  }
}

async function safeJson(res: Response) {
  const text = await res.text().catch(() => '')
  try { return JSON.parse(text) } catch { return text }
}

export async function fetchProducts(): Promise<Product[]> {
  const url = `${apiUrl.replace(/\/+$/, '')}/api/products`
  try {
    if (isServer) console.log('fetchProducts server fetch to', url)
    const res = await fetch(url)
    if (!res.ok) {
      const body = await safeJson(res)
      const msg = `HTTP ${res.status} ${res.statusText} - ${JSON.stringify(body)}`
      if (isServer) console.error('fetchProducts response error', msg)
      throw new Error(msg)
    }
    const data = await res.json()
    return data.map((p: any) => mapProduct(p))
  } catch (err: any) {
    if (isServer) {
      console.error('fetchProducts network error', err?.message ?? err, 'url=', url)
    }
    throw err
  }
}

export async function fetchProduct(id: number): Promise<Product> {
  const url = `${apiUrl.replace(/\/+$/, '')}/api/products/${id}`
  try {
    if (isServer) console.log('fetchProduct server fetch to', url)
    const res = await fetch(url)
    if (!res.ok) {
      const body = await safeJson(res)
      throw new Error(`HTTP ${res.status} ${res.statusText} - ${JSON.stringify(body)}`)
    }
    const data = await res.json()
    return mapProduct(data)
  } catch (err) {
    if (isServer) console.error('fetchProduct network error', err, 'url=', url)
    throw err
  }
}

export type OrderItem = { productId: number; quantity: number; unitPrice: number }
export type OrderDto = { id?: number; customerId: string; total: number; items: OrderItem[] }

export async function createOrder(order: OrderDto, token?: string) {
  const url = `${apiUrl.replace(/\/+$/, '')}/api/orders`
  const res = await fetch(url, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      ...(token ? { Authorization: `Bearer ${token}` } : {})
    },
    body: JSON.stringify(order)
  })
  if (!res.ok) {
    const text = await res.text()
    throw new Error(text || 'Failed to create order')
  }
  return res.json()
}

export async function login(email: string, password: string) {
  const url = `${apiUrl.replace(/\/+$/, '')}/api/account/login`
  const res = await fetch(url, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ email, password })
  })
  if (!res.ok) throw new Error('Login failed')
  return res.json()
}

export async function register(email: string, password: string) {
  const url = `${apiUrl.replace(/\/+$/, '')}/api/account/register`
  const res = await fetch(url, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ email, password })
  })
  if (!res.ok) {
    const text = await res.text()
    throw new Error(text || 'Registration failed')
  }
  return res.json()
}
