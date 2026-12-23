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
  "../../../../org/allbinary/canvas/Processor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/canvas/Processor.rkt"))

(define GyroSensorUpdateProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.gyro.GyroSensorUpdateProcessor")
    (define/override (jm_process_0)
    (let ()
      (let/ec jreturn (void))))))
(define (GyroSensorUpdateProcessor.jclassValue) GyroSensorUpdateProcessor%)
(JR.registerType "GyroSensorUpdateProcessor" GyroSensorUpdateProcessor%)

(JR.registerClass! GyroSensorUpdateProcessor% Processor% #f)

(define (GyroSensorUpdateProcessor.jinit_0 this)
  (Processor.jinit_0 this)
  (void))
(define (GyroSensorUpdateProcessor.jnew_0)
  (JR.clinitChain Processor%)
  (define this (new GyroSensorUpdateProcessor% [jclass "GyroSensorUpdateProcessor"]))
  (GyroSensorUpdateProcessor.jinit_0 this)
  this)



