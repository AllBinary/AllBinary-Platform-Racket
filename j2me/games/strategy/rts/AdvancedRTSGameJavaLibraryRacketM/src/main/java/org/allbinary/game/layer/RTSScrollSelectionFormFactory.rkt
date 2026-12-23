#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/form/FormTypeFactory.rkt" (FormTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm.rkt" (MultipleScrollSelectionHorizontalForm.jm_createForm_7)])
(lazy-require ["../../../../org/allbinary/input/motion/button/CommonButtons.rkt" (CommonButtons.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/TouchButtonLocationHelper.rkt" (TouchButtonLocationHelper.jnew_0)])
(provide (all-defined-out))

(define RTSScrollSelectionFormFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSScrollSelectionFormFactory")))
(define (RTSScrollSelectionFormFactory.jclassValue) RTSScrollSelectionFormFactory%)
(JR.registerType "RTSScrollSelectionFormFactory" RTSScrollSelectionFormFactory%)

(define (RTSScrollSelectionFormFactory.jinit_0 this)
  (void))
(define (RTSScrollSelectionFormFactory.jnew_0)
  (define this (new RTSScrollSelectionFormFactory% [jclass "RTSScrollSelectionFormFactory"]))
  (RTSScrollSelectionFormFactory.jinit_0 this)
  this)

(define (RTSScrollSelectionFormFactory.jm_getInstance_2 _formLabel _items)
    (let ([_basicColorFactory JR.null][_touchButtonLocationHelper JR.null][_displayInfo JR.null][_menuX JR.null][_width JR.null][_menuRectangle JR.null])
      (let/ec jreturn
        (set! _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (set! _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
        (set! _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (set! _menuX (JR.i32 (+ (JR.get-field f_STANDARD_BUTTON_SIZE (CommonButtons.jm_getInstance_0)) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0))))
        (set! _width (JR.i32 (- (JR.send _displayInfo jm_getLastWidth_0) (JR.i32 (* _menuX 2)))))
        (set! _menuRectangle (Rectangle.jnew_3 (JR.send (PointFactory.jm_getInstance_0) jm_createXY_2 _menuX 16) _width (JR.get-field f_STANDARD_BUTTON_SIZE (CommonButtons.jm_getInstance_0))))
        (jreturn (MultipleScrollSelectionHorizontalForm.jm_createForm_7 _formLabel _items _menuRectangle (JR.get-field f_HORIZONTAL_FORM (FormTypeFactory.jm_getInstance_0)) 0 (JR.get-field f_BLACK _basicColorFactory) (JR.get-field f_WHITE _basicColorFactory))))))



