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
;; package org.allbinary.logic.communication.http.request

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define RequestData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.request.RequestData")))
(define (RequestData.jclassValue) RequestData%)
(JR.registerType "RequestData" RequestData%)

(define RequestData.jcell_REQUEST 'jnone)
(define (RequestData.jstatic_REQUEST)
  (when (eq? RequestData.jcell_REQUEST 'jnone) (set! RequestData.jcell_REQUEST "REQUESTDATA_REQUEST"))
  RequestData.jcell_REQUEST)
(define (RequestData.jsetstatic_REQUEST value) (set! RequestData.jcell_REQUEST value))

(define RequestData.jcell_PARAMETER 'jnone)
(define (RequestData.jstatic_PARAMETER)
  (when (eq? RequestData.jcell_PARAMETER 'jnone) (set! RequestData.jcell_PARAMETER "REQUESTDATA_PARAMETER"))
  RequestData.jcell_PARAMETER)
(define (RequestData.jsetstatic_PARAMETER value) (set! RequestData.jcell_PARAMETER value))

(define RequestData.jcell_VIEWS 'jnone)
(define (RequestData.jstatic_VIEWS)
  (when (eq? RequestData.jcell_VIEWS 'jnone) (set! RequestData.jcell_VIEWS "REQUESTDATA_VIEWS"))
  RequestData.jcell_VIEWS)
(define (RequestData.jsetstatic_VIEWS value) (set! RequestData.jcell_VIEWS value))

(define RequestData.jcell_VISITORS 'jnone)
(define (RequestData.jstatic_VISITORS)
  (when (eq? RequestData.jcell_VISITORS 'jnone) (set! RequestData.jcell_VISITORS "REQUESTDATA_VISITORS"))
  RequestData.jcell_VISITORS)
(define (RequestData.jsetstatic_VISITORS value) (set! RequestData.jcell_VISITORS value))

(define (RequestData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (RequestData.jnew_0)
  (define this (new RequestData% [jclass "RequestData"]))
  (RequestData.jinit_0 this)
  this)



