;; feedback-loop.scm
;; Examples demonstrating homeostatic feedback loops

(import (scheme base)
        (scheme write)
        (scheme-metamodel core feedback))

;; ============================================================================
;; Example 1: Temperature Regulation (Thermostat)
;; ============================================================================

(display "Example 1: Temperature Regulation System\n")
(display "==========================================\n\n")

;; Create a thermostat system
;; Current temperature: 18°C, Target: 22°C
(define thermostat
  (make-feedback-loop
    (make-sensor 'temperature 18.0)
    (make-actuator 'heater 2.0)  ; Can add/remove up to 2°C per step
    (make-controller 'proportional 0.5)  ; Proportional gain
    22.0))  ; Setpoint

(display "Initial state:\n")
(for-each
  (lambda (pair)
    (display "  ")
    (display (car pair))
    (display ": ")
    (display (cdr pair))
    (newline))
  (feedback-state thermostat))
(newline)

;; Run the feedback loop
(display "Running for 20 iterations...\n\n")
(define regulated-temp (run-feedback thermostat 20))

(display "Final state:\n")
(for-each
  (lambda (pair)
    (display "  ")
    (display (car pair))
    (display ": ")
    (display (cdr pair))
    (newline))
  (feedback-state regulated-temp))
(newline)

;; ============================================================================
;; Example 2: Population Control
;; ============================================================================

(display "\nExample 2: Population Regulation System\n")
(display "========================================\n\n")

;; Create a population control system
;; Current population: 150, Target: 100 (carrying capacity)
(define population-control
  (make-feedback-loop
    (make-sensor 'population 150.0)
    (make-actuator 'resource-limitation 10.0)
    (make-controller 'pid 0.3)  ; PID controller
    100.0))  ; Carrying capacity

(display "Initial population state:\n")
(for-each
  (lambda (pair)
    (display "  ")
    (display (car pair))
    (display ": ")
    (display (cdr pair))
    (newline))
  (feedback-state population-control))
(newline)

(display "Running for 30 iterations...\n\n")
(define regulated-population (run-feedback population-control 30))

(display "Final population state:\n")
(for-each
  (lambda (pair)
    (display "  ")
    (display (car pair))
    (display ": ")
    (display (cdr pair))
    (newline))
  (feedback-state regulated-population))
(newline)

;; ============================================================================
;; Example 3: Chemical Concentration
;; ============================================================================

(display "\nExample 3: Chemical Concentration Homeostasis\n")
(display "==============================================\n\n")

;; Create a chemical concentration control system
;; Current concentration: 0.5 M, Target: 1.0 M
(define chemical-control
  (make-feedback-loop
    (make-sensor 'concentration 0.5)
    (make-actuator 'pump 0.15)
    (make-controller 'integral 0.1)  ; Integral controller
    1.0))  ; Target concentration

(display "Initial concentration:\n")
(for-each
  (lambda (pair)
    (display "  ")
    (display (car pair))
    (display ": ")
    (display (cdr pair))
    (newline))
  (feedback-state chemical-control))
(newline)

(display "Running for 25 iterations...\n\n")
(define regulated-concentration (run-feedback chemical-control 25))

(display "Final concentration:\n")
(for-each
  (lambda (pair)
    (display "  ")
    (display (car pair))
    (display ": ")
    (display (cdr pair))
    (newline))
  (feedback-state regulated-concentration))
(newline)

;; ============================================================================
;; Example 4: Comparing Controller Types
;; ============================================================================

(display "\nExample 4: Comparing Different Controller Types\n")
(display "================================================\n\n")

(define (test-controller controller-type)
  (let* ((loop (make-feedback-loop
                 (make-sensor 'generic 10.0)
                 (make-actuator 'generic 5.0)
                 (make-controller controller-type 0.4)
                 20.0))
         (result (run-feedback loop 15)))
    (display "Controller type: ") (display controller-type) (newline)
    (display "  Final value: ") 
    (display (cdr (assq 'current-value (feedback-state result))))
    (newline)
    (display "  Final error: ")
    (display (cdr (assq 'error (feedback-state result))))
    (newline)
    (newline)))

(test-controller 'proportional)
(test-controller 'integral)
(test-controller 'derivative)
(test-controller 'pid)

(display "Examples completed.\n")
