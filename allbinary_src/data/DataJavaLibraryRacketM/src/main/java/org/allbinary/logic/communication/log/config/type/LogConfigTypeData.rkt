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
(provide (all-defined-out))

(define LogConfigTypeData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.type.LogConfigTypeData")
    (field [f_NAME JR.null])
    (field [f_DESCRIPTION JR.null])))
(define (LogConfigTypeData.jclassValue) LogConfigTypeData%)
(JR.registerType "LogConfigTypeData" LogConfigTypeData%)

(define LogConfigTypeData.jcell_instance 'jnone)
(define (LogConfigTypeData.jstatic_instance)
  (when (eq? LogConfigTypeData.jcell_instance 'jnone) (set! LogConfigTypeData.jcell_instance (LogConfigTypeData.jnew_0)))
  LogConfigTypeData.jcell_instance)
(define (LogConfigTypeData.jsetstatic_instance value) (set! LogConfigTypeData.jcell_instance value))

(define (LogConfigTypeData.jinit_0 this)
    (set-field! f_NAME this "LOG_CONFIG_TYPE_NAME")
    (set-field! f_DESCRIPTION this "LOG_CONFIG_TYPE_DESCRIPTION")
    (let ()
      (let/ec jreturn (void))))
(define (LogConfigTypeData.jnew_0)
  (define this (new LogConfigTypeData% [jclass "LogConfigTypeData"]))
  (LogConfigTypeData.jinit_0 this)
  this)

(define (LogConfigTypeData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LogConfigTypeData.jstatic_instance)))))



