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
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "./TransformInfoFactoryInterface.rkt")
(lazy-require ["./TransformInfoHttpStore.rkt" (TransformInfoHttpStore.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoFactoryInterface.rkt"))

(define TransformInfoHttpStoreFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreFactory")
    (define/public (jm_getInstance_3 _databaseHashMap _propertiesHashMap _pageContext)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoHttpStore.jnew_3 _databaseHashMap _propertiesHashMap _pageContext)))))))
(define (TransformInfoHttpStoreFactory.jclassValue) TransformInfoHttpStoreFactory%)
(JR.registerType "TransformInfoHttpStoreFactory" TransformInfoHttpStoreFactory%)

(define TransformInfoHttpStoreFactory.jcell_instance 'jnone)
(define (TransformInfoHttpStoreFactory.jstatic_instance)
  (when (eq? TransformInfoHttpStoreFactory.jcell_instance 'jnone) (set! TransformInfoHttpStoreFactory.jcell_instance (TransformInfoHttpStoreFactory.jnew_0)))
  TransformInfoHttpStoreFactory.jcell_instance)
(define (TransformInfoHttpStoreFactory.jsetstatic_instance value) (set! TransformInfoHttpStoreFactory.jcell_instance value))

(define (TransformInfoHttpStoreFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (TransformInfoHttpStoreFactory.jnew_0)
  (define this (new TransformInfoHttpStoreFactory% [jclass "TransformInfoHttpStoreFactory"]))
  (TransformInfoHttpStoreFactory.jinit_0 this)
  this)

(define (TransformInfoHttpStoreFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TransformInfoHttpStoreFactory.jstatic_instance)))))



