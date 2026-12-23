#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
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
;; package org.allbinary.data.tables.generator

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./IdGeneratorEntity.rkt" (IdGeneratorEntity.jnew_0)])
(provide (all-defined-out))

(define IdGeneratorEntityFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.generator.IdGeneratorEntityFactory")))
(define (IdGeneratorEntityFactory.jclassValue) IdGeneratorEntityFactory%)
(JR.registerType "IdGeneratorEntityFactory" IdGeneratorEntityFactory%)

(define (IdGeneratorEntityFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (IdGeneratorEntityFactory.jnew_0)
  (define this (new IdGeneratorEntityFactory% [jclass "IdGeneratorEntityFactory"]))
  (IdGeneratorEntityFactory.jinit_0 this)
  this)

(define (IdGeneratorEntityFactory.jm_getInstance_0)
    (let ([_logUtil JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _logUtil (LogUtil.jm_getInstance_0))
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send _logUtil jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) "ServerLicenseRequestEntityFactory" (JR.get-field f_GET_INSTANCE _commonStrings) _e)
            (jreturn JR.null)))])
            (jreturn (IdGeneratorEntity.jnew_0))))))



