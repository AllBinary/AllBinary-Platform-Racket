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

(define TransformInfosData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfosData")
    (field [f_NAME JR.null])
    (field [f_GROUP JR.null])
    (field [f_ALL JR.null])
    (field [f_PREVIEW JR.null])
    (field [f_SMALL_PREVIEW JR.null])))
(define (TransformInfosData.jclassValue) TransformInfosData%)
(JR.registerType "TransformInfosData" TransformInfosData%)

(define TransformInfosData.jcell_instance 'jnone)
(define (TransformInfosData.jstatic_instance)
  (when (eq? TransformInfosData.jcell_instance 'jnone) (set! TransformInfosData.jcell_instance (TransformInfosData.jnew_0)))
  TransformInfosData.jcell_instance)
(define (TransformInfosData.jsetstatic_instance value) (set! TransformInfosData.jcell_instance value))

(define (TransformInfosData.jinit_0 this)
    (set-field! f_NAME this "TRANSFORM_INFOS_NAME")
    (set-field! f_GROUP this "TRANSFORM_INFOS_GROUP")
    (set-field! f_ALL this "TRANSFORM_INFOS_ALL")
    (set-field! f_PREVIEW this "TRANSFORM_INFOS_PREVIEW")
    (set-field! f_SMALL_PREVIEW this "TRANSFORM_INFOS_SMALL_PREVIEW")
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfosData.jnew_0)
  (define this (new TransformInfosData% [jclass "TransformInfosData"]))
  (TransformInfosData.jinit_0 this)
  this)

(define (TransformInfosData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfosData.jstatic_instance)))))



