;; Reputation Oracle Contract
;; A decentralized reputation scoring system that tracks user trustworthiness
;; across multiple interactions

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-invalid-rating (err u101))
(define-constant err-self-rating (err u102))
(define-constant err-user-not-found (err u103))

;; Data structures
;; Store user reputation scores
(define-map user-reputation
  principal
  {
    total-score: uint,
    interaction-count: uint,
    average-rating: uint,
    last-updated: uint
  }
)

;; Store individual ratings given by users
(define-map user-ratings
  {rater: principal, rated: principal}
  {rating: uint, timestamp: uint}
)

;; Track total users in the system
(define-data-var total-users uint u0)

;; Function 1: Submit rating for another user
;; Allows users to rate others on a scale of 1-10
(define-public (submit-rating (rated-user principal) (rating uint))
  (begin
    ;; Validation checks
    (asserts! (and (>= rating u1) (<= rating u10)) err-invalid-rating)
    (asserts! (not (is-eq tx-sender rated-user)) err-self-rating)
    
    ;; Get current reputation data for the rated user
    (let (
      (current-rep (default-to 
        {total-score: u0, interaction-count: u0, average-rating: u0, last-updated: u0}
        (map-get? user-reputation rated-user)
      ))
      (new-total-score (+ (get total-score current-rep) rating))
      (new-interaction-count (+ (get interaction-count current-rep) u1))
      (new-average-rating (/ new-total-score new-interaction-count))
    )
      
      ;; Update the rated user's reputation
      (map-set user-reputation rated-user
        {
          total-score: new-total-score,
          interaction-count: new-interaction-count,
          average-rating: new-average-rating,
          last-updated: stacks-block-height
        }
      )
      
      ;; Store the individual rating
      (map-set user-ratings {rater: tx-sender, rated: rated-user}
        {rating: rating, timestamp: stacks-block-height}
      )
      
      ;; Increment total users if this is the rated user's first interaction
      (if (is-eq (get interaction-count current-rep) u0)
        (var-set total-users (+ (var-get total-users) u1))
        true
      )
      
      (ok {
        new-average: new-average-rating,
        total-interactions: new-interaction-count
      })
    )
  )
)

;; Function 2: Get user reputation score
;; Returns comprehensive reputation data for a given user
(define-read-only (get-user-reputation (user principal))
  (let (
    (reputation-data (map-get? user-reputation user))
  )
    (match reputation-data
      rep-data (ok {
        user: user,
        total-score: (get total-score rep-data),
        interaction-count: (get interaction-count rep-data),
        average-rating: (get average-rating rep-data),
        last-updated: (get last-updated rep-data),
        reputation-level: (get-reputation-level (get average-rating rep-data))
      })
      (ok {
        user: user,
        total-score: u0,
        interaction-count: u0,
        average-rating: u0,
        last-updated: u0,
        reputation-level: "New User"
      })
    )
  )
)

;; Helper function to determine reputation level based on average rating
(define-read-only (get-reputation-level (average-rating uint))
  (if (>= average-rating u9)
    "Excellent"
    (if (>= average-rating u7)
      "Good"
      (if (>= average-rating u5)
        "Average"
        (if (>= average-rating u3)
          "Poor"
          "Very Poor"
        )
      )
    )
  )
)

;; Additional read-only functions for system stats
(define-read-only (get-total-users)
  (ok (var-get total-users))
)

;; Get specific rating between two users
(define-read-only (get-rating-between-users (rater principal) (rated principal))
  (ok (map-get? user-ratings {rater: rater, rated: rated}))
)