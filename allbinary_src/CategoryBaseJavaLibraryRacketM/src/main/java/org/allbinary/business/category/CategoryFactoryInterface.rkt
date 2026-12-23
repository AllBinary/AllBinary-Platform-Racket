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
;; package org.allbinary.business.category

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/util/HashMap.rkt")
(provide (all-defined-out))

(define CategoryFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.CategoryFactoryInterface")
    (define/public (jm_getRootInstance_0)
      (raise (JR.newException "AbstractMethodError" "getRootInstance")))
    (define/public (jm_getRootInstance_1 _categoryPath)
      (raise (JR.newException "AbstractMethodError" "getRootInstance")))
    (define/public (jm_getRootInstanceFromNode_1 _node)
      (raise (JR.newException "AbstractMethodError" "getRootInstanceFromNode")))
    (define/public (jm_getInstance_3 jp1 jp2 jp3)
      (cond
        [(and (JR.namedInstance? jp1 "CategoryInterface") (JR.namedInstance? jp2 "CategoryInterface") (or (JR.null? jp3) (string? jp3)))
         ((lambda (_rootCategoryInterface _parentCategoryInterface _name)
      (raise (JR.newException "AbstractMethodError" "getInstance"))) jp1 jp2 jp3)]
        [(and (JR.namedInstance? jp1 "CategoryInterface") (JR.namedInstance? jp2 "CategoryInterface") (JR.namedInstance? jp3 "Node"))
         ((lambda (_rootCategoryInterface _parentCategoryInterface _node)
      (raise (JR.newException "AbstractMethodError" "getInstance"))) jp1 jp2 jp3)]
        [else
         ((lambda (_rootCategoryInterface _parentCategoryInterface _categoryPropertiesHashMap)
      (raise (JR.newException "AbstractMethodError" "getInstance"))) jp1 jp2 jp3)]))))
(define (CategoryFactoryInterface.jclassValue) CategoryFactoryInterface%)
(JR.registerType "CategoryFactoryInterface" CategoryFactoryInterface%)

(define (CategoryFactoryInterface.jinit_0 this)
  (void))
(define (CategoryFactoryInterface.jnew_0)
  (define this (new CategoryFactoryInterface% [jclass "CategoryFactoryInterface"]))
  (CategoryFactoryInterface.jinit_0 this)
  this)



