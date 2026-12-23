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
;; package org.allbinary.logic.visual.transform.template.customizer

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TransformTemplateCustomizerData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizerData")))
(define (TransformTemplateCustomizerData.jclassValue) TransformTemplateCustomizerData%)
(JR.registerType "TransformTemplateCustomizerData" TransformTemplateCustomizerData%)

(define TransformTemplateCustomizerData.jcell_NAME 'jnone)
(define (TransformTemplateCustomizerData.jstatic_NAME)
  (when (eq? TransformTemplateCustomizerData.jcell_NAME 'jnone) (set! TransformTemplateCustomizerData.jcell_NAME "TEMPLATE_CUSTOMIZER_NAME"))
  TransformTemplateCustomizerData.jcell_NAME)
(define (TransformTemplateCustomizerData.jsetstatic_NAME value) (set! TransformTemplateCustomizerData.jcell_NAME value))

(define (TransformTemplateCustomizerData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TransformTemplateCustomizerData.jnew_0)
  (define this (new TransformTemplateCustomizerData% [jclass "TransformTemplateCustomizerData"]))
  (TransformTemplateCustomizerData.jinit_0 this)
  this)



