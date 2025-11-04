;; primitives.scm
;; Foundational distinctions based on Spencer-Brown's Laws of Form
;; 
;; This module implements the primordial "Mark of Distinction" from which
;; computational structures emerge. The empty list () represents the void
;; (unmarked state), and nested structures represent marked distinctions.

(define-library (scheme-metamodel core primitives)
  (export void
          mark
          marked?
          unmarked?
          identity
          negate
          distinguish
          collapse
          cross
          call)
  
  (import (scheme base))
  
  (begin
    
    ;; ========================================================================
    ;; Primordial Distinctions
    ;; ========================================================================
    
    ;; The void - the unmarked state
    (define void '())
    
    ;; The mark - the first distinction
    (define mark '(()))
    
    ;; ========================================================================
    ;; Predicates
    ;; ========================================================================
    
    ;; Check if a form is marked (contains a distinction)
    (define (marked? form)
      (and (pair? form)
           (not (null? form))))
    
    ;; Check if a form is unmarked (void)
    (define (unmarked? form)
      (null? form))
    
    ;; ========================================================================
    ;; Basic Operations
    ;; ========================================================================
    
    ;; Identity: the form is unchanged
    ;; I(x) = x
    (define (identity x)
      x)
    
    ;; Negation: toggle between marked and unmarked
    ;; N(void) = mark
    ;; N(mark) = void
    (define (negate x)
      (if (unmarked? x)
          mark
          void))
    
    ;; Distinguish: create a boundary between two forms
    ;; Creates a new distinction containing both forms
    (define (distinguish marked unmarked)
      (cons marked unmarked))
    
    ;; Collapse: if a distinction contains itself, it collapses to void
    ;; This implements the Law of Calling: ((x)) = ()
    (define (collapse form)
      (cond
        ((unmarked? form) void)
        ((and (pair? form)
              (pair? (car form))
              (null? (cdr form))
              (equal? (car form) form))
         void)
        (else form)))
    
    ;; Cross: create a distinction (mark a space)
    ;; Equivalent to wrapping in parentheses
    (define (cross form)
      (list form))
    
    ;; Call: invoke a form (double crossing)
    ;; Implements the Law of Calling: ((x)) = ()
    (define (call form)
      (collapse (cross (cross form))))
    
    )) ;; end of library
