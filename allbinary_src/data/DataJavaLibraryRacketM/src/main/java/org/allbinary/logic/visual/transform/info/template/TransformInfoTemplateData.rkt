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
;; package org.allbinary.logic.visual.transform.info.template

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TransformInfoTemplateData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData")
    (field [f_UNCRYPTED_EXTENSION JR.null])
    (field [f_ENCRYPTED_EXTENSION JR.null])))
(define (TransformInfoTemplateData.jclassValue) TransformInfoTemplateData%)
(JR.registerType "TransformInfoTemplateData" TransformInfoTemplateData%)

(define TransformInfoTemplateData.jcell_instance 'jnone)
(define (TransformInfoTemplateData.jstatic_instance)
  (when (eq? TransformInfoTemplateData.jcell_instance 'jnone) (set! TransformInfoTemplateData.jcell_instance (TransformInfoTemplateData.jnew_0)))
  TransformInfoTemplateData.jcell_instance)
(define (TransformInfoTemplateData.jsetstatic_instance value) (set! TransformInfoTemplateData.jcell_instance value))

(define (TransformInfoTemplateData.jinit_0 this)
    (set-field! f_UNCRYPTED_EXTENSION this "xsl")
    (set-field! f_ENCRYPTED_EXTENSION this "abv")
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoTemplateData.jnew_0)
  (define this (new TransformInfoTemplateData% [jclass "TransformInfoTemplateData"]))
  (TransformInfoTemplateData.jinit_0 this)
  this)

(define (TransformInfoTemplateData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoTemplateData.jstatic_instance)))))



