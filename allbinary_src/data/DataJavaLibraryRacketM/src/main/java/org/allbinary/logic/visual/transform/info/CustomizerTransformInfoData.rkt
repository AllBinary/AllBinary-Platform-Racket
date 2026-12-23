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

(define CustomizerTransformInfoData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData")))
(define (CustomizerTransformInfoData.jclassValue) CustomizerTransformInfoData%)
(JR.registerType "CustomizerTransformInfoData" CustomizerTransformInfoData%)

(define CustomizerTransformInfoData.jcell_NAME 'jnone)
(define (CustomizerTransformInfoData.jstatic_NAME)
  (when (eq? CustomizerTransformInfoData.jcell_NAME 'jnone) (set! CustomizerTransformInfoData.jcell_NAME "CUSTOMIZER_TRANSFORM_INFO_NAME"))
  CustomizerTransformInfoData.jcell_NAME)
(define (CustomizerTransformInfoData.jsetstatic_NAME value) (set! CustomizerTransformInfoData.jcell_NAME value))

(define (CustomizerTransformInfoData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (CustomizerTransformInfoData.jnew_0)
  (define this (new CustomizerTransformInfoData% [jclass "CustomizerTransformInfoData"]))
  (CustomizerTransformInfoData.jinit_0 this)
  this)



