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
;; package org.allbinary.business.user.commerce.money.payment.types

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(lazy-require ["./AuthorizationType.rkt" (AuthorizationType.jnew_1)])
(provide (all-defined-out))

(define AuthorizationTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.money.payment.types.AuthorizationTypeFactory")
    (field [f_NONE JR.null])
    (field [f_VOICE JR.null])
    (field [f_RETINAL JR.null])
    (field [f_IMAGE JR.null])
    (field [f_DNA JR.null])
    (field [f_PRINT JR.null])
    (field [f_CHIP JR.null])))
(define (AuthorizationTypeFactory.jclassValue) AuthorizationTypeFactory%)
(JR.registerType "AuthorizationTypeFactory" AuthorizationTypeFactory%)

(define AuthorizationTypeFactory.jcell_instance 'jnone)
(define (AuthorizationTypeFactory.jstatic_instance)
  (when (eq? AuthorizationTypeFactory.jcell_instance 'jnone) (set! AuthorizationTypeFactory.jcell_instance (AuthorizationTypeFactory.jnew_0)))
  AuthorizationTypeFactory.jcell_instance)
(define (AuthorizationTypeFactory.jsetstatic_instance value) (set! AuthorizationTypeFactory.jcell_instance value))

(define (AuthorizationTypeFactory.jinit_0 this)
    (set-field! f_NONE this (AuthorizationType.jnew_1 "None"))
    (set-field! f_VOICE this (AuthorizationType.jnew_1 "Voice"))
    (set-field! f_RETINAL this (AuthorizationType.jnew_1 "Retinal"))
    (set-field! f_IMAGE this (AuthorizationType.jnew_1 "Image"))
    (set-field! f_DNA this (AuthorizationType.jnew_1 "DNA"))
    (set-field! f_PRINT this (AuthorizationType.jnew_1 "Print"))
    (set-field! f_CHIP this (AuthorizationType.jnew_1 "Chip"))
  (void))
(define (AuthorizationTypeFactory.jnew_0)
  (define this (new AuthorizationTypeFactory% [jclass "AuthorizationTypeFactory"]))
  (AuthorizationTypeFactory.jinit_0 this)
  this)

(define (AuthorizationTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AuthorizationTypeFactory.jstatic_instance)))))



