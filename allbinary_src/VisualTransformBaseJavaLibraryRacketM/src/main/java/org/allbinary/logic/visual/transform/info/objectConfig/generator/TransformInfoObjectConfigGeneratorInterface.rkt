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

(define TransformInfoObjectConfigGeneratorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorInterface")
    (define/public (jm_process_1 _input)
      (raise (JR.newException "AbstractMethodError" "process")))))
(define (TransformInfoObjectConfigGeneratorInterface.jclassValue) TransformInfoObjectConfigGeneratorInterface%)
(JR.registerType "TransformInfoObjectConfigGeneratorInterface" TransformInfoObjectConfigGeneratorInterface%)

(define (TransformInfoObjectConfigGeneratorInterface.jinit_0 this)
  (void))
(define (TransformInfoObjectConfigGeneratorInterface.jnew_0)
  (define this (new TransformInfoObjectConfigGeneratorInterface% [jclass "TransformInfoObjectConfigGeneratorInterface"]))
  (TransformInfoObjectConfigGeneratorInterface.jinit_0 this)
  this)



