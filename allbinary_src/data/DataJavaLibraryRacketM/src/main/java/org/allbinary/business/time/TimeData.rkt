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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TimeData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.time.TimeData")
    (field [f_NAME JR.null])
    (field [f_START JR.null])
    (field [f_END JR.null])))
(define (TimeData.jclassValue) TimeData%)
(JR.registerType "TimeData" TimeData%)

(define TimeData.jcell_instance 'jnone)
(define (TimeData.jstatic_instance)
  (when (eq? TimeData.jcell_instance 'jnone) (set! TimeData.jcell_instance (TimeData.jnew_0)))
  TimeData.jcell_instance)
(define (TimeData.jsetstatic_instance value) (set! TimeData.jcell_instance value))

(define (TimeData.jinit_0 this)
    (set-field! f_NAME this "TIME_NAME")
    (set-field! f_START this "TIME_START")
    (set-field! f_END this "TIME_END")
    (let ()
      (let/ec jreturn (void))))
(define (TimeData.jnew_0)
  (define this (new TimeData% [jclass "TimeData"]))
  (TimeData.jinit_0 this)
  this)

(define (TimeData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TimeData.jstatic_instance)))))



