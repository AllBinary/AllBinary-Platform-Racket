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
;; package org.allbinary.logic.communication.log

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define LogBuffer%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.LogBuffer")
    (field [f_logUtil JR.null])
    (field [f_logEntryVector JR.null])
    (define/public (jm_add_1 _log)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logEntryVector this) jm_add_1 _log))))
    (define/public (jm_logAll_0)
    (let ([_size JR.null][_log JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.send (JR.get-field f_logEntryVector this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _log (JR.send (JR.get-field f_logEntryVector this) jm_get_1 _index))
            (JR.send (JR.get-field f_logUtil this) jm_putL_1 _log))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (LogBuffer.jclassValue) LogBuffer%)
(JR.registerType "LogBuffer" LogBuffer%)

(define (LogBuffer.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_logEntryVector this (BasicArrayListD.jnew_0)))))
(define (LogBuffer.jnew_0)
  (define this (new LogBuffer% [jclass "LogBuffer"]))
  (LogBuffer.jinit_0 this)
  this)



