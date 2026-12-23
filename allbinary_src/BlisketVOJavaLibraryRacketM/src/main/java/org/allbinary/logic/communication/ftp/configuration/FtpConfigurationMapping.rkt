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
  "../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./FtpConfigurationData.rkt" (FtpConfigurationData.jstatic_SERVER FtpConfigurationData.jstatic_USERNAME FtpConfigurationData.jstatic_PASSWORD FtpConfigurationData.jstatic_PATH FtpConfigurationData.jstatic_NAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/data/tables/TableMappingInterface.rkt"))

(define FtpConfigurationMapping%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping")
    (field [f_ftpConfigurationInterface JR.null])
    (define/public (jm_toHashMap_0)
    (let ([_hashMap JR.null])
      (let/ec jreturn
        (set! _hashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _hashMap jm_put_2 (FtpConfigurationData.jstatic_SERVER) (JR.send (JR.get-field f_ftpConfigurationInterface this) jm_getServer_0))
        (JR.send _hashMap jm_put_2 (FtpConfigurationData.jstatic_USERNAME) (JR.send (JR.get-field f_ftpConfigurationInterface this) jm_getUserName_0))
        (JR.send _hashMap jm_put_2 (FtpConfigurationData.jstatic_PASSWORD) (JR.send (JR.get-field f_ftpConfigurationInterface this) jm_getPassword_0))
        (JR.send _hashMap jm_put_2 (FtpConfigurationData.jstatic_PATH) (JR.send (JR.get-field f_ftpConfigurationInterface this) jm_getPath_0))
        (jreturn _hashMap))))
    (define/public (jm_getKey_0)
    (let ()
      (let/ec jreturn
        (jreturn (FtpConfigurationData.jstatic_NAME)))))
    (define/public (jm_toVector_0)
    (let ([_vector JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 (JR.send (JR.get-field f_ftpConfigurationInterface this) jm_getServer_0))
        (JR.send _vector jm_add_1 (JR.send (JR.get-field f_ftpConfigurationInterface this) jm_getUserName_0))
        (JR.send _vector jm_add_1 (JR.send (JR.get-field f_ftpConfigurationInterface this) jm_getPassword_0))
        (JR.send _vector jm_add_1 (JR.send (JR.get-field f_ftpConfigurationInterface this) jm_getPath_0))
        (jreturn _vector))))))
(define (FtpConfigurationMapping.jclassValue) FtpConfigurationMapping%)
(JR.registerType "FtpConfigurationMapping" FtpConfigurationMapping%)

(define (FtpConfigurationMapping.jinit_1 this _ftpConfigurationInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_ftpConfigurationInterface this _ftpConfigurationInterface))))
(define (FtpConfigurationMapping.jnew_1 _ftpConfigurationInterface)
  (define this (new FtpConfigurationMapping% [jclass "FtpConfigurationMapping"]))
  (FtpConfigurationMapping.jinit_1 this _ftpConfigurationInterface)
  this)



