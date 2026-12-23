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
;; package org.allbinary.logic.communication.log

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(provide (all-defined-out))

(define LogData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.log.LogData")
    (field [f_MAX 0])
    (field [f_extension JR.null])
    (field [f_backupFileExt JR.null])
    (field [f_ALLBINARY JR.null])
    (field [f_NAME JR.null])
    (field [f_DESCRIPTION JR.null])))
(define (LogData.jclassValue) LogData%)
(JR.registerType "LogData" LogData%)

(define (LogData.jinit_0 this)
    (set-field! f_MAX this 5000000)
    (set-field! f_extension this "log")
    (set-field! f_backupFileExt this (JR.concat (JR.concat (JR.concat (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)) "bak") (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0))) "txt"))
    (set-field! f_ALLBINARY this "allbinary")
    (set-field! f_NAME this "LOG_NAME")
    (set-field! f_DESCRIPTION this "LOG_DESCRIPTION")
  (void))
(define (LogData.jnew_0)
  (define this (new LogData% [jclass "LogData"]))
  (LogData.jinit_0 this)
  this)



