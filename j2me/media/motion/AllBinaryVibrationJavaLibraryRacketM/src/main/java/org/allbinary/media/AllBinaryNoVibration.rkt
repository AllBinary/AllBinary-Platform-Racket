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
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryVibrationME.rkt"))

(define AllBinaryNoVibration%
  (class AllBinaryVibrationME%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.AllBinaryNoVibration")
    (define/override (jm_vibrate_3 _duration _type _volume)
    (let ()
      (let/ec jreturn (void))))))
(define (AllBinaryNoVibration.jclassValue) AllBinaryNoVibration%)
(JR.registerType "AllBinaryNoVibration" AllBinaryNoVibration%)

(JR.registerClass! AllBinaryNoVibration% AllBinaryVibrationME% #f)

(define AllBinaryNoVibration.jcell_NO_VIBRATION 'jnone)
(define (AllBinaryNoVibration.jstatic_NO_VIBRATION)
  (JR.clinitChain AllBinaryVibrationME%)
  (when (eq? AllBinaryNoVibration.jcell_NO_VIBRATION 'jnone) (set! AllBinaryNoVibration.jcell_NO_VIBRATION (AllBinaryNoVibration.jnew_0)))
  AllBinaryNoVibration.jcell_NO_VIBRATION)
(define (AllBinaryNoVibration.jsetstatic_NO_VIBRATION value)
  (JR.clinitChain AllBinaryVibrationME%) (set! AllBinaryNoVibration.jcell_NO_VIBRATION value))

(define (AllBinaryNoVibration.jinit_0 this)
  (AllBinaryVibrationME.jinit_0 this)
  (void))
(define (AllBinaryNoVibration.jnew_0)
  (JR.clinitChain AllBinaryVibrationME%)
  (define this (new AllBinaryNoVibration% [jclass "AllBinaryNoVibration"]))
  (AllBinaryNoVibration.jinit_0 this)
  this)



