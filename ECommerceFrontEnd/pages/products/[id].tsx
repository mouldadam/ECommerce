import type { GetServerSideProps } from 'next'
import { fetchProduct, Product } from '../../lib/api'

export default function ProductPage({ product }: { product: Product }) {
  return (
    <div className="container">
      <h1>{product.name}</h1>
      <p>{product.description}</p>
      <p><strong>${product.price.toFixed(2)}</strong></p>
    </div>
  )
}

export const getServerSideProps: GetServerSideProps = async (ctx) => {
  const id = Number(ctx.params?.id)
  const product = await fetchProduct(id)
  return { props: { product } }
}
