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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/input/mapping/PersistentInputMapping.rkt")
(lazy-require ["../../../../org/allbinary/game/configuration/persistance/GamePersistanceStrings.rkt" (GamePersistanceStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/BasicTouchInputFactory.rkt" (BasicTouchInputFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/gesture/TouchMotionGestureFactory.rkt" (TouchMotionGestureFactory.jm_getInstance_0)])
(lazy-require ["./PCKeyFactory.rkt" (PCKeyFactory.jm_getInstance_0)])
(lazy-require ["./GameKeyFactory.rkt" (GameKeyFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/input/mapping/PersistentInputMapping.rkt"))

(define MotionLaptopDefaultGameInputMapping%
  (class PersistentInputMapping%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.MotionLaptopDefaultGameInputMapping")))
(define (MotionLaptopDefaultGameInputMapping.jclassValue) MotionLaptopDefaultGameInputMapping%)
(JR.registerType "MotionLaptopDefaultGameInputMapping" MotionLaptopDefaultGameInputMapping%)

(JR.registerClass! MotionLaptopDefaultGameInputMapping% PersistentInputMapping% #f)

(define (MotionLaptopDefaultGameInputMapping.jinit_0 this)
  (PersistentInputMapping.jinit_1 this (JR.get-field f_DEFAULT_INPUT_MAPPING_RECORD_ID (GamePersistanceStrings.jm_getInstance_0)))
    (let ([_pcKeyFactory JR.null][_inputToGameKeyMapping JR.null][_gameKeyFactory JR.null][_touchMotionGestureFactory JR.null][_basicTouchInputFactory JR.null])
      (let/ec jreturn
        (void)
        (set! _pcKeyFactory (PCKeyFactory.jm_getInstance_0))
        (set! _inputToGameKeyMapping (JR.send this jm_getInputMapping_0))
        (set! _gameKeyFactory (GameKeyFactory.jm_getInstance_0))
        (set! _touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0))
        (set! _basicTouchInputFactory (BasicTouchInputFactory.jm_getInstance_0))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_FIRE _gameKeyFactory) (JR.get-field f_ENTER _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM1 _gameKeyFactory) (JR.get-field f_FOUR _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM1 _gameKeyFactory) (JR.get-field f__P _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM1 _gameKeyFactory) (JR.get-field f_p _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_UP _gameKeyFactory) (JR.get-field f_DPAD_UP _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_DOWN _gameKeyFactory) (JR.get-field f_DPAD_DOWN _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEFT _gameKeyFactory) (JR.get-field f_DPAD_LEFT _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_RIGHT _gameKeyFactory) (JR.get-field f_DPAD_RIGHT _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM7 _gameKeyFactory) (JR.get-field f__Y _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM9 _gameKeyFactory) (JR.get-field f__I _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_UP _gameKeyFactory) (JR.get-field f__U _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEFT _gameKeyFactory) (JR.get-field f__H _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_RIGHT _gameKeyFactory) (JR.get-field f__J _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_DOWN _gameKeyFactory) (JR.get-field f__N _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM5 _gameKeyFactory) (JR.get-field f__M _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM7 _gameKeyFactory) (JR.get-field f_y _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM9 _gameKeyFactory) (JR.get-field f_i _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_UP _gameKeyFactory) (JR.get-field f_u _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEFT _gameKeyFactory) (JR.get-field f_h _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_RIGHT _gameKeyFactory) (JR.get-field f_j _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_DOWN _gameKeyFactory) (JR.get-field f_n _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM5 _gameKeyFactory) (JR.get-field f_m _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM7 _gameKeyFactory) (JR.get-field f__Q _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM9 _gameKeyFactory) (JR.get-field f__E _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_UP _gameKeyFactory) (JR.get-field f__W _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEFT _gameKeyFactory) (JR.get-field f__A _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_RIGHT _gameKeyFactory) (JR.get-field f__D _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_DOWN _gameKeyFactory) (JR.get-field f__S _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM5 _gameKeyFactory) (JR.get-field f__X _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM7 _gameKeyFactory) (JR.get-field f_q _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM9 _gameKeyFactory) (JR.get-field f_e _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_UP _gameKeyFactory) (JR.get-field f_w _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEFT _gameKeyFactory) (JR.get-field f_a _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_RIGHT _gameKeyFactory) (JR.get-field f_d _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_DOWN _gameKeyFactory) (JR.get-field f_s _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM5 _gameKeyFactory) (JR.get-field f_x _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_UP _gameKeyFactory) (JR.get-field f_UP _touchMotionGestureFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_DOWN _gameKeyFactory) (JR.get-field f_DOWN _touchMotionGestureFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEFT _gameKeyFactory) (JR.get-field f_LEFT _touchMotionGestureFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_RIGHT _gameKeyFactory) (JR.get-field f_RIGHT _touchMotionGestureFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_UP _gameKeyFactory) (JR.get-field f_UP _basicTouchInputFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEFT _gameKeyFactory) (JR.get-field f_LEFT _basicTouchInputFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_RIGHT _gameKeyFactory) (JR.get-field f_RIGHT _basicTouchInputFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_DOWN _gameKeyFactory) (JR.get-field f_DOWN _basicTouchInputFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM0 _gameKeyFactory) (JR.get-field f_SPECIAL_BUTTON_FIVE _basicTouchInputFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM7 _gameKeyFactory) (JR.get-field f_SPECIAL_BUTTON_FOUR _basicTouchInputFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM9 _gameKeyFactory) (JR.get-field f_SPECIAL_BUTTON_THREE _basicTouchInputFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM1 _gameKeyFactory) (JR.get-field f_SPECIAL_BUTTON_TWO _basicTouchInputFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM3 _gameKeyFactory) (JR.get-field f_SPECIAL_BUTTON_ONE _basicTouchInputFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM2 _gameKeyFactory) (JR.get-field f_SPECIAL_BUTTON_SIX _basicTouchInputFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM3 _gameKeyFactory) (JR.get-field f_THREE _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM0 _gameKeyFactory) (JR.get-field f_ZERO _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM0 _gameKeyFactory) (JR.get-field f_ONE _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_NUM0 _gameKeyFactory) (JR.get-field f_SPACE _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_POUND _gameKeyFactory) (JR.get-field f_DEL _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_POUND _gameKeyFactory) (JR.get-field f_TWO _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_STAR _gameKeyFactory) (JR.get-field f_ESCAPE _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_KEY_STAR _gameKeyFactory) (JR.get-field f_STAR _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEVEL_DOWN _gameKeyFactory) (JR.get-field f_COMMA _pcKeyFactory))
        (JR.send _inputToGameKeyMapping jm_add_2 (JR.get-field f_LEVEL_UP _gameKeyFactory) (JR.get-field f_PERIOD _pcKeyFactory)))))
(define (MotionLaptopDefaultGameInputMapping.jnew_0)
  (JR.clinitChain PersistentInputMapping%)
  (define this (new MotionLaptopDefaultGameInputMapping% [jclass "MotionLaptopDefaultGameInputMapping"]))
  (MotionLaptopDefaultGameInputMapping.jinit_0 this)
  this)



