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
  "./TransformInfoHttpInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoHttpInterface.rkt"))

(define TransformInfoHttpStoreInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface")
    (define/public (jm_setStoreName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setStoreName")))
    (define/public (jm_getStoreName_0)
      (raise (JR.newException "AbstractMethodError" "getStoreName")))))
(define (TransformInfoHttpStoreInterface.jclassValue) TransformInfoHttpStoreInterface%)
(JR.registerType "TransformInfoHttpStoreInterface" TransformInfoHttpStoreInterface%)

(define (TransformInfoHttpStoreInterface.jinit_0 this)
  (void))
(define (TransformInfoHttpStoreInterface.jnew_0)
  (define this (new TransformInfoHttpStoreInterface% [jclass "TransformInfoHttpStoreInterface"]))
  (TransformInfoHttpStoreInterface.jinit_0 this)
  this)



