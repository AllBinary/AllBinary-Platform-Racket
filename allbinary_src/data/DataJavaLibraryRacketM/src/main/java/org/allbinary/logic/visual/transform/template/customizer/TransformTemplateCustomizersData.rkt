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

(define TransformTemplateCustomizersData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizersData")))
(define (TransformTemplateCustomizersData.jclassValue) TransformTemplateCustomizersData%)
(JR.registerType "TransformTemplateCustomizersData" TransformTemplateCustomizersData%)

(define TransformTemplateCustomizersData.jcell_NAME 'jnone)
(define (TransformTemplateCustomizersData.jstatic_NAME)
  (when (eq? TransformTemplateCustomizersData.jcell_NAME 'jnone) (set! TransformTemplateCustomizersData.jcell_NAME "TEMPLATE_CUSTOMIZERS_NAME"))
  TransformTemplateCustomizersData.jcell_NAME)
(define (TransformTemplateCustomizersData.jsetstatic_NAME value) (set! TransformTemplateCustomizersData.jcell_NAME value))

(define (TransformTemplateCustomizersData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TransformTemplateCustomizersData.jnew_0)
  (define this (new TransformTemplateCustomizersData% [jclass "TransformTemplateCustomizersData"]))
  (TransformTemplateCustomizersData.jinit_0 this)
  this)



