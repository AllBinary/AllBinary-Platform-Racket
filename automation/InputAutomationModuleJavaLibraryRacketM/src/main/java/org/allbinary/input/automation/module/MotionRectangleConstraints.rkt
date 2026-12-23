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
;; package org.allbinary.input.automation.module

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/awt/Dimension.rkt"
  "../../../../../java/awt/Rectangle.rkt"
  "../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../org/allbinary/media/image/comparison/motion/MotionRectangleConstraintsInterface.rkt"
  "../../../../../java/lang/Long.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/media/image/comparison/motion/MotionRectangleConstraintsInterface.rkt"))

(define MotionRectangleConstraints%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.MotionRectangleConstraints")
    (field [f_minDimension JR.null])
    (field [f_maxDimension JR.null])
    (field [f_maxMotionRectangles 0])
    (field [f_minArea 0])
    (define/public (jm_getMinDimension_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minDimension this)))))
    (define/public (jm_getMaxDimension_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxDimension this)))))
    (define/public (jm_isTooSmall_1 _rectangle)
    (let ()
      (let/ec jreturn
        (if (or (< (JR.get-field f_width _rectangle) (JR.get-field f_width (JR.send this jm_getMinDimension_0))) (< (JR.get-field f_height _rectangle) (JR.get-field f_height (JR.send this jm_getMinDimension_0))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isAreaTooSmall_1 _rectangle)
    (let ()
      (let/ec jreturn
        (if (< (JR.i32 (* (JR.get-field f_width _rectangle) (JR.get-field f_height _rectangle))) (JR.send this jm_getMinArea_0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isTooBig_1 _rectangle)
    (let ()
      (let/ec jreturn
        (if (or (> (JR.get-field f_width _rectangle) (JR.get-field f_width (JR.send this jm_getMaxDimension_0))) (> (JR.get-field f_height _rectangle) (JR.get-field f_height (JR.send this jm_getMaxDimension_0))))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_isValid_3 _frame _bufferedImage _rectangle)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_setMinDimension_1 _minDimension)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minDimension this _minDimension))))
    (define/public (jm_setMaxDimension_1 _maxDimension)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxDimension this _maxDimension))))
    (define/public (jm_getMaxMotionRectangles_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_maxMotionRectangles this)))))
    (define/public (jm_setMaxMotionRectangles_1 _maxMotionRectangles)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_maxMotionRectangles this _maxMotionRectangles))))
    (define/public (jm_getMinArea_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_minArea this)))))
    (define/public (jm_setMinArea_1 _minArea)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_minArea this _minArea))))))
(define (MotionRectangleConstraints.jclassValue) MotionRectangleConstraints%)
(JR.registerType "MotionRectangleConstraints" MotionRectangleConstraints%)

(define (MotionRectangleConstraints.jinit_0 this)
    
    
    
    
    (let ()
      (let/ec jreturn (void))))
(define (MotionRectangleConstraints.jnew_0)
  (define this (new MotionRectangleConstraints% [jclass "MotionRectangleConstraints"]))
  (MotionRectangleConstraints.jinit_0 this)
  this)



