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
;; package org.allbinary.business.user.commerce.inventory.item.group

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicGroupItemData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData")))
(define (BasicGroupItemData.jclassValue) BasicGroupItemData%)
(JR.registerType "BasicGroupItemData" BasicGroupItemData%)

(define BasicGroupItemData.jcell_ITEM_ONE 'jnone)
(define (BasicGroupItemData.jstatic_ITEM_ONE)
  (when (eq? BasicGroupItemData.jcell_ITEM_ONE 'jnone) (set! BasicGroupItemData.jcell_ITEM_ONE "BASICGROUPITEM_ONE"))
  BasicGroupItemData.jcell_ITEM_ONE)
(define (BasicGroupItemData.jsetstatic_ITEM_ONE value) (set! BasicGroupItemData.jcell_ITEM_ONE value))

(define BasicGroupItemData.jcell_ITEM_TWO 'jnone)
(define (BasicGroupItemData.jstatic_ITEM_TWO)
  (when (eq? BasicGroupItemData.jcell_ITEM_TWO 'jnone) (set! BasicGroupItemData.jcell_ITEM_TWO "BASICGROUPITEM_TWO"))
  BasicGroupItemData.jcell_ITEM_TWO)
(define (BasicGroupItemData.jsetstatic_ITEM_TWO value) (set! BasicGroupItemData.jcell_ITEM_TWO value))

(define BasicGroupItemData.jcell_ITEM_THREE 'jnone)
(define (BasicGroupItemData.jstatic_ITEM_THREE)
  (when (eq? BasicGroupItemData.jcell_ITEM_THREE 'jnone) (set! BasicGroupItemData.jcell_ITEM_THREE "BASICGROUPITEM_THREE"))
  BasicGroupItemData.jcell_ITEM_THREE)
(define (BasicGroupItemData.jsetstatic_ITEM_THREE value) (set! BasicGroupItemData.jcell_ITEM_THREE value))

(define BasicGroupItemData.jcell_ITEM_FOUR 'jnone)
(define (BasicGroupItemData.jstatic_ITEM_FOUR)
  (when (eq? BasicGroupItemData.jcell_ITEM_FOUR 'jnone) (set! BasicGroupItemData.jcell_ITEM_FOUR "BASICGROUPITEM_FOUR"))
  BasicGroupItemData.jcell_ITEM_FOUR)
(define (BasicGroupItemData.jsetstatic_ITEM_FOUR value) (set! BasicGroupItemData.jcell_ITEM_FOUR value))

(define BasicGroupItemData.jcell_ITEM_FIVE 'jnone)
(define (BasicGroupItemData.jstatic_ITEM_FIVE)
  (when (eq? BasicGroupItemData.jcell_ITEM_FIVE 'jnone) (set! BasicGroupItemData.jcell_ITEM_FIVE "BASICGROUPITEM_FIVE"))
  BasicGroupItemData.jcell_ITEM_FIVE)
(define (BasicGroupItemData.jsetstatic_ITEM_FIVE value) (set! BasicGroupItemData.jcell_ITEM_FIVE value))

(define BasicGroupItemData.jcell_ITEM_SIX 'jnone)
(define (BasicGroupItemData.jstatic_ITEM_SIX)
  (when (eq? BasicGroupItemData.jcell_ITEM_SIX 'jnone) (set! BasicGroupItemData.jcell_ITEM_SIX "BASICGROUPITEM_SIX"))
  BasicGroupItemData.jcell_ITEM_SIX)
(define (BasicGroupItemData.jsetstatic_ITEM_SIX value) (set! BasicGroupItemData.jcell_ITEM_SIX value))

(define BasicGroupItemData.jcell_ITEM_SEVEN 'jnone)
(define (BasicGroupItemData.jstatic_ITEM_SEVEN)
  (when (eq? BasicGroupItemData.jcell_ITEM_SEVEN 'jnone) (set! BasicGroupItemData.jcell_ITEM_SEVEN "BASICGROUPITEM_SEVEN"))
  BasicGroupItemData.jcell_ITEM_SEVEN)
(define (BasicGroupItemData.jsetstatic_ITEM_SEVEN value) (set! BasicGroupItemData.jcell_ITEM_SEVEN value))

(define BasicGroupItemData.jcell_ITEM_EIGHT 'jnone)
(define (BasicGroupItemData.jstatic_ITEM_EIGHT)
  (when (eq? BasicGroupItemData.jcell_ITEM_EIGHT 'jnone) (set! BasicGroupItemData.jcell_ITEM_EIGHT "BASICGROUPITEM_EIGHT"))
  BasicGroupItemData.jcell_ITEM_EIGHT)
(define (BasicGroupItemData.jsetstatic_ITEM_EIGHT value) (set! BasicGroupItemData.jcell_ITEM_EIGHT value))

(define BasicGroupItemData.jcell_ITEM_NINE 'jnone)
(define (BasicGroupItemData.jstatic_ITEM_NINE)
  (when (eq? BasicGroupItemData.jcell_ITEM_NINE 'jnone) (set! BasicGroupItemData.jcell_ITEM_NINE "BASICGROUPITEM_NINE"))
  BasicGroupItemData.jcell_ITEM_NINE)
(define (BasicGroupItemData.jsetstatic_ITEM_NINE value) (set! BasicGroupItemData.jcell_ITEM_NINE value))

(define BasicGroupItemData.jcell_ITEM_TEN 'jnone)
(define (BasicGroupItemData.jstatic_ITEM_TEN)
  (when (eq? BasicGroupItemData.jcell_ITEM_TEN 'jnone) (set! BasicGroupItemData.jcell_ITEM_TEN "BASICGROUPITEM_TEN"))
  BasicGroupItemData.jcell_ITEM_TEN)
(define (BasicGroupItemData.jsetstatic_ITEM_TEN value) (set! BasicGroupItemData.jcell_ITEM_TEN value))

(define (BasicGroupItemData.jinit_0 this)
  (void))
(define (BasicGroupItemData.jnew_0)
  (define this (new BasicGroupItemData% [jclass "BasicGroupItemData"]))
  (BasicGroupItemData.jinit_0 this)
  this)



