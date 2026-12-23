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
;; package org.allbinary.logic.communication.log.config

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LogConfigData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.LogConfigData")
    (field [f_NAME JR.null])
    (field [f_DESCRIPTION JR.null])
    (field [f_FILE JR.null])))
(define (LogConfigData.jclassValue) LogConfigData%)
(JR.registerType "LogConfigData" LogConfigData%)

(define LogConfigData.jcell_instance 'jnone)
(define (LogConfigData.jstatic_instance)
  (when (eq? LogConfigData.jcell_instance 'jnone) (set! LogConfigData.jcell_instance (LogConfigData.jnew_0)))
  LogConfigData.jcell_instance)
(define (LogConfigData.jsetstatic_instance value) (set! LogConfigData.jcell_instance value))

(define (LogConfigData.jinit_0 this)
    (set-field! f_NAME this "LOG_CONFIG_NAME")
    (set-field! f_DESCRIPTION this "LOG_CONFIG_DESCRIPTION")
    (set-field! f_FILE this "LOG_CONFIG_FILE")
    (let ()
      (let/ec jreturn (void))))
(define (LogConfigData.jnew_0)
  (define this (new LogConfigData% [jclass "LogConfigData"]))
  (LogConfigData.jinit_0 this)
  this)

(define (LogConfigData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LogConfigData.jstatic_instance)))))



