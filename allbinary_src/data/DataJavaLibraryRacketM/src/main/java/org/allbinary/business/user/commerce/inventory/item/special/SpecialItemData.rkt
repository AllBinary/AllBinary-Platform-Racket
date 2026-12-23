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
;; package org.allbinary.business.user.commerce.inventory.item.special

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define SpecialItemData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.special.SpecialItemData")))
(define (SpecialItemData.jclassValue) SpecialItemData%)
(JR.registerType "SpecialItemData" SpecialItemData%)

(define SpecialItemData.jcell_START_TIME 'jnone)
(define (SpecialItemData.jstatic_START_TIME)
  (when (eq? SpecialItemData.jcell_START_TIME 'jnone) (set! SpecialItemData.jcell_START_TIME "SPECIALITEM_START_TIME"))
  SpecialItemData.jcell_START_TIME)
(define (SpecialItemData.jsetstatic_START_TIME value) (set! SpecialItemData.jcell_START_TIME value))

(define SpecialItemData.jcell_END_TIME 'jnone)
(define (SpecialItemData.jstatic_END_TIME)
  (when (eq? SpecialItemData.jcell_END_TIME 'jnone) (set! SpecialItemData.jcell_END_TIME "SPECIALITEM_END_TIME"))
  SpecialItemData.jcell_END_TIME)
(define (SpecialItemData.jsetstatic_END_TIME value) (set! SpecialItemData.jcell_END_TIME value))

(define (SpecialItemData.jinit_0 this)
  (void))
(define (SpecialItemData.jnew_0)
  (define this (new SpecialItemData% [jclass "SpecialItemData"]))
  (SpecialItemData.jinit_0 this)
  this)



