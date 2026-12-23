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
;; package org.allbinary.input.accelerometer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/input/gyro/AllBinaryOrientationSensor.rkt")
(lazy-require ["../../../../org/allbinary/logic/math/Orientation.rkt" (Orientation.jstatic_NONE)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/input/gyro/AllBinaryOrientationSensor.rkt"))

(define NoAccelerometerSensor%
  (class AllBinaryOrientationSensor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.accelerometer.NoAccelerometerSensor")
    (define/override (jm_getOrientation_0)
    (let ()
      (let/ec jreturn
        (jreturn (Orientation.jstatic_NONE)))))
    (define/override (jm_onSensorChange_0)
    (let ()
      (let/ec jreturn (void))))))
(define (NoAccelerometerSensor.jclassValue) NoAccelerometerSensor%)
(JR.registerType "NoAccelerometerSensor" NoAccelerometerSensor%)

(JR.registerClass! NoAccelerometerSensor% AllBinaryOrientationSensor% #f)

(define (NoAccelerometerSensor.jinit_0 this)
  (AllBinaryOrientationSensor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (NoAccelerometerSensor.jnew_0)
  (JR.clinitChain AllBinaryOrientationSensor%)
  (define this (new NoAccelerometerSensor% [jclass "NoAccelerometerSensor"]))
  (NoAccelerometerSensor.jinit_0 this)
  this)



