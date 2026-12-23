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
;; package org.allbinary.logic.visual.transform.info.objectConfig

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/io/file/CommonDataFileStrings.rkt" (CommonDataFileStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define TransformInfoObjectConfigData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData")
    (field [f_NAME JR.null])
    (field [f_VARKEY JR.null])
    (field [f_UNCRYPTED_EXTENSION JR.null])
    (field [f_ENCRYPTED_EXTENSION JR.null])))
(define (TransformInfoObjectConfigData.jclassValue) TransformInfoObjectConfigData%)
(JR.registerType "TransformInfoObjectConfigData" TransformInfoObjectConfigData%)

(define TransformInfoObjectConfigData.jcell_instance 'jnone)
(define (TransformInfoObjectConfigData.jstatic_instance)
  (when (eq? TransformInfoObjectConfigData.jcell_instance 'jnone) (set! TransformInfoObjectConfigData.jcell_instance (TransformInfoObjectConfigData.jnew_0)))
  TransformInfoObjectConfigData.jcell_instance)
(define (TransformInfoObjectConfigData.jsetstatic_instance value) (set! TransformInfoObjectConfigData.jcell_instance value))

(define (TransformInfoObjectConfigData.jinit_0 this)
    (set-field! f_NAME this "OBJECTCONFIG_NAME")
    (set-field! f_VARKEY this "$")
    (set-field! f_UNCRYPTED_EXTENSION this (JR.get-field f_UNCRYPTED_EXTENSION (CommonDataFileStrings.jm_getInstance_0)))
    (set-field! f_ENCRYPTED_EXTENSION this (JR.get-field f_ENCRYPTED_EXTENSION (CommonDataFileStrings.jm_getInstance_0)))
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoObjectConfigData.jnew_0)
  (define this (new TransformInfoObjectConfigData% [jclass "TransformInfoObjectConfigData"]))
  (TransformInfoObjectConfigData.jinit_0 this)
  this)

(define (TransformInfoObjectConfigData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoObjectConfigData.jstatic_instance)))))



