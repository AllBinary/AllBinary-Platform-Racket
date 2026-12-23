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
;; package org.allbinary.logic.visual.transform.template

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TransformTemplateInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.TransformTemplateInterface")
    (define/public (jm_getName_0)
      (raise (JR.newException "AbstractMethodError" "getName")))))
(define (TransformTemplateInterface.jclassValue) TransformTemplateInterface%)
(JR.registerType "TransformTemplateInterface" TransformTemplateInterface%)

(define (TransformTemplateInterface.jinit_0 this)
  (void))
(define (TransformTemplateInterface.jnew_0)
  (define this (new TransformTemplateInterface% [jclass "TransformTemplateInterface"]))
  (TransformTemplateInterface.jinit_0 this)
  this)



