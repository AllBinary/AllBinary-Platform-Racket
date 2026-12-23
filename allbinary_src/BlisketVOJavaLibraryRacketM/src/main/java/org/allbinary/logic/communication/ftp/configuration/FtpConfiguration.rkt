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
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "./FtpConfigurationInterface.rkt")
(lazy-require ["./FtpConfigurationData.rkt" (FtpConfigurationData.jstatic_SERVER FtpConfigurationData.jstatic_PATH FtpConfigurationData.jstatic_USERNAME FtpConfigurationData.jstatic_PASSWORD)])
(provide (all-defined-out))
(provide (all-from-out "./FtpConfigurationInterface.rkt"))

(define FtpConfiguration%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.ftp.configuration.FtpConfiguration")
    (field [f_ftpServer JR.null])
    (field [f_ftpPath JR.null])
    (field [f_ftpUserName JR.null])
    (field [f_ftpPassword JR.null])
    (define/public (jm_getServer_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftpServer this)))))
    (define/public (jm_getPath_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftpPath this)))))
    (define/public (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftpUserName this)))))
    (define/public (jm_getPassword_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_ftpPassword this)))))
    (define/public (jm_setServer_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftpServer this _value))))
    (define/public (jm_setPath_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftpPath this _value))))
    (define/public (jm_setUserName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftpUserName this _value))))
    (define/public (jm_setPassword_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftpPassword this _value))))))
(define (FtpConfiguration.jclassValue) FtpConfiguration%)
(JR.registerType "FtpConfiguration" FtpConfiguration%)

(define (FtpConfiguration.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (FtpConfiguration.jnew_0)
  (define this (new FtpConfiguration% [jclass "FtpConfiguration"]))
  (FtpConfiguration.jinit_0 this)
  this)

(define (FtpConfiguration.jinit_1 this _hashMap)
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftpServer this (JR.send _hashMap jm_get_1 (FtpConfigurationData.jstatic_SERVER)))
        (JR.set-field! f_ftpPath this (JR.send _hashMap jm_get_1 (FtpConfigurationData.jstatic_PATH)))
        (JR.set-field! f_ftpUserName this (JR.send _hashMap jm_get_1 (FtpConfigurationData.jstatic_USERNAME)))
        (JR.set-field! f_ftpPassword this (JR.send _hashMap jm_get_1 (FtpConfigurationData.jstatic_PASSWORD))))))
(define (FtpConfiguration.jnew_1 _hashMap)
  (define this (new FtpConfiguration% [jclass "FtpConfiguration"]))
  (FtpConfiguration.jinit_1 this _hashMap)
  this)



