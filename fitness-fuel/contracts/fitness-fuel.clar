;; Fitness Fuel - Tip Jar for Fitness Coaches
;; A simple contract to support fitness coaches and workout content creators

;; Error codes
(define-constant ERR-INVALID-AMOUNT (err u100))
(define-constant ERR-INVALID-COACH (err u101))
(define-constant ERR-TRANSFER-FAILED (err u102))

;; Data variables
(define-data-var contract-owner principal tx-sender)

;; Data maps
(define-map coaches 
  principal 
  {
    total-tips: uint,
    tip-count: uint,
    active: bool
  }
)

(define-map supporters
  {supporter: principal, coach: principal}
  {
    total-tipped: uint,
    tip-count: uint
  }
)

;; Read-only functions
(define-read-only (get-coach-info (coach principal))
  (default-to 
    {total-tips: u0, tip-count: u0, active: false}
    (map-get? coaches coach)
  )
)

(define-read-only (get-supporter-info (supporter principal) (coach principal))
  (default-to
    {total-tipped: u0, tip-count: u0}
    (map-get? supporters {supporter: supporter, coach: coach})
  )
)

(define-read-only (get-contract-owner)
  (var-get contract-owner)
)

;; Public functions
(define-public (register-as-coach)
  (let ((existing-coach (map-get? coaches tx-sender)))
    (if (is-none existing-coach)
      (ok (map-set coaches tx-sender {total-tips: u0, tip-count: u0, active: true}))
      (ok true)
    )
  )
)

(define-public (tip-coach (coach principal) (amount uint))
  (let (
    (coach-data (get-coach-info coach))
    (supporter-data (get-supporter-info tx-sender coach))
  )
    ;; Validate amount
    (asserts! (> amount u0) ERR-INVALID-AMOUNT)
    
    ;; Validate coach is registered and active
    (asserts! (get active coach-data) ERR-INVALID-COACH)
    
    ;; Transfer STX from tipper to coach
    (match (stx-transfer? amount tx-sender coach)
      success (begin
        ;; Update coach stats
        (map-set coaches coach {
          total-tips: (+ (get total-tips coach-data) amount),
          tip-count: (+ (get tip-count coach-data) u1),
          active: true
        })
        
        ;; Update supporter stats
        (map-set supporters 
          {supporter: tx-sender, coach: coach}
          {
            total-tipped: (+ (get total-tipped supporter-data) amount),
            tip-count: (+ (get tip-count supporter-data) u1)
          }
        )
        
        (ok amount)
      )
      error ERR-TRANSFER-FAILED
    )
  )
)

(define-public (deactivate-coach)
  (let ((coach-data (get-coach-info tx-sender)))
    (asserts! (get active coach-data) ERR-INVALID-COACH)
    (ok (map-set coaches tx-sender 
      (merge coach-data {active: false})
    ))
  )
)

(define-public (reactivate-coach)
  (let ((coach-data (get-coach-info tx-sender)))
    (ok (map-set coaches tx-sender 
      (merge coach-data {active: true})
    ))
  )
)