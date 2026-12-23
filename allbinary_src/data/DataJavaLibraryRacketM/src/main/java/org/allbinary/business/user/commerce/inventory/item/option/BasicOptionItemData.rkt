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
;; package org.allbinary.business.user.commerce.inventory.item.option

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicOptionItemData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData")))
(define (BasicOptionItemData.jclassValue) BasicOptionItemData%)
(JR.registerType "BasicOptionItemData" BasicOptionItemData%)

(define BasicOptionItemData.jcell_OPTION_ONE_TITLE 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_TITLE)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_TITLE 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_TITLE "BASICOPTIONITEM_OPTION_ONE_TITLE"))
  BasicOptionItemData.jcell_OPTION_ONE_TITLE)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_TITLE value) (set! BasicOptionItemData.jcell_OPTION_ONE_TITLE value))

(define BasicOptionItemData.jcell_DEFAULT_OPTION_ITEM 'jnone)
(define (BasicOptionItemData.jstatic_DEFAULT_OPTION_ITEM)
  (when (eq? BasicOptionItemData.jcell_DEFAULT_OPTION_ITEM 'jnone) (set! BasicOptionItemData.jcell_DEFAULT_OPTION_ITEM "BASICOPTIONITEM_DEFAULT_OPTION_ITEM"))
  BasicOptionItemData.jcell_DEFAULT_OPTION_ITEM)
(define (BasicOptionItemData.jsetstatic_DEFAULT_OPTION_ITEM value) (set! BasicOptionItemData.jcell_DEFAULT_OPTION_ITEM value))

(define BasicOptionItemData.jcell_DEFAULT_OPTION_VALUE 'jnone)
(define (BasicOptionItemData.jstatic_DEFAULT_OPTION_VALUE)
  (when (eq? BasicOptionItemData.jcell_DEFAULT_OPTION_VALUE 'jnone) (set! BasicOptionItemData.jcell_DEFAULT_OPTION_VALUE "BASICOPTIONITEM_DEFAULT_OPTION_VALUE"))
  BasicOptionItemData.jcell_DEFAULT_OPTION_VALUE)
(define (BasicOptionItemData.jsetstatic_DEFAULT_OPTION_VALUE value) (set! BasicOptionItemData.jcell_DEFAULT_OPTION_VALUE value))

(define BasicOptionItemData.jcell_OPTION_ONE_ONE_ITEM 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_ONE_ITEM)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_ONE_ITEM 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_ONE_ITEM "BASICOPTIONITEM_OPTION_ONE_ONE_ITEM"))
  BasicOptionItemData.jcell_OPTION_ONE_ONE_ITEM)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_ONE_ITEM value) (set! BasicOptionItemData.jcell_OPTION_ONE_ONE_ITEM value))

(define BasicOptionItemData.jcell_OPTION_ONE_ONE_VALUE 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_ONE_VALUE)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_ONE_VALUE 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_ONE_VALUE "BASICOPTIONITEM_OPTION_ONE_ONE_VALUE"))
  BasicOptionItemData.jcell_OPTION_ONE_ONE_VALUE)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_ONE_VALUE value) (set! BasicOptionItemData.jcell_OPTION_ONE_ONE_VALUE value))

(define BasicOptionItemData.jcell_OPTION_ONE_TWO_ITEM 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_TWO_ITEM)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_TWO_ITEM 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_TWO_ITEM "BASICOPTIONITEM_OPTION_ONE_TWO_ITEM"))
  BasicOptionItemData.jcell_OPTION_ONE_TWO_ITEM)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_TWO_ITEM value) (set! BasicOptionItemData.jcell_OPTION_ONE_TWO_ITEM value))

(define BasicOptionItemData.jcell_OPTION_ONE_TWO_VALUE 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_TWO_VALUE)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_TWO_VALUE 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_TWO_VALUE "BASICOPTIONITEM_OPTION_ONE_TWO_VALUE"))
  BasicOptionItemData.jcell_OPTION_ONE_TWO_VALUE)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_TWO_VALUE value) (set! BasicOptionItemData.jcell_OPTION_ONE_TWO_VALUE value))

(define BasicOptionItemData.jcell_OPTION_ONE_THREE_ITEM 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_THREE_ITEM)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_THREE_ITEM 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_THREE_ITEM "BASICOPTIONITEM_OPTION_ONE_THREE_ITEM"))
  BasicOptionItemData.jcell_OPTION_ONE_THREE_ITEM)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_THREE_ITEM value) (set! BasicOptionItemData.jcell_OPTION_ONE_THREE_ITEM value))

(define BasicOptionItemData.jcell_OPTION_ONE_THREE_VALUE 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_THREE_VALUE)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_THREE_VALUE 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_THREE_VALUE "BASICOPTIONITEM_OPTION_ONE_THREE_VALUE"))
  BasicOptionItemData.jcell_OPTION_ONE_THREE_VALUE)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_THREE_VALUE value) (set! BasicOptionItemData.jcell_OPTION_ONE_THREE_VALUE value))

(define BasicOptionItemData.jcell_OPTION_ONE_FOUR_ITEM 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_FOUR_ITEM)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_FOUR_ITEM 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_FOUR_ITEM "BASICOPTIONITEM_OPTION_ONE_FOUR_ITEM"))
  BasicOptionItemData.jcell_OPTION_ONE_FOUR_ITEM)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_FOUR_ITEM value) (set! BasicOptionItemData.jcell_OPTION_ONE_FOUR_ITEM value))

