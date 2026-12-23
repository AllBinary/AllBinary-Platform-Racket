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
;; package org.allbinary.media.image.comparison.motion

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define MotionRectangles%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.MotionRectangles")
    (field [f_name JR.null])
    (field [f_rectangleVector JR.null])
    (field [f_imageComparisonResult JR.null])
    (field [f_MAX_PIXEL_DISTANCE_THRESHOLD 0])
    (define/public (jm_getVector_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rectangleVector this)))))
    (define/public (jm_setVector_1 _rectangleVector)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rectangleVector this _rectangleVector))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/public (jm_getImageComparisonResult_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_imageComparisonResult this)))))
    (define/public (jm_setImageComparisonResult_1 _imageComparisonResult)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_imageComparisonResult this _imageComparisonResult))))))
(define (MotionRectangles.jclassValue) MotionRectangles%)
(JR.registerType "MotionRectangles" MotionRectangles%)

(define (MotionRectangles.jinit_2 this _name _imageComparisonResult)
    
    
    
    (set-field! f_MAX_PIXEL_DISTANCE_THRESHOLD this 2)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.send this jm_setImageComparisonResult_1 _imageComparisonResult)
        (JR.send this jm_setVector_1 (BasicArrayListD.jnew_0)))))
(define (MotionRectangles.jnew_2 _name _imageComparisonResult)
  (define this (new MotionRectangles% [jclass "MotionRectangles"]))
  (MotionRectangles.jinit_2 this _name _imageComparisonResult)
  this)



