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
;; package org.allbinary.business.time.modified

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/business/time/Time.rkt"
  "../../../../../java/lang/Long.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/business/time/Time.rkt"))

(define TimeLastModified%
  (class Time%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.time.modified.TimeLastModified")))
(define (TimeLastModified.jclassValue) TimeLastModified%)
(JR.registerType "TimeLastModified" TimeLastModified%)

(JR.registerClass! TimeLastModified% Time% #f)

(define (TimeLastModified.jinit_1 this jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_time)
  (Time.jinit_1 this (Long.jm_parseLong_1 _time))
    (let ()
      (let/ec jreturn
        (void)))) jp1)]
        [else
         ((lambda (_time)
  (Time.jinit_1 this _time)
    (let ()
      (let/ec jreturn
        (void)))) jp1)]))

(define (TimeLastModified.jnew_1 jp1)
  (JR.clinitChain Time%)
  (define this (new TimeLastModified% [jclass "TimeLastModified"]))
  (TimeLastModified.jinit_1 this jp1)
  this)



