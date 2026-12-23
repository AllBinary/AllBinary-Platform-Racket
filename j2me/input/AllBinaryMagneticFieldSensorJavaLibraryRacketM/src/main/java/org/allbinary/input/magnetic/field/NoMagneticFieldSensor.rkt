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
;; package org.allbinary.input.magnetic.field

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/input/AllBinarySensorListener.rkt"
  "./AllBinaryMagneticFieldSensor.rkt")
(lazy-require ["../../../../../org/allbinary/logic/math/Orientation.rkt" (Orientation.jstatic_NONE)])
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryMagneticFieldSensor.rkt"))
(provide (all-from-out "../../../../../org/allbinary/input/AllBinarySensorListener.rkt"))

(define NoMagneticFieldSensor%
  (class AllBinaryMagneticFieldSensor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.magnetic.field.NoMagneticFieldSensor")
    (define/public (jm_getOrientation_0)
    (let ()
      (let/ec jreturn
        (jreturn (Orientation.jstatic_NONE)))))
    (define/override (jm_onSensorChange_0)
    (let ()
      (let/ec jreturn (void))))))
(define (NoMagneticFieldSensor.jclassValue) NoMagneticFieldSensor%)
(JR.registerType "NoMagneticFieldSensor" NoMagneticFieldSensor%)

(JR.registerClass! NoMagneticFieldSensor% AllBinaryMagneticFieldSensor% #f)

(define (NoMagneticFieldSensor.jinit_0 this)
  (AllBinaryMagneticFieldSensor.jinit_0 this)
  (void))
(define (NoMagneticFieldSensor.jnew_0)
  (JR.clinitChain AllBinaryMagneticFieldSensor%)
  (define this (new NoMagneticFieldSensor% [jclass "NoMagneticFieldSensor"]))
  (NoMagneticFieldSensor.jinit_0 this)
  this)



