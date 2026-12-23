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

(define ItemInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.ItemInfo")
    (field [f_type JR.null])
    (field [f_view JR.null])
    (field [f_data JR.null])
    (field [f_creationDate JR.null])
    (field [f_lastModified JR.null])))
(define (ItemInfo.jclassValue) ItemInfo%)
(JR.registerType "ItemInfo" ItemInfo%)

(define (ItemInfo.jinit_0 this)
    
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (ItemInfo.jnew_0)
  (define this (new ItemInfo% [jclass "ItemInfo"]))
  (ItemInfo.jinit_0 this)
  this)



