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
;; package org.allbinary.business.context.configuration

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/data/tables/TableMappingInterface.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./ContextConfigurationData.rkt" (ContextConfigurationData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define ContextConfigurationTableMapping%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.context.configuration.ContextConfigurationTableMapping")
    (field [f_contextConfigurationInterface JR.null])
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (jreturn _hashMap))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NAME (ContextConfigurationData.jm_getInstance_0))))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (jreturn _vector))))))
(define (ContextConfigurationTableMapping.jclassValue) ContextConfigurationTableMapping%)
(JR.registerType "ContextConfigurationTableMapping" ContextConfigurationTableMapping%)

(define (ContextConfigurationTableMapping.jinit_1 this _contextConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_contextConfigurationInterface this _contextConfigurationInterface))))
(define (ContextConfigurationTableMapping.jnew_1 _contextConfigurationInterface)
  (define this (new ContextConfigurationTableMapping% [jclass "ContextConfigurationTableMapping"]))
  (ContextConfigurationTableMapping.jinit_1 this _contextConfigurationInterface)
  this)



