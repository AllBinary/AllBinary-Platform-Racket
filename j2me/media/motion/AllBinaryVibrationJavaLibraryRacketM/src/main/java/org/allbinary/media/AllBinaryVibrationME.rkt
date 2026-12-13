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
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define AllBinaryVibrationME%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.AllBinaryVibrationME")
    (define/public (jm_vibrate_3 _duration _type _volume)
    (let ()
      (let/ec jreturn (void))))))
(define (AllBinaryVibrationME.jclassValue) AllBinaryVibrationME%)
(JR.registerType "AllBinaryVibrationME" AllBinaryVibrationME%)

(define (AllBinaryVibrationME.jinit_0 this)
  (void))
(define (AllBinaryVibrationME.jnew_0)
  (define this (new AllBinaryVibrationME% [jclass "AllBinaryVibrationME"]))
  (AllBinaryVibrationME.jinit_0 this)
  this)



