#lang racket/base
;; Generated Code Do Not Modify

(require racket/class racket/lazy-require
  "./allbinary_java.rkt")
(lazy-require ["./org/junit/jupiter/api/Assertions.rkt" (Assertions.jm_assertEquals_2 Assertions.jm_assertTrue_1 Assertions.jm_assertFalse_1)])
(provide (all-defined-out))

(define AppTest%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "AppTest")
    (define/public (jm_testAddition_0)
    (let ()
      (let/ec jreturn
        (Assertions.jm_assertEquals_2 2 (JR.i32 (+ 1 1))))))
    (define/public (jm_testStringEquality_0)
    (let ([_expected JR.null][_actual JR.null])
      (let/ec jreturn
        (set! _expected "Hello World!")
        (set! _actual "Hello World!")
        (Assertions.jm_assertEquals_2 _expected _actual))))
    (define/public (jm_testBooleanAssertions_0)
    (let ()
      (let/ec jreturn
        (Assertions.jm_assertTrue_1 #t)
        (Assertions.jm_assertFalse_1 #f))))))
(define (AppTest.jclassValue) AppTest%)
(JR.registerType "AppTest" AppTest%)

(define (AppTest.jinit_0 this)
  (void))
(define (AppTest.jnew_0)
  (define this (new AppTest% [jclass "AppTest"]))
  (AppTest.jinit_0 this)
  this)



