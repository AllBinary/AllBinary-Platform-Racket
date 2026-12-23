#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
  "../../../../../../../../allbinary_java.rkt"
  "./TransformInfoObjectConfigGeneratorInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoObjectConfigGeneratorInterface.rkt"))

(define TransformInfoObjectConfigGenerator%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator")
    (field [f_commonStrings JR.null])
    (define/public (jm_process_1 _input)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (TransformInfoObjectConfigGenerator.jclassValue) TransformInfoObjectConfigGenerator%)
(JR.registerType "TransformInfoObjectConfigGenerator" TransformInfoObjectConfigGenerator%)

(define (TransformInfoObjectConfigGenerator.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (TransformInfoObjectConfigGenerator.jnew_0)
  (define this (new TransformInfoObjectConfigGenerator% [jclass "TransformInfoObjectConfigGenerator"]))
  (TransformInfoObjectConfigGenerator.jinit_0 this)
  this)



