;; simple-triad.scm
;; Basic examples demonstrating triadic systems

(import (scheme base)
        (scheme write)
        (scheme-metamodel core triad))

;; ============================================================================
;; Example 1: Simple Biological Cell
;; ============================================================================

(display "Example 1: Biological Cell as a Triadic System\n")
(display "================================================\n\n")

;; Create a cell with autonomy, complexity, and dynamics
(define cell
  (make-triad
    (make-autonomy-component 'membrane-integrity)
    (make-complexity-component 15)  ; 15 organelles
    (make-dynamics-component 'metabolic-active)))

(display "Initial state:\n")
(display-triad cell)
(newline)

;; Evolve the cell for 10 time steps
(display "Evolving for 10 time steps...\n\n")
(define evolved-cell
  (let evolve ((current-cell cell)
               (steps 0))
    (if (>= steps 10)
        current-cell
        (evolve (evolve-triad current-cell) (+ steps 1)))))

(display "After 10 time steps:\n")
(display-triad evolved-cell)
(newline)

;; ============================================================================
;; Example 2: Social Organization
;; ============================================================================

(display "\nExample 2: Social Organization as a Triadic System\n")
(display "===================================================\n\n")

;; Create a social organization
(define organization
  (make-triad
    (make-autonomy-component 'self-governance)
    (make-complexity-component 50)  ; 50 members
    (make-dynamics-component 2.5)))  ; growth rate

(display "Initial organization:\n")
(display-triad organization)
(newline)

;; Evolve the organization
(display "Evolving for 20 time steps...\n\n")
(define evolved-org
  (let evolve ((current-org organization)
               (steps 0))
    (if (>= steps 20)
        current-org
        (evolve (evolve-triad current-org) (+ steps 1)))))

(display "After 20 time steps:\n")
(display-triad evolved-org)
(newline)

;; ============================================================================
;; Example 3: Ecosystem
;; ============================================================================

(display "\nExample 3: Ecosystem as a Triadic System\n")
(display "=========================================\n\n")

;; Create an ecosystem
(define ecosystem
  (make-triad
    (make-autonomy-component 'self-regulation)
    (make-complexity-component 100)  ; species diversity
    (make-dynamics-component 'seasonal-cycles)))

(display "Initial ecosystem:\n")
(display-triad ecosystem)
(newline)

;; Evolve and track viability
(display "Evolving for 50 time steps and tracking viability...\n\n")
(define (evolve-and-track system steps)
  (let track ((current-system system)
              (step 0)
              (viable-count 0))
    (if (>= step steps)
        (begin
          (display "Final ecosystem:\n")
          (display-triad current-system)
          (display "\nViability ratio: ")
          (display (/ viable-count steps))
          (newline))
        (let ((evolved (evolve-triad current-system)))
          (track evolved 
                 (+ step 1)
                 (if (triad-viability evolved)
                     (+ viable-count 1)
                     viable-count))))))

(evolve-and-track ecosystem 50)

;; ============================================================================
;; Example 4: Comparing Multiple Systems
;; ============================================================================

(display "\n\nExample 4: Comparing Different Triadic Systems\n")
(display "===============================================\n\n")

(define systems
  (list
    (cons 'simple-cell
          (make-triad
            (make-autonomy-component 0.5)
            (make-complexity-component 5)
            (make-dynamics-component 1.0)))
    (cons 'complex-organism
          (make-triad
            (make-autonomy-component 2.0)
            (make-complexity-component 100)
            (make-dynamics-component 1.5)))
    (cons 'minimal-system
          (make-triad
            (make-autonomy-component 0.1)
            (make-complexity-component 2)
            (make-dynamics-component 0.5)))))

(define (evolve-system-n-times system n)
  (let loop ((s system) (i 0))
    (if (>= i n)
        s
        (loop (evolve-triad s) (+ i 1)))))

(display "Evolving all systems for 30 time steps...\n\n")

(for-each
  (lambda (system-pair)
    (let* ((name (car system-pair))
           (system (cdr system-pair))
           (evolved (evolve-system-n-times system 30)))
      (display "System: ") (display name) (newline)
      (display-triad evolved)
      (newline)))
  systems)

(display "\nExamples completed.\n")
