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
;; package org.allbinary.input.media.image

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/input/media/image/capture/CapturedImageInputOutput.rkt" (CapturedImageInputOutput.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/image/comparison/ComparisonImageInputOutput.rkt" (ComparisonImageInputOutput.jnew_0)])
(lazy-require ["../../../../../org/allbinary/media/image/comparison/motion/MotionRectanglesImageInputOutput.rkt" (MotionRectanglesImageInputOutput.jnew_0)])
(lazy-require ["./InputImageType.rkt" (InputImageType.jstatic_CAPTURE InputImageType.jstatic_COMPARISON InputImageType.jstatic_MOTION)])
(provide (all-defined-out))

(define InputImageIOInterfaceFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.media.image.InputImageIOInterfaceFactory")))
(define (InputImageIOInterfaceFactory.jclassValue) InputImageIOInterfaceFactory%)
(JR.registerType "InputImageIOInterfaceFactory" InputImageIOInterfaceFactory%)

(define (InputImageIOInterfaceFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (InputImageIOInterfaceFactory.jnew_0)
  (define this (new InputImageIOInterfaceFactory% [jclass "InputImageIOInterfaceFactory"]))
  (InputImageIOInterfaceFactory.jinit_0 this)
  this)

(define (InputImageIOInterfaceFactory.jm_getInstance_1 _imageType)
    (let ()
      (let/ec jreturn
        (if (eq? _imageType (InputImageType.jstatic_CAPTURE))
            (begin
            (jreturn (CapturedImageInputOutput.jnew_0)))
            (if (eq? _imageType (InputImageType.jstatic_COMPARISON))
            (begin
            (jreturn (ComparisonImageInputOutput.jnew_0)))
            (if (eq? _imageType (InputImageType.jstatic_MOTION))
            (begin
            (jreturn (MotionRectanglesImageInputOutput.jnew_0)))
            (begin
            (raise (JR.newException "Exception" (JR.concat "No ImageIOInterface for: " (JR.send _imageType jm_toString_0)))))))))))



