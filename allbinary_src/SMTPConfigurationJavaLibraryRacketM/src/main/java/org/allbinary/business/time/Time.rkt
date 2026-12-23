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
;; package org.allbinary.business.time

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/Long.rkt")
(provide (all-defined-out))

(define Time%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.time.Time")
    (field [f_timeLong JR.null])
    (define/public (jm_getLong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeLong this)))))
    (define/public (jm_getlong_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i64 (JR.toIntegral (JR.get-field f_timeLong this)))))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.str (JR.send this jm_getLong_0))))))))
(define (Time.jclassValue) Time%)
(JR.registerType "Time" Time%)

(define (Time.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_time)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeLong this _time)))) jp1)]
        [else
         ((lambda (_time)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeLong this _time)))) jp1)]))

(define (Time.jnew_1 jp1)
  (define this (new Time% [jclass "Time"]))
  (Time.jinit_1 this jp1)
  this)