(define BasicOptionItemData.jcell_OPTION_ONE_FOUR_VALUE 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_FOUR_VALUE)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_FOUR_VALUE 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_FOUR_VALUE "BASICOPTIONITEM_OPTION_ONE_FOUR_VALUE"))
  BasicOptionItemData.jcell_OPTION_ONE_FOUR_VALUE)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_FOUR_VALUE value) (set! BasicOptionItemData.jcell_OPTION_ONE_FOUR_VALUE value))

(define BasicOptionItemData.jcell_OPTION_ONE_FIVE_ITEM 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_FIVE_ITEM)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_FIVE_ITEM 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_FIVE_ITEM "BASICOPTIONITEM_OPTION_ONE_FIVE_ITEM"))
  BasicOptionItemData.jcell_OPTION_ONE_FIVE_ITEM)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_FIVE_ITEM value) (set! BasicOptionItemData.jcell_OPTION_ONE_FIVE_ITEM value))

(define BasicOptionItemData.jcell_OPTION_ONE_FIVE_VALUE 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_FIVE_VALUE)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_FIVE_VALUE 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_FIVE_VALUE "BASICOPTIONITEM_OPTION_ONE_FIVE_VALUE"))
  BasicOptionItemData.jcell_OPTION_ONE_FIVE_VALUE)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_FIVE_VALUE value) (set! BasicOptionItemData.jcell_OPTION_ONE_FIVE_VALUE value))

(define BasicOptionItemData.jcell_OPTION_ONE_SIX_ITEM 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_SIX_ITEM)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_SIX_ITEM 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_SIX_ITEM "BASICOPTIONITEM_OPTION_ONE_SIX_ITEM"))
  BasicOptionItemData.jcell_OPTION_ONE_SIX_ITEM)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_SIX_ITEM value) (set! BasicOptionItemData.jcell_OPTION_ONE_SIX_ITEM value))

(define BasicOptionItemData.jcell_OPTION_ONE_SIX_VALUE 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_SIX_VALUE)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_SIX_VALUE 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_SIX_VALUE "BASICOPTIONITEM_OPTION_ONE_SIX_VALUE"))
  BasicOptionItemData.jcell_OPTION_ONE_SIX_VALUE)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_SIX_VALUE value) (set! BasicOptionItemData.jcell_OPTION_ONE_SIX_VALUE value))

(define BasicOptionItemData.jcell_OPTION_ONE_SEVEN_ITEM 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_ITEM)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_SEVEN_ITEM 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_SEVEN_ITEM "BASICOPTIONITEM_OPTION_ONE_SEVEN_ITEM"))
  BasicOptionItemData.jcell_OPTION_ONE_SEVEN_ITEM)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_SEVEN_ITEM value) (set! BasicOptionItemData.jcell_OPTION_ONE_SEVEN_ITEM value))

(define BasicOptionItemData.jcell_OPTION_ONE_SEVEN_VALUE 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_VALUE)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_SEVEN_VALUE 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_SEVEN_VALUE "BASICOPTIONITEM_OPTION_ONE_SEVEN_VALUE"))
  BasicOptionItemData.jcell_OPTION_ONE_SEVEN_VALUE)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_SEVEN_VALUE value) (set! BasicOptionItemData.jcell_OPTION_ONE_SEVEN_VALUE value))

(define BasicOptionItemData.jcell_OPTION_ONE_EIGHT_ITEM 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_ITEM)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_EIGHT_ITEM 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_EIGHT_ITEM "BASICOPTIONITEM_OPTION_ONE_EIGHT_ITEM"))
  BasicOptionItemData.jcell_OPTION_ONE_EIGHT_ITEM)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_EIGHT_ITEM value) (set! BasicOptionItemData.jcell_OPTION_ONE_EIGHT_ITEM value))

(define BasicOptionItemData.jcell_OPTION_ONE_EIGHT_VALUE 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_VALUE)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_EIGHT_VALUE 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_EIGHT_VALUE "BASICOPTIONITEM_OPTION_ONE_EIGHT_VALUE"))
  BasicOptionItemData.jcell_OPTION_ONE_EIGHT_VALUE)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_EIGHT_VALUE value) (set! BasicOptionItemData.jcell_OPTION_ONE_EIGHT_VALUE value))

(define BasicOptionItemData.jcell_OPTION_ONE_NINE_ITEM 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_NINE_ITEM)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_NINE_ITEM 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_NINE_ITEM "BASICOPTIONITEM_OPTION_ONE_NINE_ITEM"))
  BasicOptionItemData.jcell_OPTION_ONE_NINE_ITEM)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_NINE_ITEM value) (set! BasicOptionItemData.jcell_OPTION_ONE_NINE_ITEM value))

(define BasicOptionItemData.jcell_OPTION_ONE_NINE_VALUE 'jnone)
(define (BasicOptionItemData.jstatic_OPTION_ONE_NINE_VALUE)
  (when (eq? BasicOptionItemData.jcell_OPTION_ONE_NINE_VALUE 'jnone) (set! BasicOptionItemData.jcell_OPTION_ONE_NINE_VALUE "BASICOPTIONITEM_OPTION_ONE_NINE_VALUE"))
  BasicOptionItemData.jcell_OPTION_ONE_NINE_VALUE)
(define (BasicOptionItemData.jsetstatic_OPTION_ONE_NINE_VALUE value) (set! BasicOptionItemData.jcell_OPTION_ONE_NINE_VALUE value))

(define (BasicOptionItemData.jinit_0 this)
  (void))
(define (BasicOptionItemData.jnew_0)
  (define this (new BasicOptionItemData% [jclass "BasicOptionItemData"]))
  (BasicOptionItemData.jinit_0 this)
  this)



