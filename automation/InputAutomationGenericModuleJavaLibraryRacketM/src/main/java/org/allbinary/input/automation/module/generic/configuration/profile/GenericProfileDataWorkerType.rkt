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
;; package org.allbinary.input.automation.module.generic.configuration.profile

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "./GenericProfileDataWorkerTypeInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/DomNodeHelper.rkt" (DomNodeHelper.jm_getTextNodeValue_1)])
(lazy-require ["../../../../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createTextNode_3)])
(lazy-require ["../../../../../../../../org/allbinary/input/media/image/InputImageType.rkt" (InputImageType.jstatic_CAPTURE InputImageType.jstatic_COMPARISON InputImageType.jstatic_MOTION)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./SavedCaptureGenericProfileDataWorkerType.rkt" (SavedCaptureGenericProfileDataWorkerType.jstatic_SAVED_CAPTURE)])
(lazy-require ["./GenericProfileDataWorkerData.rkt" (GenericProfileDataWorkerData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "./GenericProfileDataWorkerTypeInterface.rkt"))

(define GenericProfileDataWorkerType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType")
    (field [f_name JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_toXmlNode_1 _document)
    (let ([_node JR.null])
      (let/ec jreturn
        (set! _node (ModDomHelper.jm_createTextNode_3 _document (GenericProfileDataWorkerData.jstatic_NAME) (JR.get-field f_name this)))
        (jreturn _node))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.concat "GenericProfileDataWorkerType: " (JR.send this jm_getName_0))))))))
(define (GenericProfileDataWorkerType.jclassValue) GenericProfileDataWorkerType%)
(JR.registerType "GenericProfileDataWorkerType" GenericProfileDataWorkerType%)

(define GenericProfileDataWorkerType.jcell_hashMap 'jnone)
(define (GenericProfileDataWorkerType.jstatic_hashMap)
  (when (eq? GenericProfileDataWorkerType.jcell_hashMap 'jnone) (set! GenericProfileDataWorkerType.jcell_hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0)))
  GenericProfileDataWorkerType.jcell_hashMap)
(define (GenericProfileDataWorkerType.jsetstatic_hashMap value) (set! GenericProfileDataWorkerType.jcell_hashMap value))

(define GenericProfileDataWorkerType.jcell_SAVED_CAPTURE 'jnone)
(define (GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE)
  (when (eq? GenericProfileDataWorkerType.jcell_SAVED_CAPTURE 'jnone) (set! GenericProfileDataWorkerType.jcell_SAVED_CAPTURE (SavedCaptureGenericProfileDataWorkerType.jstatic_SAVED_CAPTURE)))
  GenericProfileDataWorkerType.jcell_SAVED_CAPTURE)
(define (GenericProfileDataWorkerType.jsetstatic_SAVED_CAPTURE value) (set! GenericProfileDataWorkerType.jcell_SAVED_CAPTURE value))

(define GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE 'jnone)
(define (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE)
  (when (eq? GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE 'jnone) (set! GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE (GenericProfileDataWorkerType.jnew_1 (JR.concat "Screen " (JR.send (InputImageType.jstatic_CAPTURE) jm_getName_0)))))
  GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE)
(define (GenericProfileDataWorkerType.jsetstatic_SCREEN_CAPTURE value) (set! GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE value))

(define GenericProfileDataWorkerType.jcell_COMPARISON 'jnone)
(define (GenericProfileDataWorkerType.jstatic_COMPARISON)
  (when (eq? GenericProfileDataWorkerType.jcell_COMPARISON 'jnone) (set! GenericProfileDataWorkerType.jcell_COMPARISON (GenericProfileDataWorkerType.jnew_1 (JR.send (InputImageType.jstatic_COMPARISON) jm_getName_0))))
  GenericProfileDataWorkerType.jcell_COMPARISON)
(define (GenericProfileDataWorkerType.jsetstatic_COMPARISON value) (set! GenericProfileDataWorkerType.jcell_COMPARISON value))

(define GenericProfileDataWorkerType.jcell_MOTION 'jnone)
(define (GenericProfileDataWorkerType.jstatic_MOTION)
  (when (eq? GenericProfileDataWorkerType.jcell_MOTION 'jnone) (set! GenericProfileDataWorkerType.jcell_MOTION (GenericProfileDataWorkerType.jnew_1 (JR.send (InputImageType.jstatic_MOTION) jm_getName_0))))
  GenericProfileDataWorkerType.jcell_MOTION)
(define (GenericProfileDataWorkerType.jsetstatic_MOTION value) (set! GenericProfileDataWorkerType.jcell_MOTION value))

(define (GenericProfileDataWorkerType.jinit_1 this _name)
    
    (let ()
      (let/ec jreturn
        (JR.send this jm_setName_1 _name)
        (JR.send (GenericProfileDataWorkerType.jstatic_hashMap) jm_put_2 (JR.send this jm_getName_0) this))))
(define (GenericProfileDataWorkerType.jnew_1 _name)
  (define this (new GenericProfileDataWorkerType% [jclass "GenericProfileDataWorkerType"]))
  (GenericProfileDataWorkerType.jinit_1 this _name)
  this)

(define (GenericProfileDataWorkerType.jm_getInstance_1 _node)
    (let ([_name JR.null])
      (let/ec jreturn
        (set! _name (DomNodeHelper.jm_getTextNodeValue_1 _node))
        (jreturn (JR.send (GenericProfileDataWorkerType.jstatic_hashMap) jm_get_1 _name)))))



