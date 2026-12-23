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
(lazy-require ["./NoHardware.rkt" (NoHardware.jm_getInstance_0)])
(provide (all-defined-out))

(define HardwareFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.HardwareFactory")
    (field [f_SINGLETON JR.null])
    (define/public (jm_getInstance_1 _os)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (raise _e)))])
            (jreturn (JR.get-field f_SINGLETON this))))))))
(define (HardwareFactory.jclassValue) HardwareFactory%)
(JR.registerType "HardwareFactory" HardwareFactory%)

(define HardwareFactory.jcell_instance 'jnone)
(define (HardwareFactory.jstatic_instance)
  (when (eq? HardwareFactory.jcell_instance 'jnone) (set! HardwareFactory.jcell_instance (HardwareFactory.jnew_0)))
  HardwareFactory.jcell_instance)
(define (HardwareFactory.jsetstatic_instance value) (set! HardwareFactory.jcell_instance value))

(define (HardwareFactory.jinit_0 this)
    (set-field! f_SINGLETON this (NoHardware.jm_getInstance_0))
    (let ()
      (let/ec jreturn (void))))
(define (HardwareFactory.jnew_0)
  (define this (new HardwareFactory% [jclass "HardwareFactory"]))
  (HardwareFactory.jinit_0 this)
  this)

(define (HardwareFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HardwareFactory.jstatic_instance)))))



