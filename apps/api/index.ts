import * as trpcExpress from "@trpc/server/adapters/express"
import express from "express"
import cors from "cors"
import { appRouter } from "@dynamic-train-seats/api-logic"

const app = express()
const PORT = 3000

app.use(cors({ origin: ["http://localhost:8080", "http://localhost:9090"] }))

app.get("/", (req, res) => {
  res.send("tRPC API is running")
})

app.use(
  "/trpc",
  trpcExpress.createExpressMiddleware({
    router: appRouter
  })
)

app.listen(PORT, () => {
  console.log(`tRPC server listening on http://localhost:${PORT}`)
})
