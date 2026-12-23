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
;; package org.allbinary.game.ai.path

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../javax/microedition/lcdui/Canvas.rkt" (Canvas.jstatic_RIGHT Canvas.jstatic_LEFT Canvas.jstatic_UP)])
(lazy-require ["../../../../../org/allbinary/direction/DirectionFactory.rkt" (DirectionFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define BasicDirectionAIHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ai.path.BasicDirectionAIHelper")
    (field [f_name JR.null])
    (field [f_angleInfo JR.null])
    (define/public (jm_turnAI_1 _frame)
    (let ([_keyDirection JR.null][_directionAngle JR.null][_angle JR.null][_degrees JR.null])
      (let/ec jreturn
        (set! _keyDirection (JR.i32 (- 1)))
        (set! _directionAngle (JR.send (JR.send (JR.get-field f_angleInfo this) jm_getAngleIncrementInfo_0) jm_getFrameAngle_1 _frame))
        (set! _angle (JR.send (JR.get-field f_angleInfo this) jm_getAngle_0))
        (set! _degrees (JR.i32 (abs (JR.i32 (- _directionAngle _angle)))))
        (if (< _degrees 180)
            (begin
            (if (> _angle _directionAngle)
                (begin
                (set! _keyDirection (Canvas.jstatic_LEFT)))
                (when (< _angle _directionAngle)
                (begin
                (set! _keyDirection (Canvas.jstatic_RIGHT))))))
            (begin
            (if (> _angle _directionAngle)
                (begin
                (set! _keyDirection (Canvas.jstatic_RIGHT)))
                (when (< _angle _directionAngle)
                (begin
                (set! _keyDirection (Canvas.jstatic_LEFT)))))))
        (jreturn _keyDirection))))
    (define/public (jm_getAIKeyPressed_1 _frame)
    (let ([_angle JR.null])
      (let/ec jreturn
        (set! _angle (JR.castIntegral 'SHORT (JR.send (JR.send (JR.get-field f_angleInfo this) jm_getAngleIncrementInfo_0) jm_getFrameAngle_1 (JR.i32 (JR.toIntegral _frame)))))
        (if (not (= (JR.send (JR.get-field f_angleInfo this) jm_getAngle_0) _angle))
            (begin
            (jreturn (JR.send this jm_turnAI_1 (JR.i32 (JR.toIntegral _frame)))))
            (begin
            (jreturn (Canvas.jstatic_UP)))))))
    (define/public (jm_getAIKeyPressedFromDirection_1 _geographicMapDirectionData)
    (let ([_keyDirection JR.null][_angleIncrementInfo JR.null][_directionFactory JR.null])
      (let/ec jreturn
        (set! _keyDirection (JR.i32 (- 1)))
        (set! _angleIncrementInfo (JR.send (JR.get-field f_angleInfo this) jm_getAngleIncrementInfo_0))
        (set! _directionFactory (DirectionFactory.jm_getInstance_0))
        (if (eq? _geographicMapDirectionData (JR.get-field f_DOWN _directionFactory))
            (begin
            (set! _keyDirection (JR.send this jm_getAIKeyPressed_1 (JR.get-field f_DOWN_FRAME _angleIncrementInfo))))
            (if (eq? _geographicMapDirectionData (JR.get-field f_UP _directionFactory))
            (begin
            (set! _keyDirection (JR.send this jm_getAIKeyPressed_1 (JR.get-field f_UP_FRAME _angleIncrementInfo))))
            (if (eq? _geographicMapDirectionData (JR.get-field f_LEFT _directionFactory))
            (begin
            (set! _keyDirection (JR.send this jm_getAIKeyPressed_1 (JR.get-field f_LEFT_FRAME _angleIncrementInfo))))
            (when (eq? _geographicMapDirectionData (JR.get-field f_RIGHT _directionFactory))
            (begin
            (set! _keyDirection (JR.send this jm_getAIKeyPressed_1 (JR.get-field f_RIGHT_FRAME _angleIncrementInfo))))))))
        (jreturn _keyDirection))))
    (define/public (jm_getAngleInfoP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_angleInfo this)))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))))
(define (BasicDirectionAIHelper.jclassValue) BasicDirectionAIHelper%)
(JR.registerType "BasicDirectionAIHelper" BasicDirectionAIHelper%)

(define (BasicDirectionAIHelper.jinit_2 this _name _angleInfo)
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name)
        (JR.set-field! f_angleInfo this _angleInfo))))
(define (BasicDirectionAIHelper.jnew_2 _name _angleInfo)
  (define this (new BasicDirectionAIHelper% [jclass "BasicDirectionAIHelper"]))
  (BasicDirectionAIHelper.jinit_2 this _name _angleInfo)
  this)



