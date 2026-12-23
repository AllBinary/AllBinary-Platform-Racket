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
;; package org.allbinary.input.automation.module.generic.constraints

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../java/awt/Dimension.rkt"
  "../../../../../../../java/awt/Rectangle.rkt"
  "../../../../../../../java/awt/image/BufferedImage.rkt"
  "../../../../../../../org/allbinary/input/automation/module/MotionRectangleConstraints.rkt"
  "../../../../../../../java/lang/Integer.rkt"
  "../../../../../../../java/lang/Long.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/input/automation/module/MotionRectangleConstraints.rkt"))

(define NoMotionRectangleConstraints%
  (class MotionRectangleConstraints%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.module.generic.constraints.NoMotionRectangleConstraints")
    (define/override (jm_isValid_3 _frame _bufferedImage _rectangle)
    (let ()
      (let/ec jreturn
        (jreturn #t))))))
(define (NoMotionRectangleConstraints.jclassValue) NoMotionRectangleConstraints%)
(JR.registerType "NoMotionRectangleConstraints" NoMotionRectangleConstraints%)

(JR.registerClass! NoMotionRectangleConstraints% MotionRectangleConstraints% #f)

(define (NoMotionRectangleConstraints.jinit_0 this)
  (MotionRectangleConstraints.jinit_0 this)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setMinDimension_1 (Dimension.jnew_2 0 0))
        (JR.send this jm_setMinArea_1 0)
        (JR.send this jm_setMaxDimension_1 (Dimension.jnew_2 (Integer.jstatic_MAX_VALUE) (Integer.jstatic_MAX_VALUE)))
        (JR.send this jm_setMaxMotionRectangles_1 (Integer.jstatic_MAX_VALUE)))))
(define (NoMotionRectangleConstraints.jnew_0)
  (JR.clinitChain MotionRectangleConstraints%)
  (define this (new NoMotionRectangleConstraints% [jclass "NoMotionRectangleConstraints"]))
  (NoMotionRectangleConstraints.jinit_0 this)
  this)



