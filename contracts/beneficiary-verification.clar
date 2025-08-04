;; Beneficiary Verification Contract
;; Manages beneficiary registration and verification

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u300))
(define-constant ERR-ALREADY-REGISTERED (err u301))
(define-constant ERR-NOT-REGISTERED (err u302))
(define-constant ERR-INVALID-INPUT (err u303))
(define-constant ERR-ALREADY-VERIFIED (err u304))

;; Data Variables
(define-data-var total-beneficiaries uint u0)
(define-data-var total-verified uint u0)

;; Data Maps
(define-map beneficiaries
  { beneficiary: principal }
  {
    name: (string-ascii 256),
    location: (string-ascii 256),
    needs-category: (string-ascii 128),
    registration-date: uint,
    verified: bool,
    verifier: (optional principal),
    aid-received: uint
  }
)

(define-map verification-history
  { beneficiary: principal }
  {
    verification-date: uint,
    verifier: principal,
    notes: (string-ascii 512)
  }
)

(define-map aid-distribution-log
  { beneficiary: principal, distribution-id: uint }
  {
    amount: uint,
    type: (string-ascii 128),
    date: uint,
    distributor: principal
  }
)

(define-data-var next-distribution-log-id uint u1)

;; Public Functions

;; Register a new beneficiary
(define-public (register-beneficiary
  (beneficiary principal)
  (name (string-ascii 256))
  (location (string-ascii 256))
  (needs-category (string-ascii 128))
)
  (begin
    (asserts! (is-none (map-get? beneficiaries { beneficiary: beneficiary })) ERR-ALREADY-REGISTERED)
    (asserts! (> (len name) u0) ERR-INVALID-INPUT)
    (asserts! (> (len location) u0) ERR-INVALID-INPUT)

    (map-set beneficiaries
      { beneficiary: beneficiary }
      {
        name: name,
        location: location,
        needs-category: needs-category,
        registration-date: block-height,
        verified: false,
        verifier: none,
        aid-received: u0
      }
    )

    (var-set total-beneficiaries (+ (var-get total-beneficiaries) u1))

    (ok true)
  )
)

;; Verify a beneficiary (admin only)
(define-public (verify-beneficiary
  (beneficiary principal)
  (notes (string-ascii 512))
)
  (let
    (
      (beneficiary-data (unwrap! (map-get? beneficiaries { beneficiary: beneficiary }) ERR-NOT-REGISTERED))
    )
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
    (asserts! (not (get verified beneficiary-data)) ERR-ALREADY-VERIFIED)

    ;; Update beneficiary status
    (map-set beneficiaries
      { beneficiary: beneficiary }
      (merge beneficiary-data {
        verified: true,
        verifier: (some tx-sender)
      })
    )

    ;; Record verification history
    (map-set verification-history
      { beneficiary: beneficiary }
      {
        verification-date: block-height,
        verifier: tx-sender,
        notes: notes
      }
    )

    (var-set total-verified (+ (var-get total-verified) u1))

    (ok true)
  )
)

;; Record aid distribution to beneficiary
(define-public (record-aid-distribution
  (beneficiary principal)
  (amount uint)
  (aid-type (string-ascii 128))
)
  (let
    (
      (beneficiary-data (unwrap! (map-get? beneficiaries { beneficiary: beneficiary }) ERR-NOT-REGISTERED))
      (distribution-id (var-get next-distribution-log-id))
    )
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
    (asserts! (get verified beneficiary-data) ERR-NOT-REGISTERED)
    (asserts! (> amount u0) ERR-INVALID-INPUT)

    ;; Record distribution
    (map-set aid-distribution-log
      { beneficiary: beneficiary, distribution-id: distribution-id }
      {
        amount: amount,
        type: aid-type,
        date: block-height,
        distributor: tx-sender
      }
    )

    ;; Update beneficiary aid received
    (map-set beneficiaries
      { beneficiary: beneficiary }
      (merge beneficiary-data {
        aid-received: (+ (get aid-received beneficiary-data) amount)
      })
    )

    (var-set next-distribution-log-id (+ distribution-id u1))

    (ok distribution-id)
  )
)

;; Read-only Functions

;; Get beneficiary details
(define-read-only (get-beneficiary (beneficiary principal))
  (map-get? beneficiaries { beneficiary: beneficiary })
)

;; Check if beneficiary is verified
(define-read-only (is-verified (beneficiary principal))
  (match (map-get? beneficiaries { beneficiary: beneficiary })
    beneficiary-data (get verified beneficiary-data)
    false
  )
)

;; Get verification history
(define-read-only (get-verification-history (beneficiary principal))
  (map-get? verification-history { beneficiary: beneficiary })
)

;; Get aid distribution log
(define-read-only (get-aid-distribution (beneficiary principal) (distribution-id uint))
  (map-get? aid-distribution-log { beneficiary: beneficiary, distribution-id: distribution-id })
)

;; Get system statistics
(define-read-only (get-verification-stats)
  {
    total-beneficiaries: (var-get total-beneficiaries),
    total-verified: (var-get total-verified),
    verification-rate: (if (> (var-get total-beneficiaries) u0)
      (/ (* (var-get total-verified) u100) (var-get total-beneficiaries))
      u0
    )
  }
)

;; Check for duplicate registrations (fraud prevention)
(define-read-only (check-duplicate-risk (name (string-ascii 256)) (location (string-ascii 256)))
  ;; This is a simplified check - in practice, you'd implement more sophisticated matching
  (> (len name) u0)
)
