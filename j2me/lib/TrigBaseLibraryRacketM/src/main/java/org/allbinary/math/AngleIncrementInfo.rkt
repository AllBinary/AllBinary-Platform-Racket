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
;; package org.allbinary.math

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "../../../java/lang/Integer.rkt")
(lazy-require ["../../../org/allbinary/logic/math/SmallIntegerSingletonFactory.rkt" (SmallIntegerSingletonFactory.jm_getInstance_0)])
(lazy-require ["../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["./AngleFactory.rkt" (AngleFactory.jm_getInstance_0)])
(lazy-require ["./FrameUtil.rkt" (FrameUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define AngleIncrementInfo%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.math.AngleIncrementInfo")
    (field [f_angleIncrement 0])
    (field [f_DOWN_FRAME JR.null])
    (field [f_UP_FRAME JR.null])
    (field [f_LEFT_FRAME JR.null])
    (field [f_RIGHT_FRAME JR.null])
    (field [f_frameUtil JR.null])
    (define/public (jm_getFrameAngle_1 _frame)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_frameUtil this) jm_getFrameAngle_2 _frame (JR.castIntegral 'INT (JR.get-field f_angleIncrement this)))))))
    (define/public (jm_getAngleIncrement_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angleIncrement this)))))
    (define/override (jm_toString_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (AngleIncrementInfo.jstatic_INCREMENT)) jm_appendshort_1 (JR.get-field f_angleIncrement this)) jm_toString_0)))))
    (define/public (jm_getClosestGeneralDirection_1 _angle)
    (let ([_closestDirection JR.null])
      (let/ec jreturn
        (set! _closestDirection (JR.send (SmallIntegerSingletonFactory.jm_getInstance_0) jm_getAt_1 360))
        (when (< (JR.i32 (- (JR.i32 (JR.toIntegral (JR.get-field f_UP_FRAME this))) _angle)) (JR.i32 (- (JR.i32 (JR.toIntegral _closestDirection)) _angle)))
            (begin
            (set! _closestDirection (JR.get-field f_UP_FRAME this))))
        (when (< (JR.i32 (- (JR.i32 (JR.toIntegral (JR.get-field f_DOWN_FRAME this))) _angle)) (JR.i32 (- (JR.i32 (JR.toIntegral _closestDirection)) _angle)))
            (begin
            (set! _closestDirection (JR.get-field f_DOWN_FRAME this))))
        (when (< (JR.i32 (- (JR.i32 (JR.toIntegral (JR.get-field f_LEFT_FRAME this))) _angle)) (JR.i32 (- (JR.i32 (JR.toIntegral _closestDirection)) _angle)))
            (begin
            (set! _closestDirection (JR.get-field f_LEFT_FRAME this))))
        (when (< (JR.i32 (- (JR.i32 (JR.toIntegral (JR.get-field f_RIGHT_FRAME this))) _angle)) (JR.i32 (- (JR.i32 (JR.toIntegral _closestDirection)) _angle)))
            (begin
            (set! _closestDirection (JR.get-field f_RIGHT_FRAME this))))
        (jreturn (JR.i32 (JR.toIntegral _closestDirection))))))))
(define (AngleIncrementInfo.jclassValue) AngleIncrementInfo%)
(JR.registerType "AngleIncrementInfo" AngleIncrementInfo%)

(define AngleIncrementInfo.jcell_INCREMENT 'jnone)
(define (AngleIncrementInfo.jstatic_INCREMENT)
  (when (eq? AngleIncrementInfo.jcell_INCREMENT 'jnone) (set! AngleIncrementInfo.jcell_INCREMENT "Inc: "))
  AngleIncrementInfo.jcell_INCREMENT)
(define (AngleIncrementInfo.jsetstatic_INCREMENT value) (set! AngleIncrementInfo.jcell_INCREMENT value))

(define (AngleIncrementInfo.jinit_1 this _angleIncrement)
    
    
    
    
    
    (set-field! f_frameUtil this (FrameUtil.jm_getInstance_0))
    (let ([_angleFactory JR.null][_smallIntegerSingletonFactory JR.null])
      (let/ec jreturn
        (JR.set-field! f_angleIncrement this _angleIncrement)
        (set! _angleFactory (AngleFactory.jm_getInstance_0))
        (set! _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (JR.set-field! f_DOWN_FRAME this (JR.send _smallIntegerSingletonFactory jm_getAt_1 (JR.idiv (JR.send (JR.get-field f_DOWN _angleFactory) jm_getValue_0) (JR.get-field f_angleIncrement this))))
        (JR.set-field! f_UP_FRAME this (JR.send _smallIntegerSingletonFactory jm_getAt_1 (JR.castIntegral 'INT (JR.send (JR.get-field f_UP _angleFactory) jm_getValue_0))))
        (JR.set-field! f_LEFT_FRAME this (JR.send _smallIntegerSingletonFactory jm_getAt_1 (JR.idiv (JR.send (JR.get-field f_LEFT _angleFactory) jm_getValue_0) (JR.get-field f_angleIncrement this))))
        (JR.set-field! f_RIGHT_FRAME this (JR.send _smallIntegerSingletonFactory jm_getAt_1 (JR.idiv (JR.send (JR.get-field f_RIGHT _angleFactory) jm_getValue_0) (JR.get-field f_angleIncrement this)))))))
(define (AngleIncrementInfo.jnew_1 _angleIncrement)
  (define this (new AngleIncrementInfo% [jclass "AngleIncrementInfo"]))
  (AngleIncrementInfo.jinit_1 this _angleIncrement)
  this)



