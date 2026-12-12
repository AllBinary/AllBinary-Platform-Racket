#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
(lazy-require ["./LogConfigType.rkt" (LogConfigType.jnew_2)])
(lazy-require ["./LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define LogConfigTypeFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory")
    (field [f_NO_DESCRIPTION JR.null])
    (field [f_OS JR.null])
    (field [f_FACTORYERROR JR.null])))
(define (LogConfigTypeFactory.jclassValue) LogConfigTypeFactory%)
(JR.registerType "LogConfigTypeFactory" LogConfigTypeFactory%)

(define LogConfigTypeFactory.jcell_instance 'jnone)
(define (LogConfigTypeFactory.jstatic_instance)
  (when (eq? LogConfigTypeFactory.jcell_instance 'jnone) (set! LogConfigTypeFactory.jcell_instance (LogConfigTypeFactory.jnew_0)))
  LogConfigTypeFactory.jcell_instance)
(define (LogConfigTypeFactory.jsetstatic_instance value) (set! LogConfigTypeFactory.jcell_instance value))

(define (LogConfigTypeFactory.jinit_0 this)
    (JR.set-field! f_NO_DESCRIPTION this "No Description")
    (JR.set-field! f_OS this (LogConfigType.jnew_2 "Operating System" (JR.get-field f_NO_DESCRIPTION this)))
    (JR.set-field! f_FACTORYERROR this (LogConfigType.jnew_2 "Factory Error" (JR.get-field f_NO_DESCRIPTION this)))
    (let ()
      (let/ec jreturn
        (JR.send (LogConfigTypes.jstatic_LOGGING) jm_add_1 (JR.get-field f_OS this))
        (JR.send (LogConfigTypes.jstatic_LOGGING) jm_add_1 (JR.get-field f_FACTORYERROR this)))))
(define (LogConfigTypeFactory.jnew_0)
  (define this (new LogConfigTypeFactory% [jclass "LogConfigTypeFactory"]))
  (LogConfigTypeFactory.jinit_0 this)
  this)

(define (LogConfigTypeFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LogConfigTypeFactory.jstatic_instance)))))



