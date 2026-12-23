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
;; package org.allbinary.logic.visual.transform.info.viewObject

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TransformInfoObjectData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.viewObject.TransformInfoObjectData")
    (field [f_UNCRYPTED_EXTENSION JR.null])
    (field [f_ENCRYPTED_EXTENSION JR.null])))
(define (TransformInfoObjectData.jclassValue) TransformInfoObjectData%)
(JR.registerType "TransformInfoObjectData" TransformInfoObjectData%)

(define TransformInfoObjectData.jcell_instance 'jnone)
(define (TransformInfoObjectData.jstatic_instance)
  (when (eq? TransformInfoObjectData.jcell_instance 'jnone) (set! TransformInfoObjectData.jcell_instance (TransformInfoObjectData.jnew_0)))
  TransformInfoObjectData.jcell_instance)
(define (TransformInfoObjectData.jsetstatic_instance value) (set! TransformInfoObjectData.jcell_instance value))

(define (TransformInfoObjectData.jinit_0 this)
    (set-field! f_UNCRYPTED_EXTENSION this "class")
    (set-field! f_ENCRYPTED_EXTENSION this "abw")
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoObjectData.jnew_0)
  (define this (new TransformInfoObjectData% [jclass "TransformInfoObjectData"]))
  (TransformInfoObjectData.jinit_0 this)
  this)

(define (TransformInfoObjectData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoObjectData.jstatic_instance)))))



