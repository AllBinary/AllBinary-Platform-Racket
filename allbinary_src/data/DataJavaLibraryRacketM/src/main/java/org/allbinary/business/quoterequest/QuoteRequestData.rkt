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
;; package org.allbinary.business.quoterequest

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define QuoteRequestData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.quoterequest.QuoteRequestData")
    (field [f_ID JR.null])
    (field [f_PROJECT_INFO JR.null])
    (field [f_CUSTOMER_COMMENTS JR.null])
    (field [f_BUDGET JR.null])
    (field [f_TIMEFRAME JR.null])
    (field [f_COMMENTS JR.null])))
(define (QuoteRequestData.jclassValue) QuoteRequestData%)
(JR.registerType "QuoteRequestData" QuoteRequestData%)

(define QuoteRequestData.jcell_instance 'jnone)
(define (QuoteRequestData.jstatic_instance)
  (when (eq? QuoteRequestData.jcell_instance 'jnone) (set! QuoteRequestData.jcell_instance (QuoteRequestData.jnew_0)))
  QuoteRequestData.jcell_instance)
(define (QuoteRequestData.jsetstatic_instance value) (set! QuoteRequestData.jcell_instance value))

(define (QuoteRequestData.jinit_0 this)
    (set-field! f_ID this "QUOTEREQUEST_ID")
    (set-field! f_PROJECT_INFO this "QUOTEREQUEST_PROJECT_INFO")
    (set-field! f_CUSTOMER_COMMENTS this "QUOTEREQUEST_CUSTOMER_COMMENTS")
    (set-field! f_BUDGET this "QUOTEREQUEST_BUDGET")
    (set-field! f_TIMEFRAME this "QUOTEREQUEST_TIMEFRAME")
    (set-field! f_COMMENTS this "QUOTEREQUEST_COMMENTS")
    (let ()
      (let/ec jreturn (void))))
(define (QuoteRequestData.jnew_0)
  (define this (new QuoteRequestData% [jclass "QuoteRequestData"]))
  (QuoteRequestData.jinit_0 this)
  this)

(define (QuoteRequestData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (QuoteRequestData.jstatic_instance)))))



