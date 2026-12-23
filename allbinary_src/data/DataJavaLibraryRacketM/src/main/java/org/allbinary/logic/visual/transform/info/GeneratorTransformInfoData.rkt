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
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GeneratorTransformInfoData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData")))
(define (GeneratorTransformInfoData.jclassValue) GeneratorTransformInfoData%)
(JR.registerType "GeneratorTransformInfoData" GeneratorTransformInfoData%)

(define GeneratorTransformInfoData.jcell_NAME 'jnone)
(define (GeneratorTransformInfoData.jstatic_NAME)
  (when (eq? GeneratorTransformInfoData.jcell_NAME 'jnone) (set! GeneratorTransformInfoData.jcell_NAME "GENERATOR_TRANSFORM_INFO_NAME"))
  GeneratorTransformInfoData.jcell_NAME)
(define (GeneratorTransformInfoData.jsetstatic_NAME value) (set! GeneratorTransformInfoData.jcell_NAME value))

(define (GeneratorTransformInfoData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GeneratorTransformInfoData.jnew_0)
  (define this (new GeneratorTransformInfoData% [jclass "GeneratorTransformInfoData"]))
  (GeneratorTransformInfoData.jinit_0 this)
  this)



