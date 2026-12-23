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
  "../../../../../../java/util/HashMap.rkt"
  "./TransformInfoInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoInterface.rkt"))

(define TransformInfoHttpInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface")
    (define/public (jm_getWeblisketSession_0)
      (raise (JR.newException "AbstractMethodError" "getWeblisketSession")))
    (define/public (jm_getPageContext_0)
      (raise (JR.newException "AbstractMethodError" "getPageContext")))
    (define/public (jm_getPropertiesHashMap_0)
      (raise (JR.newException "AbstractMethodError" "getPropertiesHashMap")))))
(define (TransformInfoHttpInterface.jclassValue) TransformInfoHttpInterface%)
(JR.registerType "TransformInfoHttpInterface" TransformInfoHttpInterface%)

(define (TransformInfoHttpInterface.jinit_0 this)
  (void))
(define (TransformInfoHttpInterface.jnew_0)
  (define this (new TransformInfoHttpInterface% [jclass "TransformInfoHttpInterface"]))
  (TransformInfoHttpInterface.jinit_0 this)
  this)



