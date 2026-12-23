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
;; package org.allbinary.logic.communication.http

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["./AcceptableResponse.rkt" (AcceptableResponse.jnew_3)])
(provide (all-defined-out))

(define AcceptableResponseFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.AcceptableResponseFactory")
    (field [f_HTML JR.null])
    (field [f_WML JR.null])
    (field [f_VXML JR.null])))
(define (AcceptableResponseFactory.jclassValue) AcceptableResponseFactory%)
(JR.registerType "AcceptableResponseFactory" AcceptableResponseFactory%)

(define AcceptableResponseFactory.jcell_instance 'jnone)
(define (AcceptableResponseFactory.jstatic_instance)
  (when (eq? AcceptableResponseFactory.jcell_instance 'jnone) (set! AcceptableResponseFactory.jcell_instance (AcceptableResponseFactory.jnew_0)))
  AcceptableResponseFactory.jcell_instance)
(define (AcceptableResponseFactory.jsetstatic_instance value) (set! AcceptableResponseFactory.jcell_instance value))

(define (AcceptableResponseFactory.jinit_0 this)
    (set-field! f_HTML this (AcceptableResponse.jnew_3 "text/html" "html" 0))
    (set-field! f_WML this (AcceptableResponse.jnew_3 "text/wml" "wml" 1))
    (set-field! f_VXML this (AcceptableResponse.jnew_3 "text/vxml" "vxml" 2))
  (void))
(define (AcceptableResponseFactory.jnew_0)
  (define this (new AcceptableResponseFactory% [jclass "AcceptableResponseFactory"]))
  (AcceptableResponseFactory.jinit_0 this)
  this)

(define (AcceptableResponseFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AcceptableResponseFactory.jstatic_instance)))))



