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

(define LogConfigsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.config.LogConfigsData")
    (field [f_NAME JR.null])))
(define (LogConfigsData.jclassValue) LogConfigsData%)
(JR.registerType "LogConfigsData" LogConfigsData%)

(define LogConfigsData.jcell_instance 'jnone)
(define (LogConfigsData.jstatic_instance)
  (when (eq? LogConfigsData.jcell_instance 'jnone) (set! LogConfigsData.jcell_instance (LogConfigsData.jnew_0)))
  LogConfigsData.jcell_instance)
(define (LogConfigsData.jsetstatic_instance value) (set! LogConfigsData.jcell_instance value))

(define (LogConfigsData.jinit_0 this)
    (set-field! f_NAME this "LOG_CONFIGS_NAME")
  (void))
(define (LogConfigsData.jnew_0)
  (define this (new LogConfigsData% [jclass "LogConfigsData"]))
  (LogConfigsData.jinit_0 this)
  this)

(define (LogConfigsData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LogConfigsData.jstatic_instance)))))



