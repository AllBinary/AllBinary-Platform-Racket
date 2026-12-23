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
  "../../../../../allbinary_java.rkt"
  "./CategoryModifierTreeInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./CategoryModifierTreeInterface.rkt"))

(define CategoryLoaderInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.category.CategoryLoaderInterface")
    (define/public (jm_getDoc_1 _categoryInterface)
      (raise (JR.newException "AbstractMethodError" "getDoc")))
    (define/public (jm_get_1 _categoryInterface)
      (raise (JR.newException "AbstractMethodError" "get")))
    (define/public (jm_getAll_1 _categoryInterface)
      (raise (JR.newException "AbstractMethodError" "getAll")))))
(define (CategoryLoaderInterface.jclassValue) CategoryLoaderInterface%)
(JR.registerType "CategoryLoaderInterface" CategoryLoaderInterface%)

(define (CategoryLoaderInterface.jinit_0 this)
  (void))
(define (CategoryLoaderInterface.jnew_0)
  (define this (new CategoryLoaderInterface% [jclass "CategoryLoaderInterface"]))
  (CategoryLoaderInterface.jinit_0 this)
  this)



