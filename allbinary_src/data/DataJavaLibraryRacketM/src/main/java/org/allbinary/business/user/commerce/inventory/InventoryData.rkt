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
;; package org.allbinary.business.user.commerce.inventory

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InventoryData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.InventoryData")))
(define (InventoryData.jclassValue) InventoryData%)
(JR.registerType "InventoryData" InventoryData%)

(define InventoryData.jcell_INVENTORY 'jnone)
(define (InventoryData.jstatic_INVENTORY)
  (when (eq? InventoryData.jcell_INVENTORY 'jnone) (set! InventoryData.jcell_INVENTORY "INVENTORY"))
  InventoryData.jcell_INVENTORY)
(define (InventoryData.jsetstatic_INVENTORY value) (set! InventoryData.jcell_INVENTORY value))

(define (InventoryData.jinit_0 this)
  (void))
(define (InventoryData.jnew_0)
  (define this (new InventoryData% [jclass "InventoryData"]))
  (InventoryData.jinit_0 this)
  this)



