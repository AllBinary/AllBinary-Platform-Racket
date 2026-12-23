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
;; package org.allbinary.logic.system.os

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/System.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogFactory.rkt" (LogFactory.jm_getInstanceF_3)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/os/linux/LinuxOperatingSystemFactory.rkt" (LinuxOperatingSystemFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/os/solaris/SolarisOperatingSystemFactory.rkt" (SolarisOperatingSystemFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/os/windows/WindowsOperatingSystemFactory.rkt" (WindowsOperatingSystemFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./NoOperatingSystem.rkt" (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM)])
(lazy-require ["./OperatingSystems.rkt" (OperatingSystems.jm_getInstance_0)])
(lazy-require ["./SystemProperties.rkt" (SystemProperties.jm_getInstance_0)])
(provide (all-defined-out))

(define OperatingSystemFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.os.OperatingSystemFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_genericOperatingSystem JR.null])
    (field [f_hasDetected #f])
    (define/public (jm_getOperatingSystemInstance_0)
    (let ([_operatingSystems JR.null][_systemProperties JR.null][_osName JR.null][_osArch JR.null][_osVersion JR.null][_log JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)) _e)))
            (jreturn (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM))))])
            (set! _operatingSystems (OperatingSystems.jm_getInstance_0))
            (set! _systemProperties (SystemProperties.jm_getInstance_0))
            (set! _osName (JR.send _systemProperties jm_getName_0))
            (set! _osArch (JR.send _systemProperties jm_getArch_0))
            (set! _osVersion (JR.send _systemProperties jm_getVersion_0))
            (when (not (JR.get-field f_hasDetected this))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "osName: " _osName) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))
                (JR.set-field! f_hasDetected this #t)
                (if (>= (JR.indexOf _osName (JR.get-field f_LINUX _operatingSystems)) 0)
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Found a Linux OS" this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))))
                    (JR.set-field! f_genericOperatingSystem this (JR.send (LinuxOperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0)))
                    (if (>= (JR.indexOf _osName (JR.get-field f_WINDOWS _operatingSystems)) 0)
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Found a Windows OS" this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))))
                    (JR.set-field! f_genericOperatingSystem this (JR.send (WindowsOperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0)))
                    (if (>= (JR.indexOf _osName (JR.get-field f_SOLARIS _operatingSystems)) 0)
                    (begin
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_FACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Found a Solaris OS" this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this)))))
                    (JR.set-field! f_genericOperatingSystem this (JR.send (SolarisOperatingSystemFactory.jm_getInstance_0) jm_getOperatingSystemInstance_0)))
                    (begin
                    (raise (JR.newException "Exception" (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "OS Not Supported: ") jm_append_1 _osName) jm_toString_0)))))))
                (set! _log (LogFactory.jm_getInstanceF_3 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "OperatingSystem Info: ") jm_append_1 (JR.send (StringUtil.jm_getInstance_0) jm_toString_1 (JR.get-field f_genericOperatingSystem this))) jm_toString_0) this (JR.get-field f_GET_INSTANCE (JR.get-field f_commonStrings this))))
                (JR.println (JR.send _log jm_toString_0))
                (JR.send (JR.get-field f_logUtil this) jm_putL_1 _log)))
            (jreturn (JR.get-field f_genericOperatingSystem this))))))))
(define (OperatingSystemFactory.jclassValue) OperatingSystemFactory%)
(JR.registerType "OperatingSystemFactory" OperatingSystemFactory%)

(define OperatingSystemFactory.jcell_instance 'jnone)
(define (OperatingSystemFactory.jstatic_instance)
  (when (eq? OperatingSystemFactory.jcell_instance 'jnone) (set! OperatingSystemFactory.jcell_instance (OperatingSystemFactory.jnew_0)))
  OperatingSystemFactory.jcell_instance)
(define (OperatingSystemFactory.jsetstatic_instance value) (set! OperatingSystemFactory.jcell_instance value))

(define (OperatingSystemFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_genericOperatingSystem this (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM))
    (set-field! f_hasDetected this #f)
    (let ()
      (let/ec jreturn (void))))
(define (OperatingSystemFactory.jnew_0)
  (define this (new OperatingSystemFactory% [jclass "OperatingSystemFactory"]))
  (OperatingSystemFactory.jinit_0 this)
  this)

(define (OperatingSystemFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (OperatingSystemFactory.jstatic_instance)))))



