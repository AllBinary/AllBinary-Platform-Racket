#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.hud

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define LapInfo%
  (class JObject%
    (super-new)
    (field [f_numberOfLaps 0])
    (field [f_totalLaps 0])
    (define/public (jm_add_0)
    (let ()
      (let/ec jreturn
        (set-field! f_numberOfLaps this (JR.i32 (+ (get-field f_numberOfLaps this) 1))))))
    (define/public (jm_getCurrentLap_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_numberOfLaps this)))))
    (define/public (jm_getTotalLaps_0)
    (let ()
      (let/ec jreturn
        (jreturn (get-field f_totalLaps this)))))
    (define/public (jm_isDone_0)
    (let ()
      (let/ec jreturn
        (when (>= (get-field f_numberOfLaps this) (get-field f_totalLaps this))
            (begin
            (jreturn #t)))
        (jreturn #f))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (send _stringBuffer jm_append_1 "isDone: ")
        (send _stringBuffer jm_appendboolean_1 (send this jm_isDone_0))
        (send _stringBuffer jm_append_1 " CurrentLap: ")
        (send _stringBuffer jm_appendint_1 (send this jm_getCurrentLap_0))
        (send _stringBuffer jm_append_1 " Total Laps: ")
        (send _stringBuffer jm_appendint_1 (send this jm_getTotalLaps_0))
        (jreturn (send _stringBuffer jm_toString_0)))))))
(define (LapInfo.jclassValue) LapInfo%)

(define LapInfo.jcell_NULL_LAP_INFO 'jnone)
(define (LapInfo.jstatic_NULL_LAP_INFO)
  (when (eq? LapInfo.jcell_NULL_LAP_INFO 'jnone) (set! LapInfo.jcell_NULL_LAP_INFO (LapInfo.jnew_1 (JR.i32 (- 1)))))
  LapInfo.jcell_NULL_LAP_INFO)
(define (LapInfo.jsetstatic_NULL_LAP_INFO value) (set! LapInfo.jcell_NULL_LAP_INFO value))

(define (LapInfo.jinit_1 this _totalLaps)
    
    
    (let ()
      (let/ec jreturn
        (set-field! f_totalLaps this _totalLaps)
        (set-field! f_numberOfLaps this 1))))
(define (LapInfo.jnew_1 _totalLaps)
  (define this (new LapInfo% [jclass "LapInfo"]))
  (LapInfo.jinit_1 this _totalLaps)
  this)



