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

(define LogConfigTypesData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.type.LogConfigTypesData")
    (field [f_NAME JR.null])
    (field [f_DESCRIPTION JR.null])))
(define (LogConfigTypesData.jclassValue) LogConfigTypesData%)
(JR.registerType "LogConfigTypesData" LogConfigTypesData%)

(define LogConfigTypesData.jcell_instance 'jnone)
(define (LogConfigTypesData.jstatic_instance)
  (when (eq? LogConfigTypesData.jcell_instance 'jnone) (set! LogConfigTypesData.jcell_instance (LogConfigTypesData.jnew_0)))
  LogConfigTypesData.jcell_instance)
(define (LogConfigTypesData.jsetstatic_instance value) (set! LogConfigTypesData.jcell_instance value))

(define (LogConfigTypesData.jinit_0 this)
    (set-field! f_NAME this "LOG_CONFIG_TYPES_NAME")
    (set-field! f_DESCRIPTION this "LOG_CONFIG_TYPES_DESCRIPTION")
  (void))
(define (LogConfigTypesData.jnew_0)
  (define this (new LogConfigTypesData% [jclass "LogConfigTypesData"]))
  (LogConfigTypesData.jinit_0 this)
  this)

(define (LogConfigTypesData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LogConfigTypesData.jstatic_instance)))))



