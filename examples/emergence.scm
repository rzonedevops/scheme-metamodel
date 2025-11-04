;; emergence.scm
;; Examples demonstrating emergent phenomena through ontological dialogue

(import (scheme base)
        (scheme write)
        (scheme-metamodel core dialogue))

;; ============================================================================
;; Example 1: Simple Physical-Relational Dialogue
;; ============================================================================

(display "Example 1: Basic Ontological Dialogue\n")
(display "======================================\n\n")

;; Create a simple physical world with objects and energy
(define physical
  (make-physical-world
    '(atom-1 atom-2 atom-3)  ; Objects
    10.0))                    ; Energy

;; Create a relational world with potential relations
(define relational
  (make-relational-world
    '((bond atom-1 atom-2))  ; Initial relations
    5.0))                     ; Information

(display "Initial physical world:\n")
(display "  Objects: ") (display (physical-objects physical)) (newline)
(display "  Energy: ") (display (physical-energy physical)) (newline)
(newline)

(display "Initial relational world:\n")
(display "  Relations: ") (display (world-relations relational)) (newline)
(display "  Information: ") (display (world-information relational)) (newline)
(newline)

;; Run the dialogue for 1 iteration
(display "Running dialogue for 1 iteration...\n\n")
(define reality-1 (ontological-dialogue physical relational 1))

(display "Emergent reality after 1 iteration:\n")
(for-each
  (lambda (pair)
    (display "  ")
    (display (car pair))
    (display ": ")
    (display (cdr pair))
    (newline))
  (reality-state reality-1))
(newline)

;; ============================================================================
;; Example 2: Extended Dialogue - Molecular Formation
;; ============================================================================

(display "\nExample 2: Molecular Formation Through Dialogue\n")
(display "================================================\n\n")

;; Create a more complex physical world
(define molecules-physical
  (make-physical-world
    '(H H O C C N)  ; Atoms
    25.0))           ; Energy

;; Create relational world with bonding potential
(define molecules-relational
  (make-relational-world
    '((valence H 1) (valence O 2) (valence C 4) (valence N 3))
    10.0))

(display "Initial state:\n")
(display "  Atoms: ") (display (physical-objects molecules-physical)) (newline)
(display "  Energy: ") (display (physical-energy molecules-physical)) (newline)
(display "  Bonding rules: ") (display (world-relations molecules-relational)) (newline)
(newline)

;; Run dialogue for 10 iterations
(display "Running dialogue for 10 iterations...\n\n")
(define molecular-reality (ontological-dialogue molecules-physical 
                                                molecules-relational 
                                                10))

(display "Emergent molecular reality:\n")
(for-each
  (lambda (pair)
    (display "  ")
    (display (car pair))
    (display ": ")
    (display (cdr pair))
    (newline))
  (reality-state molecular-reality))
(newline)

;; ============================================================================
;; Example 3: Social Network Formation
;; ============================================================================

(display "\nExample 3: Social Network Emergence\n")
(display "====================================\n\n")

;; Create a physical world of individuals
(define social-physical
  (make-physical-world
    '(person-A person-B person-C person-D person-E)
    15.0))  ; Social energy

;; Create relational world with interaction patterns
(define social-relational
  (make-relational-world
    '((proximity person-A person-B)
      (proximity person-C person-D))
    8.0))

(display "Initial social configuration:\n")
(display "  Individuals: ") (display (physical-objects social-physical)) (newline)
(display "  Initial proximities: ") (display (world-relations social-relational)) (newline)
(newline)

;; Run dialogue to see network emerge
(display "Running dialogue for 15 iterations...\n\n")
(define social-network (ontological-dialogue social-physical 
                                            social-relational 
                                            15))

(display "Emergent social network:\n")
(for-each
  (lambda (pair)
    (display "  ")
    (display (car pair))
    (display ": ")
    (display (cdr pair))
    (newline))
  (reality-state social-network))
(newline)

;; ============================================================================
;; Example 4: Tracking Coherence Over Time
;; ============================================================================

(display "\nExample 4: Coherence Evolution\n")
(display "===============================\n\n")

;; Create worlds with varying initial coherence
(define (test-coherence name objects energy relations info iterations)
  (let* ((phys (make-physical-world objects energy))
         (rel (make-relational-world relations info))
         (reality (ontological-dialogue phys rel iterations)))
    (display name) (newline)
    (display "  Final coherence: ")
    (display (cdr (assq 'coherence (reality-state reality))))
    (newline)
    (display "  Iterations: ")
    (display (cdr (assq 'iteration (reality-state reality))))
    (newline)
    (newline)))

(test-coherence "Balanced system:"
                '(a b c d)
                10.0
                '((r1 a b) (r2 c d))
                10.0
                20)

(test-coherence "Object-heavy system:"
                '(a b c d e f g h)
                20.0
                '((r1 a b))
                5.0
                20)

(test-coherence "Relation-heavy system:"
                '(a b)
                5.0
                '((r1 a b) (r2 a b) (r3 a b) (r4 a b))
                15.0
                20)

(display "Examples completed.\n")
