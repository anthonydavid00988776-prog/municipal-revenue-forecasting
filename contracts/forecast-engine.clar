(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u401))

(define-map economic-models
  { model-id: uint }
  {
    fiscal-year: uint,
    gdp-growth-rate: uint,
    unemployment-rate: uint,
    inflation-rate: uint,
    model-date: uint
  }
)

(define-map historical-analysis
  { analysis-id: uint }
  {
    revenue-type: (string-ascii 50),
    year: uint,
    actual-revenue: uint,
    growth-rate: uint,
    trend-direction: (string-ascii 20)
  }
)

(define-map scenario-planning
  { scenario-id: uint }
  {
    scenario-name: (string-ascii 100),
    description: (string-ascii 300),
    base-revenue: uint,
    optimistic-revenue: uint,
    pessimistic-revenue: uint,
    probability-percent: uint
  }
)

(define-map budget-forecasts
  { forecast-id: uint }
  {
    fiscal-year: uint,
    projected-revenue: uint,
    variance-percent: uint,
    confidence-level: (string-ascii 20),
    last-updated: uint
  }
)

(define-data-var next-model-id uint u1)
(define-data-var next-analysis-id uint u1)
(define-data-var next-scenario-id uint u1)
(define-data-var next-forecast-id uint u1)

(define-public (build-economic-model (year uint) (gdp uint) (unemployment uint) (inflation uint))
  (let ((model-id (var-get next-model-id)))
    (begin
      (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
      (map-set economic-models
        { model-id: model-id }
        {
          fiscal-year: year,
          gdp-growth-rate: gdp,
          unemployment-rate: unemployment,
          inflation-rate: inflation,
          model-date: u0
        }
      )
      (var-set next-model-id (+ model-id u1))
      (ok model-id)
    )
  )
)

(define-public (analyze-historical-data (revenue-type (string-ascii 50)) (year uint) (revenue uint) (growth uint) (trend (string-ascii 20)))
  (let ((analysis-id (var-get next-analysis-id)))
    (begin
      (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
      (map-set historical-analysis
        { analysis-id: analysis-id }
        {
          revenue-type: revenue-type,
          year: year,
          actual-revenue: revenue,
          growth-rate: growth,
          trend-direction: trend
        }
      )
      (var-set next-analysis-id (+ analysis-id u1))
      (ok analysis-id)
    )
  )
)

(define-public (develop-scenario (name (string-ascii 100)) (desc (string-ascii 300)) (base uint) (optimistic uint) (pessimistic uint) (prob uint))
  (let ((scenario-id (var-get next-scenario-id)))
    (begin
      (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
      (map-set scenario-planning
        { scenario-id: scenario-id }
        {
          scenario-name: name,
          description: desc,
          base-revenue: base,
          optimistic-revenue: optimistic,
          pessimistic-revenue: pessimistic,
          probability-percent: prob
        }
      )
      (var-set next-scenario-id (+ scenario-id u1))
      (ok scenario-id)
    )
  )
)

(define-public (generate-budget-forecast (year uint) (projected uint) (variance uint) (confidence (string-ascii 20)))
  (let ((forecast-id (var-get next-forecast-id)))
    (begin
      (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
      (map-set budget-forecasts
        { forecast-id: forecast-id }
        {
          fiscal-year: year,
          projected-revenue: projected,
          variance-percent: variance,
          confidence-level: confidence,
          last-updated: u0
        }
      )
      (var-set next-forecast-id (+ forecast-id u1))
      (ok forecast-id)
    )
  )
)

(define-read-only (get-model (model-id uint))
  (map-get? economic-models { model-id: model-id })
)

(define-read-only (get-forecast (forecast-id uint))
  (map-get? budget-forecasts { forecast-id: forecast-id })
)
