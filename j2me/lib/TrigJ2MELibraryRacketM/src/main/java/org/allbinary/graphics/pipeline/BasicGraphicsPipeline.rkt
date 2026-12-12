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
;; package org.allbinary.graphics.pipeline

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/NoDecimalTrigTable.rkt" (NoDecimalTrigTable.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define BasicGraphicsPipeline%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.pipeline.BasicGraphicsPipeline")
    (field [f_pointBasicArrayList JR.null])
    (field [f_noDecimalTrigTable JR.null])
    (define/public (jm_setInitMatrix_1 _points)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pointBasicArrayList this _points))))
    (define/public (jm_createMatrix_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_translate_2 _x _y)
    (let ([_newBasicArrayList JR.null][_size JR.null][_pointFactory JR.null][_secondPoint JR.null][_index JR.null])
      (let/ec jreturn
        (set! _newBasicArrayList (BasicArrayListD.jnew_0))
        (set! _size (JR.send (JR.get-field f_pointBasicArrayList this) jm_size_0))
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (set! _secondPoint JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _secondPoint (vector-ref (JR.get-field f_objectArray (JR.get-field f_pointBasicArrayList this)) _index))
            (if (not (= (JR.send _secondPoint jm_getX_0) 1000))
                (begin
                (JR.send _newBasicArrayList jm_add_1 (JR.send _pointFactory jm_createXY_2 (JR.i32 (+ (JR.send _secondPoint jm_getX_0) _x)) (JR.i32 (+ (JR.send _secondPoint jm_getY_0) _y)))))
                (begin
                (JR.send _newBasicArrayList jm_add_1 _secondPoint))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_pointBasicArrayList this _newBasicArrayList))))
    (define/public (jm_rotateToAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.send this jm_rotate_1 (JR.castIntegral 'INT (JR.send _angle jm_getValue_0))))))
    (define/public (jm_rotate_1 _angle)
    (let ([_newBasicArrayList JR.null][_secondPoint JR.null][_y JR.null][_secondX JR.null][_secondY JR.null][_point JR.null][_pointFactory JR.null][_size JR.null][_sin JR.null][_cos JR.null][_index JR.null])
      (let/ec jreturn
        (set! _newBasicArrayList (BasicArrayListD.jnew_0))
        (set! _secondPoint JR.null)
        (set! _y 0)
        (set! _secondX 0)
        (set! _secondY 0)
        (set! _point JR.null)
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (set! _size (JR.send (JR.get-field f_pointBasicArrayList this) jm_size_0))
        (set! _sin 0)
        (set! _cos 0)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _secondPoint (vector-ref (JR.get-field f_objectArray (JR.get-field f_pointBasicArrayList this)) _index))
            (if (not (= (JR.send _secondPoint jm_getX_0) 1000))
                (begin
                (set! _sin (JR.send (JR.get-field f_noDecimalTrigTable this) jm_sin_1 _angle))
                (set! _cos (JR.send (JR.get-field f_noDecimalTrigTable this) jm_cos_1 _angle))
                (set! _y (JR.i64 (* (JR.send _secondPoint jm_getY_0) _sin)))
                (set! _secondX (JR.i64 (- (JR.i64 (* (JR.send _secondPoint jm_getX_0) _cos)) _y)))
                (set! _secondY (JR.i64 (+ (JR.i64 (* (JR.send _secondPoint jm_getX_0) _sin)) (JR.i64 (* (JR.send _secondPoint jm_getY_0) _cos)))))
                (set! _point (JR.send _pointFactory jm_createXY_2 (JR.idiv (JR.castIntegral 'INT _secondX) 10000) (JR.idiv (JR.castIntegral 'INT _secondY) 10000)))
                (JR.send _newBasicArrayList jm_add_1 _point))
                (begin
                (JR.send _newBasicArrayList jm_add_1 _secondPoint))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_pointBasicArrayList this _newBasicArrayList))))
    (define/public (jm_mirror_1 _width)
    (let ([_pointFactory JR.null][_halfWidth JR.null][_newBasicArrayList JR.null][_secondPoint JR.null][_newX JR.null][_point JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (set! _pointFactory (PointFactory.jm_getInstance_0))
        (set! _halfWidth (arithmetic-shift _width (- (bitwise-and 1 31))))
        (set! _newBasicArrayList (BasicArrayListD.jnew_0))
        (set! _secondPoint JR.null)
        (set! _newX 0)
        (set! _point JR.null)
        (set! _size (JR.send (JR.get-field f_pointBasicArrayList this) jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _secondPoint (vector-ref (JR.get-field f_objectArray (JR.get-field f_pointBasicArrayList this)) _index))
            (if (not (= (JR.send _secondPoint jm_getX_0) 1000))
                (begin
                (set! _newX 0)
                (if (> (JR.send _secondPoint jm_getX_0) _halfWidth)
                    (begin
                    (set! _newX (JR.i32 (- _halfWidth (JR.i32 (- (JR.send _secondPoint jm_getX_0) _halfWidth))))))
                    (begin
                    (set! _newX (JR.i32 (+ _halfWidth (JR.i32 (- _halfWidth (JR.send _secondPoint jm_getX_0))))))))
                (set! _point (JR.send _pointFactory jm_createXY_2 _newX (JR.send _secondPoint jm_getY_0)))
                (JR.send _newBasicArrayList jm_add_1 _point))
                (begin
                (JR.send _newBasicArrayList jm_add_1 _secondPoint))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_pointBasicArrayList this _newBasicArrayList))))
    (define/public (jm_getMatrix_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pointBasicArrayList this)))))))
(define (BasicGraphicsPipeline.jclassValue) BasicGraphicsPipeline%)
(JR.registerType "BasicGraphicsPipeline" BasicGraphicsPipeline%)

(define (BasicGraphicsPipeline.jinit_1 this _points)
    
    (set-field! f_noDecimalTrigTable this (NoDecimalTrigTable.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pointBasicArrayList this _points))))
(define (BasicGraphicsPipeline.jnew_1 _points)
  (define this (new BasicGraphicsPipeline% [jclass "BasicGraphicsPipeline"]))
  (BasicGraphicsPipeline.jinit_1 this _points)
  this)



