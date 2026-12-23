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
;; package org.allbinary.business.category.hierarchy

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CategoryHierarchyInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.hierarchy.CategoryHierarchyInterface")
    (define/public (jm_getLevel_0)
      (raise (JR.newException "AbstractMethodError" "getLevel")))
    (define/public (jm_getLevelString_0)
      (raise (JR.newException "AbstractMethodError" "getLevelString")))
    (define/public (jm_getRoot_0)
      (raise (JR.newException "AbstractMethodError" "getRoot")))
    (define/public (jm_getParent_0)
      (raise (JR.newException "AbstractMethodError" "getParent")))
    (define/public (jm_setLevel_1 _level)
      (raise (JR.newException "AbstractMethodError" "setLevel")))
    (define/public (jm_setRoot_1 _categoryInterface)
      (raise (JR.newException "AbstractMethodError" "setRoot")))
    (define/public (jm_setParent_1 _categoryInterface)
      (raise (JR.newException "AbstractMethodError" "setParent")))))
(define (CategoryHierarchyInterface.jclassValue) CategoryHierarchyInterface%)
(JR.registerType "CategoryHierarchyInterface" CategoryHierarchyInterface%)

(define (CategoryHierarchyInterface.jinit_0 this)
  (void))
(define (CategoryHierarchyInterface.jnew_0)
  (define this (new CategoryHierarchyInterface% [jclass "CategoryHierarchyInterface"]))
  (CategoryHierarchyInterface.jinit_0 this)
  this)



