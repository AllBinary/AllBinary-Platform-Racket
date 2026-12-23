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

(define TransformInfoData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoData")
    (field [f_PARENT JR.null])
    (field [f_MAPPED JR.null])
    (field [f_NAME JR.null])
    (field [f_DESCRIPTION JR.null])
    (field [f_CATEGORY JR.null])
    (field [f_OBJECTFILENAME JR.null])
    (field [f_OBJECT JR.null])
    (field [f_OBJECTCONFIGFILENAME JR.null])
    (field [f_OBJECTCONFIG JR.null])
    (field [f_TEMPLATEFILENAME JR.null])
    (field [f_TEMPLATE JR.null])
    (field [f_DATAFILENAME JR.null])
    (field [f_DATA JR.null])
    (field [f_LABEL JR.null])
    (field [f_OWNER JR.null])
    (field [f_PARTIAL JR.null])))
(define (TransformInfoData.jclassValue) TransformInfoData%)
(JR.registerType "TransformInfoData" TransformInfoData%)

(define TransformInfoData.jcell_instance 'jnone)
(define (TransformInfoData.jstatic_instance)
  (when (eq? TransformInfoData.jcell_instance 'jnone) (set! TransformInfoData.jcell_instance (TransformInfoData.jnew_0)))
  TransformInfoData.jcell_instance)
(define (TransformInfoData.jsetstatic_instance value) (set! TransformInfoData.jcell_instance value))

(define (TransformInfoData.jinit_0 this)
    (set-field! f_PARENT this "TRANSFORM_INFO_PARENT")
    (set-field! f_MAPPED this "TRANSFORM_INFO_MAPPED")
    (set-field! f_NAME this "TRANSFORM_INFO_NAME")
    (set-field! f_DESCRIPTION this "TRANSFORM_INFO_DESCRIPTION")
    (set-field! f_CATEGORY this "TRANSFORM_INFO_CATEGORY")
    (set-field! f_OBJECTFILENAME this "TRANSFORM_INFO_OBJECTFILENAME")
    (set-field! f_OBJECT this "TRANSFORM_INFO_OBJECT")
    (set-field! f_OBJECTCONFIGFILENAME this "TRANSFORM_INFO_OBJECTCONFIGFILENAME")
    (set-field! f_OBJECTCONFIG this "TRANSFORM_INFO_OBJECTCONFIG")
    (set-field! f_TEMPLATEFILENAME this "TRANSFORM_INFO_TEMPLATEFILENAME")
    (set-field! f_TEMPLATE this "TRANSFORM_INFO_TEMPLATE")
    (set-field! f_DATAFILENAME this "TRANSFORM_INFO_DATAFILENAME")
    (set-field! f_DATA this "TRANSFORM_INFO_DATA")
    (set-field! f_LABEL this "TRANSFORM_INFO_LABEL")
    (set-field! f_OWNER this (JR.concat "OWNER_" (JR.get-field f_NAME this)))
    (set-field! f_PARTIAL this (JR.concat "PARTIAL_" (JR.get-field f_NAME this)))
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoData.jnew_0)
  (define this (new TransformInfoData% [jclass "TransformInfoData"]))
  (TransformInfoData.jinit_0 this)
  this)

(define (TransformInfoData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoData.jstatic_instance)))))



