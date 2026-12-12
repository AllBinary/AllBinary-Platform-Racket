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
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/input/NoAllBinarySensor.rkt" (NoAllBinarySensor.jm_getInstance_0)])
(provide (all-defined-out))

(define SensorGameUpdateProcessor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.gyro.SensorGameUpdateProcessor")
    (field [f_inputSensor JR.null])
    (define/public (jm_setInputSensor_1 _inputSensor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_inputSensor this _inputSensor))))
    (define/public (jm_getInputSensor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_inputSensor this)))))
    (define/public (jm_process_1 _anyType)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_sendNotifications_1 _anyType)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isAnySensor_0)
    (let ()
      (let/ec jreturn
        (if (eq? (JR.get-field f_inputSensor this) (NoAllBinarySensor.jm_getInstance_0))
            (begin
            (jreturn #f))
            (begin
            (jreturn #t))))))
    (define/public (jm_setNoSensors_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setInputSensor_1 (NoAllBinarySensor.jm_getInstance_0)))))))
(define (SensorGameUpdateProcessor.jclassValue) SensorGameUpdateProcessor%)
(JR.registerType "SensorGameUpdateProcessor" SensorGameUpdateProcessor%)

(define (SensorGameUpdateProcessor.jinit_0 this)
    (set-field! f_inputSensor this (NoAllBinarySensor.jm_getInstance_0))
  (void))
(define (SensorGameUpdateProcessor.jnew_0)
  (define this (new SensorGameUpdateProcessor% [jclass "SensorGameUpdateProcessor"]))
  (SensorGameUpdateProcessor.jinit_0 this)
  this)



