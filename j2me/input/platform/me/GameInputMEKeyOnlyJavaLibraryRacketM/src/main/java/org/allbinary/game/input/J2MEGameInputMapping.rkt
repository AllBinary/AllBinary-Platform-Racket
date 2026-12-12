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
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/input/mapping/PersistentInputMapping.rkt")
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/GamePersistanceStrings.rkt" (GamePersistanceStrings.jm_getInstance_0)])
(lazy-require ["./J2MEKeyFactory.rkt" (J2MEKeyFactory.jm_getInstance_0)])
(lazy-require ["./GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/input/mapping/PersistentInputMapping.rkt"))

(define J2MEGameInputMapping%
  (class PersistentInputMapping%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.J2MEGameInputMapping")
    (define/override (jm_init_1 _abeClientInformation)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_INIT (JR.get-field f_commonStrings this)))
        (JR.send (J2MEKeyFactory.jm_getInstance_0) jm_init_0)
        (super jm_init_1 _abeClientInformation)
        (when (or (= (JR.send this jm_getTotalMapped_0) 0) (JR.send this jm_isDefaultNew_0))
            (begin
            (JR.send (JR.send this jm_getInputMapping_0) jm_addMapping_1 (JR.send this jm_getDefault_0))
            (JR.send this jm_save_1 _abeClientInformation))))))
    (define/override (jm_isDelete_1 _input)
    (let ()
      (let/ec jreturn
        (if (eq? _input (JR.get-field f_GAME_D (GameKeyFactory.jm_getInstance_0)))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/override (jm_isSystemInput_1 _input)
    (let ()
      (let/ec jreturn
        (jreturn #f))))))
(define (J2MEGameInputMapping.jclassValue) J2MEGameInputMapping%)
(JR.registerType "J2MEGameInputMapping" J2MEGameInputMapping%)

(JR.registerClass! J2MEGameInputMapping% PersistentInputMapping% #f)

(define (J2MEGameInputMapping.jinit_0 this)
  (PersistentInputMapping.jinit_1 this (JR.get-field f_SAVED_INPUT_CONFIGURATION_RECORD_ID (GamePersistanceStrings.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void))))
(define (J2MEGameInputMapping.jnew_0)
  (JR.clinitChain PersistentInputMapping%)
  (define this (new J2MEGameInputMapping% [jclass "J2MEGameInputMapping"]))
  (J2MEGameInputMapping.jinit_0 this)
  this)



