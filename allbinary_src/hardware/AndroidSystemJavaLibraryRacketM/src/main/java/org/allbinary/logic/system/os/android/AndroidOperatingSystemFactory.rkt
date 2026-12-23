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
;; package org.allbinary.logic.system.os.android

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/os/NoOperatingSystem.rkt" (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM)])
(lazy-require ["../../../../../../org/allbinary/logic/system/os/OperatingSystems.rkt" (OperatingSystems.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/os/SystemProperties.rkt" (SystemProperties.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./AndroidOS.rkt" (AndroidOS.jnew_0)])
(provide (all-defined-out))

(define AndroidOperatingSystemFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory")
    (field [f_logUtil JR.null])
    (field [f_tsUtil JR.null])
    (define/public (jm_getOperatingSystemInstance_0)
    (let ([_GenericOperatingSystem JR.null][_systemProperties JR.null][_osName JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to get OperatingSystem returning NoOperatingSystem" this (JR.get-field f_GET_INSTANCE _commonStrings) _e)
            (jreturn (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM))))])
            (set! _GenericOperatingSystem JR.null)
            (set! _systemProperties (SystemProperties.jm_getInstance_0))
            (set! _osName (JR.send _systemProperties jm_getName_0))
            (if (= (JR.send (JR.get-field f_tsUtil this) jm_compareTo_2 _osName (JR.get-field f_ANDROID (OperatingSystems.jm_getInstance_0))) 0)
                (begin
                (set! _GenericOperatingSystem (AndroidOS.jnew_0)))
                (begin
                (if (JR.send (OperatingSystems.jm_getInstance_0) jm_isUnknownSpecificOSAllowed_0)
                    (begin
                    (set! _GenericOperatingSystem (AndroidOS.jnew_0)))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "Specific Android OS Not Supported: " _osName)))))))
            (jreturn _GenericOperatingSystem)))))))
(define (AndroidOperatingSystemFactory.jclassValue) AndroidOperatingSystemFactory%)
(JR.registerType "AndroidOperatingSystemFactory" AndroidOperatingSystemFactory%)

(define AndroidOperatingSystemFactory.jcell_instance 'jnone)
(define (AndroidOperatingSystemFactory.jstatic_instance)
  (when (eq? AndroidOperatingSystemFactory.jcell_instance 'jnone) (set! AndroidOperatingSystemFactory.jcell_instance (AndroidOperatingSystemFactory.jnew_0)))
  AndroidOperatingSystemFactory.jcell_instance)
(define (AndroidOperatingSystemFactory.jsetstatic_instance value) (set! AndroidOperatingSystemFactory.jcell_instance value))

(define (AndroidOperatingSystemFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tsUtil this (TsUtil.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (AndroidOperatingSystemFactory.jnew_0)
  (define this (new AndroidOperatingSystemFactory% [jclass "AndroidOperatingSystemFactory"]))
  (AndroidOperatingSystemFactory.jinit_0 this)
  this)

(define (AndroidOperatingSystemFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AndroidOperatingSystemFactory.jstatic_instance)))))



