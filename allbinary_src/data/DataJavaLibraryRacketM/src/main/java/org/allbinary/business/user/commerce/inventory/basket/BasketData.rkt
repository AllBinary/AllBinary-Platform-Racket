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
;; package org.allbinary.business.user.commerce.inventory.basket

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasketData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.basket.BasketData")))
(define (BasketData.jclassValue) BasketData%)
(JR.registerType "BasketData" BasketData%)

(define BasketData.jcell_BASKET 'jnone)
(define (BasketData.jstatic_BASKET)
  (when (eq? BasketData.jcell_BASKET 'jnone) (set! BasketData.jcell_BASKET "BASKET"))
  BasketData.jcell_BASKET)
(define (BasketData.jsetstatic_BASKET value) (set! BasketData.jcell_BASKET value))

(define BasketData.jcell_NAME 'jnone)
(define (BasketData.jstatic_NAME)
  (when (eq? BasketData.jcell_NAME 'jnone) (set! BasketData.jcell_NAME "NAME"))
  BasketData.jcell_NAME)
(define (BasketData.jsetstatic_NAME value) (set! BasketData.jcell_NAME value))

(define BasketData.jcell_BASKETREVIEW 'jnone)
(define (BasketData.jstatic_BASKETREVIEW)
  (when (eq? BasketData.jcell_BASKETREVIEW 'jnone) (set! BasketData.jcell_BASKETREVIEW "BASKET_REVIEW"))
  BasketData.jcell_BASKETREVIEW)
(define (BasketData.jsetstatic_BASKETREVIEW value) (set! BasketData.jcell_BASKETREVIEW value))

(define BasketData.jcell_TOTALWEIGHT 'jnone)
(define (BasketData.jstatic_TOTALWEIGHT)
  (when (eq? BasketData.jcell_TOTALWEIGHT 'jnone) (set! BasketData.jcell_TOTALWEIGHT "BASKET_TOTALWEIGTH"))
  BasketData.jcell_TOTALWEIGHT)
(define (BasketData.jsetstatic_TOTALWEIGHT value) (set! BasketData.jcell_TOTALWEIGHT value))

(define BasketData.jcell_ITEMTOTAL 'jnone)
(define (BasketData.jstatic_ITEMTOTAL)
  (when (eq? BasketData.jcell_ITEMTOTAL 'jnone) (set! BasketData.jcell_ITEMTOTAL "BASKET_ITEMTOTAL"))
  BasketData.jcell_ITEMTOTAL)
(define (BasketData.jsetstatic_ITEMTOTAL value) (set! BasketData.jcell_ITEMTOTAL value))

(define BasketData.jcell_ITEMTOTALINBASKET 'jnone)
(define (BasketData.jstatic_ITEMTOTALINBASKET)
  (when (eq? BasketData.jcell_ITEMTOTALINBASKET 'jnone) (set! BasketData.jcell_ITEMTOTALINBASKET "BASKET_ITEMTOTALINBASKET"))
  BasketData.jcell_ITEMTOTALINBASKET)
(define (BasketData.jsetstatic_ITEMTOTALINBASKET value) (set! BasketData.jcell_ITEMTOTALINBASKET value))

(define BasketData.jcell_SUBTOTAL 'jnone)
(define (BasketData.jstatic_SUBTOTAL)
  (when (eq? BasketData.jcell_SUBTOTAL 'jnone) (set! BasketData.jcell_SUBTOTAL "BASKET_SUBTOTAL"))
  BasketData.jcell_SUBTOTAL)
(define (BasketData.jsetstatic_SUBTOTAL value) (set! BasketData.jcell_SUBTOTAL value))

(define BasketData.jcell_ISEMPTY 'jnone)
(define (BasketData.jstatic_ISEMPTY)
  (when (eq? BasketData.jcell_ISEMPTY 'jnone) (set! BasketData.jcell_ISEMPTY "BASKET_ISEMPTY"))
  BasketData.jcell_ISEMPTY)
(define (BasketData.jsetstatic_ISEMPTY value) (set! BasketData.jcell_ISEMPTY value))

(define BasketData.jcell_INSERT 'jnone)
(define (BasketData.jstatic_INSERT)
  (when (eq? BasketData.jcell_INSERT 'jnone) (set! BasketData.jcell_INSERT "BASKET_INSERT"))
  BasketData.jcell_INSERT)
(define (BasketData.jsetstatic_INSERT value) (set! BasketData.jcell_INSERT value))

(define BasketData.jcell_DELETE 'jnone)
(define (BasketData.jstatic_DELETE)
  (when (eq? BasketData.jcell_DELETE 'jnone) (set! BasketData.jcell_DELETE "BASKET_DELETE"))
  BasketData.jcell_DELETE)
(define (BasketData.jsetstatic_DELETE value) (set! BasketData.jcell_DELETE value))

(define BasketData.jcell_ADJUST 'jnone)
(define (BasketData.jstatic_ADJUST)
  (when (eq? BasketData.jcell_ADJUST 'jnone) (set! BasketData.jcell_ADJUST "BASKET_ADJUST"))
  BasketData.jcell_ADJUST)
(define (BasketData.jsetstatic_ADJUST value) (set! BasketData.jcell_ADJUST value))

(define (BasketData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasketData.jnew_0)
  (define this (new BasketData% [jclass "BasketData"]))
  (BasketData.jinit_0 this)
  this)



