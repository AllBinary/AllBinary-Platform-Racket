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
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./NoOperatingSystem.rkt" (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM)])
(provide (all-defined-out))

(define OperatingSystemFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.os.OperatingSystemFactory")
    (field [f_logUtil JR.null])
    (field [f_genericOperatingSystem JR.null])
    (define/public (jm_getOperatingSystemInstance_0)
    (let ([_commonStrings JR.null][_osString JR.null])
      (let/ec jreturn
        (set! _commonStrings (CommonStrings.jm_getInstance_0))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))])
            (set! _osString (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 "OperatingSystem Info: ") jm_append_1 (JR.send (JR.get-field f_genericOperatingSystem this) jm_toString_0)) jm_toString_0))
            (JR.println _osString)
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 _osString this (JR.get-field f_GET_INSTANCE _commonStrings)))
        (jreturn (JR.get-field f_genericOperatingSystem this)))))))
(define (OperatingSystemFactory.jclassValue) OperatingSystemFactory%)
(JR.registerType "OperatingSystemFactory" OperatingSystemFactory%)

(define OperatingSystemFactory.jcell_instance 'jnone)
(define (OperatingSystemFactory.jstatic_instance)
  (when (eq? OperatingSystemFactory.jcell_instance 'jnone) (set! OperatingSystemFactory.jcell_instance (OperatingSystemFactory.jnew_0)))
  OperatingSystemFactory.jcell_instance)
(define (OperatingSystemFactory.jsetstatic_instance value) (set! OperatingSystemFactory.jcell_instance value))

(define (OperatingSystemFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_genericOperatingSystem this (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM))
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



