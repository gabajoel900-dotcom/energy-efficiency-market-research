(define-data-var research-curator principal tx-sender)
(define-data-var research-counter uint u0)

(define-map technology-trends
  { trend-id: uint }
  {
    technology-name: (string-ascii 100),
    adoption-rate-pct: uint,
    market-maturity: (string-ascii 30),
    research-year: uint,
    cost-per-unit: uint
  }
)

(define-map adoption-barriers
  { barrier-id: uint }
  {
    technology-id: uint,
    barrier-type: (string-ascii 50),
    prevalence-score: uint,
    impact-severity: uint,
    affected-segments: uint
  }
)

(define-map consumer-behavior
  { behavior-id: uint }
  {
    segment: (string-ascii 50),
    purchase-likelihood: uint,
    price-sensitivity: uint,
    preference-score: uint,
    sample-size: uint
  }
)

(define-map market-opportunities
  { opportunity-id: uint }
  {
    market-segment: (string-ascii 100),
    growth-potential-pct: uint,
    target-addressable-market: uint,
    entry-barriers: uint,
    timeline-years: uint
  }
)

(define-public (record-technology-trend (tech-name (string-ascii 100)) (adoption-pct uint) (maturity (string-ascii 30)) (year uint) (cost uint))
  (let
    ((trend-id (var-get research-counter)))
    (map-set technology-trends
      { trend-id: trend-id }
      {
        technology-name: tech-name,
        adoption-rate-pct: adoption-pct,
        market-maturity: maturity,
        research-year: year,
        cost-per-unit: cost
      }
    )
    (var-set research-counter (+ trend-id u1))
    (ok trend-id)
  )
)

(define-public (document-barrier (tech-id uint) (barrier-type (string-ascii 50)) (prevalence uint) (severity uint) (segments uint))
  (let
    ((barrier-id (var-get research-counter)))
    (map-set adoption-barriers
      { barrier-id: barrier-id }
      {
        technology-id: tech-id,
        barrier-type: barrier-type,
        prevalence-score: prevalence,
        impact-severity: severity,
        affected-segments: segments
      }
    )
    (var-set research-counter (+ barrier-id u1))
    (ok barrier-id)
  )
)

(define-public (analyze-consumer-behavior (seg (string-ascii 50)) (purchase-likelihood uint) (price-sens uint) (pref-score uint) (sample uint))
  (let
    ((behavior-id (var-get research-counter)))
    (map-set consumer-behavior
      { behavior-id: behavior-id }
      {
        segment: seg,
        purchase-likelihood: purchase-likelihood,
        price-sensitivity: price-sens,
        preference-score: pref-score,
        sample-size: sample
      }
    )
    (var-set research-counter (+ behavior-id u1))
    (ok behavior-id)
  )
)

(define-public (identify-market-opportunity (market-seg (string-ascii 100)) (growth-pct uint) (tam uint) (barriers uint) (timeline uint))
  (let
    ((opportunity-id (var-get research-counter)))
    (map-set market-opportunities
      { opportunity-id: opportunity-id }
      {
        market-segment: market-seg,
        growth-potential-pct: growth-pct,
        target-addressable-market: tam,
        entry-barriers: barriers,
        timeline-years: timeline
      }
    )
    (var-set research-counter (+ opportunity-id u1))
    (ok opportunity-id)
  )
)

(define-read-only (get-technology-trend (trend-id uint))
  (map-get? technology-trends { trend-id: trend-id })
)

(define-read-only (get-adoption-barrier (barrier-id uint))
  (map-get? adoption-barriers { barrier-id: barrier-id })
)

(define-read-only (get-consumer-behavior (behavior-id uint))
  (map-get? consumer-behavior { behavior-id: behavior-id })
)

(define-read-only (get-market-opportunity (opportunity-id uint))
  (map-get? market-opportunities { opportunity-id: opportunity-id })
)

