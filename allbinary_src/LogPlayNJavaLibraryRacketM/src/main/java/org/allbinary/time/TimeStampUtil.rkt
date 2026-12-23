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
;; package org.allbinary.time

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/util/Date.rkt")
(lazy-require ["../../../com/google/gwt/i18n/client/DateTimeFormat.rkt" (DateTimeFormat.jm_getFormat_1)])
(provide (all-defined-out))

;ActualPlatform
(define TimeStampUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.time.TimeStampUtil")
    (define/public (jm_getAsString_0)
    (let ([_simpleDataFormat JR.null][_date JR.null])
      (let/ec jreturn
        (set! _simpleDataFormat (DateTimeFormat.jm_getFormat_1 "yyyy-MM-dd HH:mm:ss.SSS"))
        (set! _date (Date.jnew_0))
        (jreturn (JR.send _simpleDataFormat jm_format_1 _date)))))))
(define (TimeStampUtil.jclassValue) TimeStampUtil%)
(JR.registerType "TimeStampUtil" TimeStampUtil%)

(define TimeStampUtil.jcell_instance 'jnone)
(define (TimeStampUtil.jstatic_instance)
  (when (eq? TimeStampUtil.jcell_instance 'jnone) (set! TimeStampUtil.jcell_instance (TimeStampUtil.jnew_0)))
  TimeStampUtil.jcell_instance)
(define (TimeStampUtil.jsetstatic_instance value) (set! TimeStampUtil.jcell_instance value))

(define (TimeStampUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TimeStampUtil.jnew_0)
  (define this (new TimeStampUtil% [jclass "TimeStampUtil"]))
  (TimeStampUtil.jinit_0 this)
  this)

(define (TimeStampUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TimeStampUtil.jstatic_instance)))))



