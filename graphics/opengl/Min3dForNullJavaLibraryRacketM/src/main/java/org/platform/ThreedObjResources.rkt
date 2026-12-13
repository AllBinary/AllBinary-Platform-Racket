#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.platform

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt")
(lazy-require ["../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define ThreedObjResources%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.platform.ThreedObjResources")
    (field [f_hashtable JR.null])
    (define/public (jm_get_1 _resourceName)
    (let ([_resourceName2 JR.null])
      (let/ec jreturn
        (set! _resourceName2 (JR.send (JR.get-field f_hashtable this) jm_get_1 _resourceName))
        (when (not (JR.null? _resourceName2))
            (begin
            (jreturn _resourceName2)))
        (jreturn _resourceName))))))
(define (ThreedObjResources.jclassValue) ThreedObjResources%)
(JR.registerType "ThreedObjResources" ThreedObjResources%)

(define ThreedObjResources.jcell_instance 'jnone)
(define (ThreedObjResources.jstatic_instance)
  (when (eq? ThreedObjResources.jcell_instance 'jnone) (set! ThreedObjResources.jcell_instance (ThreedObjResources.jnew_0)))
  ThreedObjResources.jcell_instance)
(define (ThreedObjResources.jsetstatic_instance value) (set! ThreedObjResources.jcell_instance value))

(define (ThreedObjResources.jinit_0 this)
    (set-field! f_hashtable this (JR.send (StdUtil.jm_getInstance_0) jm_createHashtable_0))
  (void))
(define (ThreedObjResources.jnew_0)
  (define this (new ThreedObjResources% [jclass "ThreedObjResources"]))
  (ThreedObjResources.jinit_0 this)
  this)

(define (ThreedObjResources.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ThreedObjResources.jstatic_instance)))))



