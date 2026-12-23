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
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/awt/Dimension.rkt"
  "../../../../../../java/awt/Rectangle.rkt"
  "../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../java/lang/Long.rkt")
(provide (all-defined-out))

(define MotionRectangleConstraintsInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface")
    (define/public (jm_getMaxMotionRectangles_0)
      (raise (JR.newException "AbstractMethodError" "getMaxMotionRectangles")))
    (define/public (jm_getMinDimension_0)
      (raise (JR.newException "AbstractMethodError" "getMinDimension")))
    (define/public (jm_getMinArea_0)
      (raise (JR.newException "AbstractMethodError" "getMinArea")))
    (define/public (jm_getMaxDimension_0)
      (raise (JR.newException "AbstractMethodError" "getMaxDimension")))
    (define/public (jm_isTooSmall_1 _rectangle)
      (raise (JR.newException "AbstractMethodError" "isTooSmall")))
    (define/public (jm_isAreaTooSmall_1 _rectangle)
      (raise (JR.newException "AbstractMethodError" "isAreaTooSmall")))
    (define/public (jm_isTooBig_1 _rectangle)
      (raise (JR.newException "AbstractMethodError" "isTooBig")))
    (define/public (jm_isValid_3 _frame _bufferedImage _rectangle)
      (raise (JR.newException "AbstractMethodError" "isValid")))))
(define (MotionRectangleConstraintsInterface.jclassValue) MotionRectangleConstraintsInterface%)
(JR.registerType "MotionRectangleConstraintsInterface" MotionRectangleConstraintsInterface%)

(define (MotionRectangleConstraintsInterface.jinit_0 this)
  (void))
(define (MotionRectangleConstraintsInterface.jnew_0)
  (define this (new MotionRectangleConstraintsInterface% [jclass "MotionRectangleConstraintsInterface"]))
  (MotionRectangleConstraintsInterface.jinit_0 this)
  this)



