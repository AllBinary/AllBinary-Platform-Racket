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
;; package org.allbinary.logic.communication.ftp.configuration

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define FtpConfigurationInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationInterface")
    (define/public (jm_getServer_0)
      (raise (JR.newException "AbstractMethodError" "getServer")))
    (define/public (jm_getPath_0)
      (raise (JR.newException "AbstractMethodError" "getPath")))
    (define/public (jm_getUserName_0)
      (raise (JR.newException "AbstractMethodError" "getUserName")))
    (define/public (jm_getPassword_0)
      (raise (JR.newException "AbstractMethodError" "getPassword")))
    (define/public (jm_setServer_1 _value)
      (raise (JR.newException "AbstractMethodError" "setServer")))
    (define/public (jm_setPath_1 _value)
      (raise (JR.newException "AbstractMethodError" "setPath")))
    (define/public (jm_setUserName_1 _value)
      (raise (JR.newException "AbstractMethodError" "setUserName")))
    (define/public (jm_setPassword_1 _value)
      (raise (JR.newException "AbstractMethodError" "setPassword")))))
(define (FtpConfigurationInterface.jclassValue) FtpConfigurationInterface%)
(JR.registerType "FtpConfigurationInterface" FtpConfigurationInterface%)

(define (FtpConfigurationInterface.jinit_0 this)
  (void))
(define (FtpConfigurationInterface.jnew_0)
  (define this (new FtpConfigurationInterface% [jclass "FtpConfigurationInterface"]))
  (FtpConfigurationInterface.jinit_0 this)
  this)



