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
;; package org.allbinary.business.user.commerce.inventory.item.custom

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CustomItemData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.custom.CustomItemData")))
(define (CustomItemData.jclassValue) CustomItemData%)
(JR.registerType "CustomItemData" CustomItemData%)

(define CustomItemData.jcell_PACKAGE 'jnone)
(define (CustomItemData.jstatic_PACKAGE)
  (when (eq? CustomItemData.jcell_PACKAGE 'jnone) (set! CustomItemData.jcell_PACKAGE "CUSTOMITEM_PACKAGE"))
  CustomItemData.jcell_PACKAGE)
(define (CustomItemData.jsetstatic_PACKAGE value) (set! CustomItemData.jcell_PACKAGE value))

(define (CustomItemData.jinit_0 this)
  (void))
(define (CustomItemData.jnew_0)
  (define this (new CustomItemData% [jclass "CustomItemData"]))
  (CustomItemData.jinit_0 this)
  this)



