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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/game/input/mapping/PersistentInputMapping.rkt" (PersistentInputMapping.jm_getNullInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./MotionLaptopGameInputMapping.rkt" (MotionLaptopGameInputMapping.jnew_0)])
(provide (all-defined-out))

(define PlatformInputMappingFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.PlatformInputMappingFactory")
    (field [f_logUtil JR.null])
    (field [f_inputToGameKeyMapping JR.null])
    (define/public (jm_getPersistentInputMappingInstance_0)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_GET_INSTANCE _commonStrings) _e)))])
            (when (eq? (JR.get-field f_inputToGameKeyMapping this) (PersistentInputMapping.jm_getNullInstance_0))
                (begin
                (JR.set-field! f_inputToGameKeyMapping this (MotionLaptopGameInputMapping.jnew_0)))))
        (jreturn (JR.get-field f_inputToGameKeyMapping this)))))))
(define (PlatformInputMappingFactory.jclassValue) PlatformInputMappingFactory%)
(JR.registerType "PlatformInputMappingFactory" PlatformInputMappingFactory%)

(define PlatformInputMappingFactory.jcell_instance 'jnone)
(define (PlatformInputMappingFactory.jstatic_instance)
  (when (eq? PlatformInputMappingFactory.jcell_instance 'jnone) (set! PlatformInputMappingFactory.jcell_instance (PlatformInputMappingFactory.jnew_0)))
  PlatformInputMappingFactory.jcell_instance)
(define (PlatformInputMappingFactory.jsetstatic_instance value) (set! PlatformInputMappingFactory.jcell_instance value))

(define (PlatformInputMappingFactory.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_inputToGameKeyMapping this (PersistentInputMapping.jm_getNullInstance_0))
  (void))
(define (PlatformInputMappingFactory.jnew_0)
  (define this (new PlatformInputMappingFactory% [jclass "PlatformInputMappingFactory"]))
  (PlatformInputMappingFactory.jinit_0 this)
  this)

(define (PlatformInputMappingFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PlatformInputMappingFactory.jstatic_instance)))))



