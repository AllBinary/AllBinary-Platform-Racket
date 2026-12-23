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
  "../../../../../../java/awt/Rectangle.rkt"
  "./MotionRectangles.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./MotionRectangles.rkt"))

(define ConsolidateMotionRectangles%
  (class MotionRectangles%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.image.comparison.motion.ConsolidateMotionRectangles")
    (field [f_logUtil JR.null])
    (define/public (jm_consolidateMotionRectangles_0)
    (let ([_vector JR.null][_removeVector JR.null][_size JR.null][_motionRectangle JR.null][_motionRectangle2 JR.null][_rectangle JR.null][_rectangle2 JR.null][_x2 JR.null][_y2 JR.null][_rightX JR.null][_bottomY JR.null][_i JR.null][_index JR.null])
      (let/ec jreturn
        (set! _vector (JR.send this jm_getVector_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Start - Size Before: " (JR.str (JR.send _vector jm_size_0))) this "consolidateMotionRectangleConstraints")
        (set! _removeVector (BasicArrayListD.jnew_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _motionRectangle (JR.send _vector jm_get_1 _index))
            (begin
                (set! _i (JR.i32 (+ _index 1)))
                (let/ec jbreak (let jloop () (when (< _i (JR.send _vector jm_size_0))
                    (let/ec jcontinue
                (set! _motionRectangle2 (JR.send _vector jm_get_1 _i))
                (set! _rectangle (JR.send _motionRectangle jm_getRectangle_0))
                (set! _rectangle2 (JR.send _motionRectangle2 jm_getRectangle_0))
                (set! _x2 (JR.i32 (+ (JR.get-field f_x _rectangle) (JR.get-field f_width _rectangle))))
                (set! _y2 (JR.i32 (+ (JR.get-field f_y _rectangle) (JR.get-field f_height _rectangle))))
                (set! _rightX (JR.i32 (+ (JR.get-field f_x _rectangle2) (JR.get-field f_width _rectangle2))))
                (set! _bottomY (JR.i32 (+ (JR.get-field f_y _rectangle2) (JR.get-field f_height _rectangle2))))
                (when (and (and (and (<= (JR.get-field f_x _rectangle) (JR.get-field f_x _rectangle2)) (<= (JR.get-field f_y _rectangle) (JR.get-field f_y _rectangle2))) (>= _x2 _rightX)) (>= _y2 _bottomY))
                    (begin
                    (JR.send _removeVector jm_add_1 _motionRectangle2))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_remove_1 _removeVector))))
    (define/public (jm_remove_1 _removeVector)
    (let ([_vector JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _vector (JR.send this jm_getVector_0))
        (set! _size (JR.send _removeVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send _vector jm_remove_1 (JR.send _removeVector jm_get_1 _index)))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))))
(define (ConsolidateMotionRectangles.jclassValue) ConsolidateMotionRectangles%)
(JR.registerType "ConsolidateMotionRectangles" ConsolidateMotionRectangles%)

(JR.registerClass! ConsolidateMotionRectangles% MotionRectangles% #f)

(define ConsolidateMotionRectangles.jcell_NAME 'jnone)
(define (ConsolidateMotionRectangles.jstatic_NAME)
  (when (eq? ConsolidateMotionRectangles.jcell_NAME 'jnone) (set! ConsolidateMotionRectangles.jcell_NAME "consolidatedMotionRectangles_"))
  ConsolidateMotionRectangles.jcell_NAME)
(define (ConsolidateMotionRectangles.jsetstatic_NAME value)
  (JR.clinitChain MotionRectangles%) (set! ConsolidateMotionRectangles.jcell_NAME value))

(define (ConsolidateMotionRectangles.jinit_1 this _motionRectangles)
  (MotionRectangles.jinit_2 this (ConsolidateMotionRectangles.jstatic_NAME) (JR.send _motionRectangles jm_getImageComparisonResult_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (let ([_vector JR.null][_size JR.null][_motionRectangle JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (set! _vector (JR.send _motionRectangles jm_getVector_0))
        (set! _size (JR.send _vector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _motionRectangle (JR.send _vector jm_get_1 _index))
            (JR.send _vector jm_add_1 (JR.send _motionRectangle jm_clone_0)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.send this jm_consolidateMotionRectangles_0))))
(define (ConsolidateMotionRectangles.jnew_1 _motionRectangles)
  (JR.clinitChain MotionRectangles%)
  (define this (new ConsolidateMotionRectangles% [jclass "ConsolidateMotionRectangles"]))
  (ConsolidateMotionRectangles.jinit_1 this _motionRectangles)
  this)



