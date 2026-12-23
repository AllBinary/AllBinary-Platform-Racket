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
;; package org.allbinary.business.user.commerce.shipping

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ShippingMethodData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.shipping.ShippingMethodData")))
(define (ShippingMethodData.jclassValue) ShippingMethodData%)
(JR.registerType "ShippingMethodData" ShippingMethodData%)

(define ShippingMethodData.jcell_DESCRIPTION 'jnone)
(define (ShippingMethodData.jstatic_DESCRIPTION)
  (when (eq? ShippingMethodData.jcell_DESCRIPTION 'jnone) (set! ShippingMethodData.jcell_DESCRIPTION "SHIPPINGMETHOD_DESCRIPTION"))
  ShippingMethodData.jcell_DESCRIPTION)
(define (ShippingMethodData.jsetstatic_DESCRIPTION value) (set! ShippingMethodData.jcell_DESCRIPTION value))

(define ShippingMethodData.jcell_DEFAULT 'jnone)
(define (ShippingMethodData.jstatic_DEFAULT)
  (when (eq? ShippingMethodData.jcell_DEFAULT 'jnone) (set! ShippingMethodData.jcell_DEFAULT "SHIPPINGMETHOD_DEFAULT"))
  ShippingMethodData.jcell_DEFAULT)
(define (ShippingMethodData.jsetstatic_DEFAULT value) (set! ShippingMethodData.jcell_DEFAULT value))

(define ShippingMethodData.jcell_NAME 'jnone)
(define (ShippingMethodData.jstatic_NAME)
  (when (eq? ShippingMethodData.jcell_NAME 'jnone) (set! ShippingMethodData.jcell_NAME "SHIPPINGMETHOD_NAME"))
  ShippingMethodData.jcell_NAME)
(define (ShippingMethodData.jsetstatic_NAME value) (set! ShippingMethodData.jcell_NAME value))

(define ShippingMethodData.jcell_GROUP 'jnone)
(define (ShippingMethodData.jstatic_GROUP)
  (when (eq? ShippingMethodData.jcell_GROUP 'jnone) (set! ShippingMethodData.jcell_GROUP "SHIPPINGMETHOD_GROUP"))
  ShippingMethodData.jcell_GROUP)
(define (ShippingMethodData.jsetstatic_GROUP value) (set! ShippingMethodData.jcell_GROUP value))

(define ShippingMethodData.jcell_COST 'jnone)
(define (ShippingMethodData.jstatic_COST)
  (when (eq? ShippingMethodData.jcell_COST 'jnone) (set! ShippingMethodData.jcell_COST "SHIPPINGMETHOD_COST"))
  ShippingMethodData.jcell_COST)
(define (ShippingMethodData.jsetstatic_COST value) (set! ShippingMethodData.jcell_COST value))

(define (ShippingMethodData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ShippingMethodData.jnew_0)
  (define this (new ShippingMethodData% [jclass "ShippingMethodData"]))
  (ShippingMethodData.jinit_0 this)
  this)



