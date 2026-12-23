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
;; package org.allbinary.logic.system.hardware

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./NoHardware.rkt" (NoHardware.jm_getInstance_0)])
(lazy-require ["./HardwareFactory.rkt" (HardwareFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define SystemHardwareFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.SystemHardwareFactory")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_hardwareInterface JR.null])
    (define/public (jm_getInstance_1 _operatingSystemInterface)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this)) _e)))])
            (when (eq? (JR.get-field f_hardwareInterface this) (NoHardware.jm_getInstance_0))
                (begin
                (JR.set-field! f_hardwareInterface this (JR.send (HardwareFactory.jm_getInstance_0) jm_getInstance_1 _operatingSystemInterface))))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Found Hardware" this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))
        (jreturn (JR.get-field f_hardwareInterface this)))))))
(define (SystemHardwareFactory.jclassValue) SystemHardwareFactory%)
(JR.registerType "SystemHardwareFactory" SystemHardwareFactory%)

(define SystemHardwareFactory.jcell_instance 'jnone)
(define (SystemHardwareFactory.jstatic_instance)
  (when (eq? SystemHardwareFactory.jcell_instance 'jnone) (set! SystemHardwareFactory.jcell_instance (SystemHardwareFactory.jnew_0)))
  SystemHardwareFactory.jcell_instance)
(define (SystemHardwareFactory.jsetstatic_instance value) (set! SystemHardwareFactory.jcell_instance value))

(define (SystemHardwareFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_hardwareInterface this (NoHardware.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (SystemHardwareFactory.jnew_0)
  (define this (new SystemHardwareFactory% [jclass "SystemHardwareFactory"]))
  (SystemHardwareFactory.jinit_0 this)
  this)

(define (SystemHardwareFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SystemHardwareFactory.jstatic_instance)))))

(define (SystemHardwareFactory.jm_static_toString_0)
    (let ([_systemHardwareFactory JR.null][_osBuffer JR.null])
      (let/ec jreturn
        (set! _systemHardwareFactory (SystemHardwareFactory.jm_getInstance_0))
        (set! _osBuffer (StringMaker.jnew_0))
        (JR.send _osBuffer jm_append_1 "Hardware Info: \n")
        (if (not (JR.null? (JR.get-field f_hardwareInterface _systemHardwareFactory)))
            (begin
            (JR.send _osBuffer jm_append_1 (JR.toString (JR.get-field f_hardwareInterface _systemHardwareFactory))))
            (begin
            (JR.send _osBuffer jm_append_1 (JR.get-field f_NULL_STRING (StringUtil.jm_getInstance_0)))))
        (jreturn (JR.send _osBuffer jm_toString_0)))))



