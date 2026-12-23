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
;; package org.allbinary.media

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./AllBinaryVibrationME.rkt")
(lazy-require ["../../../android/content/Context.rkt" (Context.jstatic_VIBRATOR_SERVICE)])
(lazy-require ["../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/game/configuration/GameConfigurationCentral.rkt" (GameConfigurationCentral.jm_getInstance_0)])
(lazy-require ["./AllBinaryNoVibration.rkt" (AllBinaryNoVibration.jstatic_NO_VIBRATION)])
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryVibrationME.rkt"))

(define AllBinaryVibration%
  (class AllBinaryVibrationME%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.AllBinaryVibration")
    (field [f_vibrator JR.null])
    (define/override (jm_vibrate_3 _duration _type _volume)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_vibrator this) jm_vibrate_1 (JR.castIntegral 'LONG _duration)))))))
(define (AllBinaryVibration.jclassValue) AllBinaryVibration%)
(JR.registerType "AllBinaryVibration" AllBinaryVibration%)

(JR.registerClass! AllBinaryVibration% AllBinaryVibrationME% #f)

(define AllBinaryVibration.jcell_VIBRATION 'jnone)
(define (AllBinaryVibration.jstatic_VIBRATION)
  (JR.clinitChain AllBinaryVibrationME%)
  (when (eq? AllBinaryVibration.jcell_VIBRATION 'jnone) (set! AllBinaryVibration.jcell_VIBRATION (AllBinaryNoVibration.jstatic_NO_VIBRATION)))
  AllBinaryVibration.jcell_VIBRATION)
(define (AllBinaryVibration.jsetstatic_VIBRATION value)
  (JR.clinitChain AllBinaryVibrationME%) (set! AllBinaryVibration.jcell_VIBRATION value))

(define (AllBinaryVibration.jinit_0 this)
  (AllBinaryVibrationME.jinit_0 this)
    (set-field! f_vibrator this (JR.send (JR.send (ResourceUtil.jm_getInstance_0) jm_getContext_0) jm_getSystemService_1 (Context.jstatic_VIBRATOR_SERVICE)))
    (let ()
      (let/ec jreturn (void))))
(define (AllBinaryVibration.jnew_0)
  (JR.clinitChain AllBinaryVibrationME%)
  (define this (new AllBinaryVibration% [jclass "AllBinaryVibration"]))
  (AllBinaryVibration.jinit_0 this)
  this)

(define (AllBinaryVibration.jm_getInstance_0)
  (JR.clinitChain AllBinaryVibrationME%)
    (let ()
      (let/ec jreturn
        (jreturn (AllBinaryVibration.jstatic_VIBRATION)))))

(define (AllBinaryVibration.jm_init_0)
  (JR.clinitChain AllBinaryVibrationME%)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.valueCall (JR.send (JR.get-field f_VIBRATION (GameConfigurationCentral.jm_getInstance_0)) jm_getValue_0) 'jm_intValue_0) 0)
            (begin
            (set! AllBinaryVibration.jcell_VIBRATION (AllBinaryNoVibration.jstatic_NO_VIBRATION)))
            (begin
            (set! AllBinaryVibration.jcell_VIBRATION (AllBinaryVibration.jnew_0)))))))



