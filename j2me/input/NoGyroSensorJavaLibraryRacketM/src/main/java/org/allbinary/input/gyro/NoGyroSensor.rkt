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
;; package org.allbinary.input.gyro

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/input/AllBinarySensorListener.rkt"
  "./AllBinaryOrientationSensor.rkt")
(lazy-require ["../../../../org/allbinary/logic/math/Orientation.rkt" (Orientation.jstatic_NONE)])
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryOrientationSensor.rkt"))
(provide (all-from-out "../../../../org/allbinary/input/AllBinarySensorListener.rkt"))

(define NoGyroSensor%
  (class AllBinaryOrientationSensor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.gyro.NoGyroSensor")
    (define/override (jm_getOrientation_0)
    (let ()
      (let/ec jreturn
        (jreturn (Orientation.jstatic_NONE)))))
    (define/override (jm_onSensorChange_0)
    (let ()
      (let/ec jreturn (void))))))
(define (NoGyroSensor.jclassValue) NoGyroSensor%)
(JR.registerType "NoGyroSensor" NoGyroSensor%)

(JR.registerClass! NoGyroSensor% AllBinaryOrientationSensor% #f)

(define (NoGyroSensor.jinit_0 this)
  (AllBinaryOrientationSensor.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))
(define (NoGyroSensor.jnew_0)
  (JR.clinitChain AllBinaryOrientationSensor%)
  (define this (new NoGyroSensor% [jclass "NoGyroSensor"]))
  (NoGyroSensor.jinit_0 this)
  this)



