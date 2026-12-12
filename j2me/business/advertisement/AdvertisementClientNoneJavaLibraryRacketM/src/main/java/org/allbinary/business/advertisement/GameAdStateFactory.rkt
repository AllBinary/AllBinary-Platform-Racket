#lang racket/base
;; Generated Code Do Not Modify
;; package org.allbinary.business.advertisement

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./GameAdStateFactoryInterface.rkt")
(lazy-require ["../../../../org/allbinary/game/GameAdState.rkt" (GameAdState.jnew_1)])
(lazy-require ["./AppNameLicensingAdConfiguration.rkt" (AppNameLicensingAdConfiguration.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./GameAdStateFactoryInterface.rkt"))

(define GameAdStateFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.GameAdStateFactory")
    (field [f_gameAdStateArray JR.null])
    (field [f_gameAdState JR.null])
    (define/public (jm_getCurrentInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_gameAdState this)))))
    (define/public (jm_getInstanceForApp_1 _softwareInformation)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_gameAdState this (vector-ref (JR.get-field f_gameAdStateArray this) 0))
        (jreturn (vector-ref (JR.get-field f_gameAdStateArray this) 0)))))
    (define/public (jm_isEnabled_0)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (GameAdStateFactory.jclassValue) GameAdStateFactory%)
(JR.registerType "GameAdStateFactory" GameAdStateFactory%)

(define GameAdStateFactory.jcell_instance 'jnone)
(define (GameAdStateFactory.jstatic_instance)
  (when (eq? GameAdStateFactory.jcell_instance 'jnone) (set! GameAdStateFactory.jcell_instance (GameAdStateFactory.jnew_0)))
  GameAdStateFactory.jcell_instance)
(define (GameAdStateFactory.jsetstatic_instance value) (set! GameAdStateFactory.jcell_instance value))

(define (GameAdStateFactory.jinit_0 this)
    (set-field! f_gameAdStateArray this (vector (GameAdState.jnew_1 (AppNameLicensingAdConfiguration.jnew_0))))
    (set-field! f_gameAdState this (vector-ref (JR.get-field f_gameAdStateArray this) 0))
  (void))
(define (GameAdStateFactory.jnew_0)
  (define this (new GameAdStateFactory% [jclass "GameAdStateFactory"]))
  (GameAdStateFactory.jinit_0 this)
  this)

(define (GameAdStateFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GameAdStateFactory.jstatic_instance)))))



