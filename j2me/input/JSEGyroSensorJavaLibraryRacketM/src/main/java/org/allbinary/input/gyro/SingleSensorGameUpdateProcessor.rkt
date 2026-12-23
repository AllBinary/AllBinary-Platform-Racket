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
  "./SensorGameUpdateProcessor.rkt")
(lazy-require ["./AccelerometerSensorUpdateProcessor.rkt" (AccelerometerSensorUpdateProcessor.jnew_0)])
(lazy-require ["./GyroSensorUpdateProcessor.rkt" (GyroSensorUpdateProcessor.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./SensorGameUpdateProcessor.rkt"))

(define SingleSensorGameUpdateProcessor%
  (class SensorGameUpdateProcessor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.gyro.SingleSensorGameUpdateProcessor")
    (field [f_accelerometerSensorUpdateProcessor JR.null])
    (field [f_gyroSensorUpdateProcessor JR.null])
    (define/override (jm_process_1 _anyType)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setNoSensors_0))))
    (define/override (jm_sendNotifications_1 _anyType)
    (let ()
      (let/ec jreturn (void))))))
(define (SingleSensorGameUpdateProcessor.jclassValue) SingleSensorGameUpdateProcessor%)
(JR.registerType "SingleSensorGameUpdateProcessor" SingleSensorGameUpdateProcessor%)

(JR.registerClass! SingleSensorGameUpdateProcessor% SensorGameUpdateProcessor% #f)

(define (SingleSensorGameUpdateProcessor.jinit_0 this)
  (SensorGameUpdateProcessor.jinit_0 this)
    (set-field! f_accelerometerSensorUpdateProcessor this (AccelerometerSensorUpdateProcessor.jnew_0))
    (set-field! f_gyroSensorUpdateProcessor this (GyroSensorUpdateProcessor.jnew_0))
  (void))
(define (SingleSensorGameUpdateProcessor.jnew_0)
  (JR.clinitChain SensorGameUpdateProcessor%)
  (define this (new SingleSensorGameUpdateProcessor% [jclass "SingleSensorGameUpdateProcessor"]))
  (SingleSensorGameUpdateProcessor.jinit_0 this)
  this)



