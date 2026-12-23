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
  "../../../../../org/allbinary/input/AllBinarySensor.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/input/AllBinarySensor.rkt"))

(define AllBinaryMagneticFieldSensor%
  (class AllBinarySensor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.magnetic.field.AllBinaryMagneticFieldSensor")))
(define (AllBinaryMagneticFieldSensor.jclassValue) AllBinaryMagneticFieldSensor%)
(JR.registerType "AllBinaryMagneticFieldSensor" AllBinaryMagneticFieldSensor%)

(JR.registerClass! AllBinaryMagneticFieldSensor% AllBinarySensor% #f)

(define (AllBinaryMagneticFieldSensor.jinit_0 this)
  (AllBinarySensor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AllBinaryMagneticFieldSensor.jnew_0)
  (JR.clinitChain AllBinarySensor%)
  (define this (new AllBinaryMagneticFieldSensor% [jclass "AllBinaryMagneticFieldSensor"]))
  (AllBinaryMagneticFieldSensor.jinit_0 this)
  this)



