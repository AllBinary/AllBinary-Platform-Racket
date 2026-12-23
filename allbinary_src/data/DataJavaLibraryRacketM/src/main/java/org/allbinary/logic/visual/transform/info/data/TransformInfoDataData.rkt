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
;; package org.allbinary.logic.visual.transform.info.data

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/io/file/CommonDataFileStrings.rkt" (CommonDataFileStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define TransformInfoDataData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.data.TransformInfoDataData")
    (field [f_UNCRYPTED_EXTENSION JR.null])
    (field [f_ENCRYPTED_EXTENSION JR.null])))
(define (TransformInfoDataData.jclassValue) TransformInfoDataData%)
(JR.registerType "TransformInfoDataData" TransformInfoDataData%)

(define TransformInfoDataData.jcell_instance 'jnone)
(define (TransformInfoDataData.jstatic_instance)
  (when (eq? TransformInfoDataData.jcell_instance 'jnone) (set! TransformInfoDataData.jcell_instance (TransformInfoDataData.jnew_0)))
  TransformInfoDataData.jcell_instance)
(define (TransformInfoDataData.jsetstatic_instance value) (set! TransformInfoDataData.jcell_instance value))

(define (TransformInfoDataData.jinit_0 this)
    (set-field! f_UNCRYPTED_EXTENSION this (JR.get-field f_UNCRYPTED_EXTENSION (CommonDataFileStrings.jm_getInstance_0)))
    (set-field! f_ENCRYPTED_EXTENSION this (JR.get-field f_ENCRYPTED_EXTENSION (CommonDataFileStrings.jm_getInstance_0)))
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoDataData.jnew_0)
  (define this (new TransformInfoDataData% [jclass "TransformInfoDataData"]))
  (TransformInfoDataData.jinit_0 this)
  this)

(define (TransformInfoDataData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoDataData.jstatic_instance)))))



