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
;; package org.allbinary.data.tree.category

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CategoryModifierTreeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.category.CategoryModifierTreeInterface")
    (define/public (jm_insert_2 _parentCategoryInterface _newChildCategoryInterface)
      (raise (JR.newException "AbstractMethodError" "insert")))
    (define/public (jm_delete_2 _parentCategoryInterface _newChildCategoryInterface)
      (raise (JR.newException "AbstractMethodError" "delete")))))
(define (CategoryModifierTreeInterface.jclassValue) CategoryModifierTreeInterface%)
(JR.registerType "CategoryModifierTreeInterface" CategoryModifierTreeInterface%)

(define (CategoryModifierTreeInterface.jinit_0 this)
  (void))
(define (CategoryModifierTreeInterface.jnew_0)
  (define this (new CategoryModifierTreeInterface% [jclass "CategoryModifierTreeInterface"]))
  (CategoryModifierTreeInterface.jinit_0 this)
  this)



