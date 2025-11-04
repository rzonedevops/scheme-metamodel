;; triad.scm
;; Triadic Minimal System Implementation
;;
;; Implements Eric Schwarz's fundamental triadic structure consisting of:
;; - Autonomy: capacity to maintain organization and identity
;; - Complexity: diversity of elements and interactions
;; - Dynamics: temporal behavior and evolution

(define-library (scheme-metamodel core triad)
  (export make-triad
          triad?
          triad-autonomy
          triad-complexity
          triad-dynamics
          set-triad-autonomy!
          set-triad-complexity!
          set-triad-dynamics!
          make-autonomy-component
          make-complexity-component
          make-dynamics-component
          evolve-triad
          triad-viability
          triad-state
          display-triad)
  
  (import (scheme base)
          (scheme write))
  
  (begin
    
    ;; ========================================================================
    ;; Triad Record Type
    ;; ========================================================================
    
    (define-record-type <triad>
      (make-triad-internal autonomy complexity dynamics time-step)
      triad?
      (autonomy triad-autonomy set-triad-autonomy!)
      (complexity triad-complexity set-triad-complexity!)
      (dynamics triad-dynamics set-triad-dynamics!)
      (time-step triad-time-step set-triad-time-step!))
    
    ;; ========================================================================
    ;; Constructor
    ;; ========================================================================
    
    ;; Create a new triad with initial components
    (define (make-triad autonomy complexity dynamics)
      (make-triad-internal autonomy complexity dynamics 0))
    
    ;; ========================================================================
    ;; Component Constructors
    ;; ========================================================================
    
    ;; Autonomy component: represents self-maintenance capacity
    ;; Can be a symbol, number, or complex structure
    (define (make-autonomy-component descriptor)
      (cond
        ((symbol? descriptor) (list 'autonomy descriptor 1.0))
        ((number? descriptor) (list 'autonomy 'generic descriptor))
        (else (list 'autonomy descriptor 1.0))))
    
    ;; Complexity component: represents diversity and interconnection
    ;; Can be a count, structure, or measure
    (define (make-complexity-component descriptor)
      (cond
        ((number? descriptor) (list 'complexity 'elements descriptor))
        ((pair? descriptor) (list 'complexity (car descriptor) (cadr descriptor)))
        (else (list 'complexity descriptor 1))))
    
    ;; Dynamics component: represents temporal evolution
    ;; Can be a rate, process, or state descriptor
    (define (make-dynamics-component descriptor)
      (cond
        ((symbol? descriptor) (list 'dynamics descriptor 1.0))
        ((number? descriptor) (list 'dynamics 'rate descriptor))
        (else (list 'dynamics descriptor 1.0))))
    
    ;; ========================================================================
    ;; Evolution Functions
    ;; ========================================================================
    
    ;; Evolve a triad through one time step
    ;; The evolution depends on the interaction of all three components
    (define (evolve-triad triad)
      (let* ((autonomy (triad-autonomy triad))
             (complexity (triad-complexity triad))
             (dynamics (triad-dynamics triad))
             (time (triad-time-step triad))
             ;; Extract numeric values for computation
             (autonomy-value (if (pair? autonomy) (caddr autonomy) 1.0))
             (complexity-value (if (pair? complexity) (caddr complexity) 1))
             (dynamics-value (if (pair? dynamics) (caddr dynamics) 1.0))
             ;; Compute new values based on interactions
             ;; Autonomy is reinforced by complexity but modulated by dynamics
             (new-autonomy-value (* autonomy-value 
                                   (+ 1.0 (* 0.01 complexity-value))
                                   (+ 0.95 (* 0.05 dynamics-value))))
             ;; Complexity grows with autonomy and dynamics
             (new-complexity-value (+ complexity-value
                                     (* 0.1 autonomy-value dynamics-value)))
             ;; Dynamics oscillates based on autonomy and complexity
             (new-dynamics-value (* dynamics-value
                                   (+ 0.98 (* 0.02 (sin (* 0.1 time))))))
             ;; Create new components
             (new-autonomy (list 'autonomy 
                                (if (pair? autonomy) (cadr autonomy) 'generic)
                                new-autonomy-value))
             (new-complexity (list 'complexity
                                  (if (pair? complexity) (cadr complexity) 'elements)
                                  new-complexity-value))
             (new-dynamics (list 'dynamics
                                (if (pair? dynamics) (cadr dynamics) 'rate)
                                new-dynamics-value)))
        ;; Create evolved triad
        (make-triad-internal new-autonomy 
                            new-complexity 
                            new-dynamics 
                            (+ time 1))))
    
    ;; ========================================================================
    ;; Viability Assessment
    ;; ========================================================================
    
    ;; Assess the viability of a triad
    ;; A system is viable if it maintains sufficient autonomy,
    ;; appropriate complexity, and stable dynamics
    (define (triad-viability triad)
      (let* ((autonomy (triad-autonomy triad))
             (complexity (triad-complexity triad))
             (dynamics (triad-dynamics triad))
             (autonomy-value (if (pair? autonomy) (caddr autonomy) 1.0))
             (complexity-value (if (pair? complexity) (caddr complexity) 1))
             (dynamics-value (if (pair? dynamics) (caddr dynamics) 1.0))
             ;; Viability criteria
             (autonomy-viable? (> autonomy-value 0.1))
             (complexity-viable? (> complexity-value 0))
             (dynamics-viable? (and (> dynamics-value 0.1) 
                                   (< dynamics-value 10.0))))
        (and autonomy-viable? 
             complexity-viable? 
             dynamics-viable?)))
    
    ;; ========================================================================
    ;; State Inspection
    ;; ========================================================================
    
    ;; Get the current state of the triad as an association list
    (define (triad-state triad)
      (list (cons 'autonomy (triad-autonomy triad))
            (cons 'complexity (triad-complexity triad))
            (cons 'dynamics (triad-dynamics triad))
            (cons 'time-step (triad-time-step triad))
            (cons 'viable? (triad-viability triad))))
    
    ;; Display a triad in human-readable format
    (define (display-triad triad)
      (display "Triad State:\n")
      (display "  Autonomy:   ") (display (triad-autonomy triad)) (newline)
      (display "  Complexity: ") (display (triad-complexity triad)) (newline)
      (display "  Dynamics:   ") (display (triad-dynamics triad)) (newline)
      (display "  Time Step:  ") (display (triad-time-step triad)) (newline)
      (display "  Viable:     ") (display (triad-viability triad)) (newline))
    
    )) ;; end of library
