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
;; package org.allbinary.animation

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./IndexedAnimation.rkt"
  "./VectorAnimationInterface.rkt")
(lazy-require ["../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/math/PrimitiveIntUtil.rkt" (PrimitiveIntUtil.jm_getArrayInstance_0)])
(lazy-require ["../../../org/allbinary/util/CircularIndexUtil.rkt" (CircularIndexUtil.jm_createInstance_1)])
(provide (all-defined-out))
(provide (all-from-out "./IndexedAnimation.rkt"))
(provide (all-from-out "./VectorAnimationInterface.rkt"))

(define VectorAnimation%
  (class IndexedAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.VectorAnimation")
    (field [f_currentPoints JR.null])
    (field [f_circularIndexUtil JR.null])
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (or (JR.null? (JR.send this jm_getBasicColorP_0)) (not (= (JR.valueCall (JR.send this jm_getBasicColorP_0) 'jm_intValue_0) (JR.valueCall _basicColor 'jm_intValue_0))))
            (begin
            (set! _changed #t)))
        (super jm_setBasicColorP_1 _basicColor)
        (when _changed
            (begin
            (JR.send this jm_updateModifiers_0))))))
    (define/override (jm_changeBasicColor_1 _basicColor)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (or (JR.null? (JR.send this jm_getChangeBasicColor_0)) (not (= (JR.valueCall (JR.send this jm_getChangeBasicColor_0) 'jm_intValue_0) (JR.valueCall _basicColor 'jm_intValue_0))))
            (begin
            (set! _changed #t)))
        (super jm_changeBasicColor_1 _basicColor)
        (when _changed
            (begin
            (JR.send this jm_updateModifiers_0))))))
    (define/override (jm_setAlpha_1 _alpha)
    (let ([_changed JR.null])
      (let/ec jreturn
        (set! _changed #f)
        (when (not (eq? (JR.get-field f_alphaP this) _alpha))
            (begin
            (set! _changed #t)))
        (super jm_setAlpha_1 _alpha)
        (when _changed
            (begin
            (JR.send this jm_updateModifiers_0))))))
    (define/override (jm_setScale_2 _scaleX _scaleY)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_setMaxScale_2 _maxScaleX _maxScaleY)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_updateModifiers_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getAnimationSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_getSize_0)))))
    (define/override (jm_getSize_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.length (JR.get-field f_currentPoints this))))))
    (define/override (jm_setSequence_1 _sequence)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getSequence_0)
    (let ()
      (let/ec jreturn
        (jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))
    (define/override (jm_nextFrame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_circularIndexUtil this) jm_next_0))))
    (define/override (jm_previousFrame_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_circularIndexUtil this) jm_previous_0))))
    (define/public (jm_paintVectors_3 _graphics _x _y)
    (let ([_nextPointX JR.null][_nextPointY JR.null][_nextPoint JR.null][_point JR.null][_currentPointsFrame JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "paintVectors" _e)))])
            (set! _nextPointX 0)
            (set! _nextPointY 0)
            (set! _nextPoint JR.null)
            (set! _point JR.null)
            (set! _currentPointsFrame (vector-ref (JR.get-field f_currentPoints this) (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)))
            (set! _size (JR.length _currentPointsFrame))
            (set! _index (JR.i32 (- _size 2)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                    (let/ec jcontinue
                (set! _nextPoint (vector-ref _currentPointsFrame _index))
                (set! _point (vector-ref _currentPointsFrame (JR.i32 (+ _index 1))))
                (set! _nextPointX (vector-ref _nextPoint 0))
                (set! _nextPointY (vector-ref _nextPoint 1))
                (if (not (= _nextPointX 1000))
                    (begin
                    (JR.send _graphics jm_drawLine_4 (JR.i32 (+ (vector-ref _point 0) _x)) (JR.i32 (+ (vector-ref _point 1) _y)) (JR.i32 (+ _nextPointX _x)) (JR.i32 (+ _nextPointY _y))))
                    (begin
                    (set! _index (JR.i32 (- _index 1)))))) (jloop))))))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP_2 _graphics (JR.get-field f_basicColor this))
        (JR.send this jm_paintVectors_3 _graphics _x _y))))
    (define/override (jm_getFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_circularIndexUtil this) jm_getIndex_0)))))
    (define/override (jm_setFrame_1 _index)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_circularIndexUtil this) jm_setIndex_1 _index))))
    (define/public (jm_getPoints_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (JR.get-field f_currentPoints this) _frame)))))
    (define/public (jm_setPoints_1 _currentPoints)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_currentPoints this _currentPoints)
        (JR.set-field! f_circularIndexUtil this (CircularIndexUtil.jm_createInstance_1 (JR.length _currentPoints))))))
    (define/override (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getBasicColorP_0)))))))
(define (VectorAnimation.jclassValue) VectorAnimation%)
(JR.registerType "VectorAnimation" VectorAnimation%)

(JR.registerClass! VectorAnimation% IndexedAnimation% #f)

(define (VectorAnimation.jinit_3 this _currentPoints _basicColor _animationBehavior)
  (IndexedAnimation.jinit_1 this _animationBehavior)
    (set-field! f_currentPoints this (JR.get-field f_NULL_INT_ARRAY_ARRAY_ARRAY (NullUtil.jm_getInstance_0)))
    (set-field! f_circularIndexUtil this (CircularIndexUtil.jm_createInstance_1 0))
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setPoints_1 _currentPoints)
        (JR.send this jm_setBasicColorP_1 _basicColor))))
(define (VectorAnimation.jnew_3 _currentPoints _basicColor _animationBehavior)
  (JR.clinitChain IndexedAnimation%)
  (define this (new VectorAnimation% [jclass "VectorAnimation"]))
  (VectorAnimation.jinit_3 this _currentPoints _basicColor _animationBehavior)
  this)

(define (VectorAnimation.jm_createVectorAnimation_3 _currentPoints2 _basicColor _animationBehavior)
  (JR.clinitChain IndexedAnimation%)
    (let ([_currentPoints JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _currentPoints (JR.newTypedArray #\I 0 1 (JR.length _currentPoints2) 2))
        (set! _size (JR.length _currentPoints2))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (vector-set! (vector-ref (vector-ref _currentPoints 0) _index) 0 (vector-ref (vector-ref _currentPoints2 _index) 0))
            (vector-set! (vector-ref (vector-ref _currentPoints 0) _index) 1 (vector-ref (vector-ref _currentPoints2 _index) 1)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn (VectorAnimation.jnew_3 _currentPoints _basicColor _animationBehavior)))))



