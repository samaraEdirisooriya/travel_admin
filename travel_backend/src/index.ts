import { Hono } from 'hono'
import { cors } from 'hono/cors'

type Bindings = {
    DB: D1Database
    AI: any
}

const app = new Hono<{ Bindings: Bindings }>()

app.use('*', cors())

app.get('/', (c) => {
    return c.json({ message: 'Travel Admin Cloudflare Hono Backend is running!' })
})

app.post('/api/calculate', async (c) => {
    const body = await c.req.json()
    const { pax, nights, packageTier } = body

    // Stub calculation
    const baseCost = pax * nights * (packageTier === 'Save' ? 100 : 200)
    const margin = 0.15
    const gross = baseCost * (1 + margin)

    return c.json({
        net_cost: baseCost,
        suggested_margin: margin,
        gross_total: gross,
        currency: "KRW",
        breakdown: [
            { description: `Hotel (${nights} nights)`, netCost: baseCost * 0.6, currency: "THB" },
            { description: "Meals", netCost: baseCost * 0.2, currency: "THB" },
            { description: "Transport", netCost: baseCost * 0.2, currency: "THB" }
        ]
    })
})

app.get('/api/ai-match', async (c) => {
    // Stub LLM Response using built-in Cloudflare Worker AI
    try {
        const aiResponse = await c.env.AI.run('@cf/meta/llama-2-7b-chat-int8', {
            prompt: "Suggest a short summary for a premium corporate travel itinerary to Seoul."
        })
        return c.json({ result: aiResponse.response })
    } catch (err: any) {
        return c.json({ error: err.message }, 500)
    }
})

export default app
