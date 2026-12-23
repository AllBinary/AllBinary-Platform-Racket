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
;; package org.allbinary.business.category.properties.root

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define RootCategoryPropertiesInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface")
    (define/public (jm_setRootFilePath_1 _value)
      (raise (JR.newException "AbstractMethodError" "setRootFilePath")))
    (define/public (jm_getRootFilePath_0)
      (raise (JR.newException "AbstractMethodError" "getRootFilePath")))))
(define (RootCategoryPropertiesInterface.jclassValue) RootCategoryPropertiesInterface%)
(JR.registerType "RootCategoryPropertiesInterface" RootCategoryPropertiesInterface%)

(define (RootCategoryPropertiesInterface.jinit_0 this)
  (void))
(define (RootCategoryPropertiesInterface.jnew_0)
  (define this (new RootCategoryPropertiesInterface% [jclass "RootCategoryPropertiesInterface"]))
  (RootCategoryPropertiesInterface.jinit_0 this)
  this)



