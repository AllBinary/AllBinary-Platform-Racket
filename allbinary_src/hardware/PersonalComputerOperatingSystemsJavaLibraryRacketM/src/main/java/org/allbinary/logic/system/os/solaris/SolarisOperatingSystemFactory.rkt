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
;; package org.allbinary.logic.system.os.solaris

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../../../org/allbinary/logic/system/os/NoOperatingSystem.rkt" (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM)])
(lazy-require ["../../../../../../org/allbinary/logic/system/os/OperatingSystems.rkt" (OperatingSystems.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/os/SystemProperties.rkt" (SystemProperties.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./SolarisOS.rkt" (SolarisOS.jnew_0)])
(provide (all-defined-out))

(define SolarisOperatingSystemFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.os.solaris.SolarisOperatingSystemFactory")
    (field [f_logUtil JR.null])
    (define/public (jm_getOperatingSystemInstance_0)
    (let ([_operatingSystems JR.null][_osName JR.null][_operatingSystemInterface JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _commonStrings (CommonStrings.jm_getInstance_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))
            (jreturn (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM))))])
            (set! _operatingSystems (OperatingSystems.jm_getInstance_0))
            (set! _osName (JR.send (SystemProperties.jm_getInstance_0) jm_getName_0))
            (set! _operatingSystemInterface JR.null)
            (if (eq? (JR.compareTo _osName (JR.get-field f_SOLARIS _operatingSystems)) 0)
                (begin
                (set! _operatingSystemInterface (SolarisOS.jnew_0)))
                (begin
                (if (JR.send _operatingSystems jm_isUnknownSpecificOSAllowed_0)
                    (begin
                    (set! _operatingSystemInterface (SolarisOS.jnew_0)))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "Specific Solaris OS Not Supported: " _osName)))))))
            (jreturn _operatingSystemInterface)))))))
(define (SolarisOperatingSystemFactory.jclassValue) SolarisOperatingSystemFactory%)
(JR.registerType "SolarisOperatingSystemFactory" SolarisOperatingSystemFactory%)

(define SolarisOperatingSystemFactory.jcell_instance 'jnone)
(define (SolarisOperatingSystemFactory.jstatic_instance)
  (when (eq? SolarisOperatingSystemFactory.jcell_instance 'jnone) (set! SolarisOperatingSystemFactory.jcell_instance (SolarisOperatingSystemFactory.jnew_0)))
  SolarisOperatingSystemFactory.jcell_instance)
(define (SolarisOperatingSystemFactory.jsetstatic_instance value) (set! SolarisOperatingSystemFactory.jcell_instance value))

(define (SolarisOperatingSystemFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (SolarisOperatingSystemFactory.jnew_0)
  (define this (new SolarisOperatingSystemFactory% [jclass "SolarisOperatingSystemFactory"]))
  (SolarisOperatingSystemFactory.jinit_0 this)
  this)

(define (SolarisOperatingSystemFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SolarisOperatingSystemFactory.jstatic_instance)))))



