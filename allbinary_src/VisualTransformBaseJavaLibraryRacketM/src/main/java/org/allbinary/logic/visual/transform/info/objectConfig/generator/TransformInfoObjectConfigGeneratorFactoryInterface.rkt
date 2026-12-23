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
;; package org.allbinary.logic.visual.transform.info.objectConfig.generator

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TransformInfoObjectConfigGeneratorFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactoryInterface")
    (define/public (jm_getInstance_1 _transformInfoInterface)
      (raise (JR.newException "AbstractMethodError" "getInstance")))))
(define (TransformInfoObjectConfigGeneratorFactoryInterface.jclassValue) TransformInfoObjectConfigGeneratorFactoryInterface%)
(JR.registerType "TransformInfoObjectConfigGeneratorFactoryInterface" TransformInfoObjectConfigGeneratorFactoryInterface%)

(define (TransformInfoObjectConfigGeneratorFactoryInterface.jinit_0 this)
  (void))
(define (TransformInfoObjectConfigGeneratorFactoryInterface.jnew_0)
  (define this (new TransformInfoObjectConfigGeneratorFactoryInterface% [jclass "TransformInfoObjectConfigGeneratorFactoryInterface"]))
  (TransformInfoObjectConfigGeneratorFactoryInterface.jinit_0 this)
  this)



