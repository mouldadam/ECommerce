import Head from 'next/head'
import type { GetServerSideProps } from 'next'
import { fetchProducts, Product } from '../../lib/api'
import ProductCard from '../../components/ProductCard'

type Props = { products?: Product[] }

export default function ProductsPage({ products = [] }: Props) {
  return (
    <>
      <Head>
        <title>Products - ECommerce</title>
        <meta name="description" content="Browse products" />
      </Head>
      <div className="container">
        <h1>Products</h1>
        {products.length === 0 ? (
          <p>No products available.</p>
        ) : (
          <div className="grid">
            {products.map((p) => (
              <div key={p.id}>
                <ProductCard product={p} />
              </div>
            ))}
          </div>
        )}
      </div>
    </>
  )
}

export const getServerSideProps: GetServerSideProps<Props> = async (context) => {
  try {
      // Server-side fetch; logs appear in the Next.js server terminal
    console.log('SSRAdam: fetching products (server)')
    console.log('SSR: fetching products (server)')
    const products = await fetchProducts()
    console.log('SSR: fetched', products?.length ?? 0)
    return { props: { products: products ?? [] } }
  } catch (err) {
    console.error('SSR fetchProducts error', err)
    return { props: { products: [] } }
  }
}
