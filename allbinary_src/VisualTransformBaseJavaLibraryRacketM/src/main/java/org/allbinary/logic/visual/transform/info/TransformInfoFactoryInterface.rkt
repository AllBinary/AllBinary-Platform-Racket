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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt")
(provide (all-defined-out))

(define TransformInfoFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoFactoryInterface")
    (define/public (jm_getInstance_3 _databaseHashMap _propertiesHashMap _pageContext)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (TransformInfoFactoryInterface.jclassValue) TransformInfoFactoryInterface%)
(JR.registerType "TransformInfoFactoryInterface" TransformInfoFactoryInterface%)

(define (TransformInfoFactoryInterface.jinit_0 this)
  (void))
(define (TransformInfoFactoryInterface.jnew_0)
  (define this (new TransformInfoFactoryInterface% [jclass "TransformInfoFactoryInterface"]))
  (TransformInfoFactoryInterface.jinit_0 this)
  this)



