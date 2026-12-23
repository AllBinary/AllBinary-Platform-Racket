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
;; package org.allbinary.logic.communication.log.config.type

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define LogConfigType%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.type.LogConfigType")
    (field [f_logUtil JR.null])
    (field [f_name JR.null])
    (field [f_description JR.null])
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getDescription_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_description this)))))
    (define/public (jm_setName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _value))))
    (define/public (jm_setDescription_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_description this _value))))))
(define (LogConfigType.jclassValue) LogConfigType%)
(JR.registerType "LogConfigType" LogConfigType%)

(define LogConfigType.jcell_availableLogConfigTypes 'jnone)
(define (LogConfigType.jstatic_availableLogConfigTypes)
  (when (eq? LogConfigType.jcell_availableLogConfigTypes 'jnone) (set! LogConfigType.jcell_availableLogConfigTypes (BasicArrayListD.jnew_0)))
  LogConfigType.jcell_availableLogConfigTypes)
(define (LogConfigType.jsetstatic_availableLogConfigTypes value) (set! LogConfigType.jcell_availableLogConfigTypes value))

(define (LogConfigType.jinit_2 this _name _description)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_description this _description)
        (JR.send (LogConfigType.jstatic_availableLogConfigTypes) jm_add_1 this))))
(define (LogConfigType.jnew_2 _name _description)
  (define this (new LogConfigType% [jclass "LogConfigType"]))
  (LogConfigType.jinit_2 this _name _description)
  this)



