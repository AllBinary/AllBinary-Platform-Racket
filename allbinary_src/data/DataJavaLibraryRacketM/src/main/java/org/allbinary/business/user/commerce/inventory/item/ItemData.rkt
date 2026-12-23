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
;; package org.allbinary.business.user.commerce.inventory.item

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ItemData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.ItemData")))
(define (ItemData.jclassValue) ItemData%)
(JR.registerType "ItemData" ItemData%)

(define ItemData.jcell_ITEM 'jnone)
(define (ItemData.jstatic_ITEM)
  (when (eq? ItemData.jcell_ITEM 'jnone) (set! ItemData.jcell_ITEM "ITEM"))
  ItemData.jcell_ITEM)
(define (ItemData.jsetstatic_ITEM value) (set! ItemData.jcell_ITEM value))

(define (ItemData.jinit_0 this)
  (void))
(define (ItemData.jnew_0)
  (define this (new ItemData% [jclass "ItemData"]))
  (ItemData.jinit_0 this)
  this)



