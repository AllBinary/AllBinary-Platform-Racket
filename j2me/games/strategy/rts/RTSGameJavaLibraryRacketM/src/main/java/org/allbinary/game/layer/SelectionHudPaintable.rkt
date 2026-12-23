#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"
  "../../../../org/allbinary/graphics/paint/InitUpdatePaintable.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/NullAnimationFactory.rkt" (NullAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(lazy-require ["../../../../org/allbinary/input/motion/button/CommonButtons.rkt" (CommonButtons.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/input/motion/button/TouchButtonLocationHelper.rkt" (TouchButtonLocationHelper.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveLongUtil.rkt" (PrimitiveLongUtil.jm_createPowerOfTen_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/InitUpdatePaintable.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define SelectionHudPaintable%
  (class InitUpdatePaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.SelectionHudPaintable")
    (field [f_y 0])
    (field [f_primitiveLongUtil JR.null])
    (field [f_updateMyFontProcessor JR.null])
    (field [f_myFontProcessor JR.null])
    (field [f_x 0])
    (field [f_textX 0])
    (field [f_imageX 0])
    (field [f_basicColor JR.null])
    (field [f_color 0])
    (field [f_width 0])
    (field [f_height 0])
    (field [f_name JR.null])
    (field [f_animationInterface JR.null])
    (field [f_backgroundColor 0])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_commonButtons JR.null][_font JR.null])
      (let/ec jreturn
        (set! _commonButtons (CommonButtons.jm_getInstance_0))
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.send this jm_setHeight_1 (JR.i32 (+ (JR.get-field f_STANDARD_BUTTON_SIZE _commonButtons) (JR.send _font jm_getHeight_0))))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/override (jm_update_0)
    (let ([_commonButtons JR.null][_touchButtonLocationHelper JR.null][_displayInfoSingleton JR.null])
      (let/ec jreturn
        (set! _commonButtons (CommonButtons.jm_getInstance_0))
        (set! _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
        (set! _displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
        (JR.set-field! f_x this (JR.i32 (+ (JR.get-field f_STANDARD_BUTTON_SIZE _commonButtons) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0))))
        (JR.set-field! f_textX this (JR.i32 (+ (JR.send this jm_getX_0) 4)))
        (JR.set-field! f_width this (JR.i32 (- (JR.send _displayInfoSingleton jm_getLastWidth_0) (JR.i32 (* (JR.send this jm_getX_0) 2)))))
        (JR.set-field! f_imageX this (JR.i32 (- (JR.i32 (+ (JR.send this jm_getWidth_0) (JR.send _touchButtonLocationHelper jm_getColumnsRemainderHalf_0))) 10)))
        (JR.set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this)))))
    (define/public (jm_updateSelectionInfo_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_updateInfo_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getPrimitiveLongUtil_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_primitiveLongUtil this)))))
    (define/public (jm_setAnimationInterface_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_animationInterface this _animationInterface))))
    (define/public (jm_getAnimationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_animationInterface this)))))
    (define/public (jm_setName_1 _name)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_name this _name))))
    (define/public (jm_getName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_name this)))))
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_basicColor this _basicColor)
        (JR.send this jm_setColor_1 (JR.valueCall _basicColor 'jm_intValue_0)))))
    (define/public (jm_getBasicColorP_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_basicColor this)))))
    (define/public (jm_setColor_1 _color)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_color this _color))))
    (define/public (jm_getColor_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_color this)))))
    (define/public (jm_getWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_width this)))))
    (define/public (jm_setHeight_1 _height)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_height this _height))))
    (define/public (jm_getHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_height this)))))
    (define/public (jm_getX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_x this)))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (JR.send _graphics jm_setColor_1 (JR.get-field f_backgroundColor this))
        (JR.send _graphics jm_drawRect_4 (JR.send this jm_getX_0) (JR.get-field f_y this) (JR.send this jm_getWidth_0) (JR.send this jm_getHeight_0))
        (JR.send _graphics jm_setColor_1 (JR.send this jm_getColor_0))
        (JR.send _graphics jm_drawString_4 (JR.send this jm_getName_0) (JR.get-field f_textX this) (JR.get-field f_y this) 0))))))
(define (SelectionHudPaintable.jclassValue) SelectionHudPaintable%)
(JR.registerType "SelectionHudPaintable" SelectionHudPaintable%)

(JR.registerClass! SelectionHudPaintable% InitUpdatePaintable% #f)

(define (SelectionHudPaintable.jinit_0 this)
  (InitUpdatePaintable.jinit_0 this)
    (set-field! f_y this (JR.i32 (+ (JR.get-field f_STANDARD_BUTTON_SIZE (CommonButtons.jm_getInstance_0)) 17)))
    
    (set-field! f_updateMyFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    (set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this))
    
    
    
    (set-field! f_basicColor this (JR.get-field f_BLACK (BasicColorFactory.jm_getInstance_0)))
    
    
    
    (set-field! f_name this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_animationInterface this (JR.send (NullAnimationFactory.jm_getFactoryInstance_0) jm_getInstance_1 0))
    (set-field! f_backgroundColor this (JR.valueCall (JR.get-field f_GREY (BasicColorFactory.jm_getInstance_0)) 'jm_intValue_0))
    (let ()
      (let/ec jreturn
        (JR.send this jm_update_0)
        (JR.set-field! f_primitiveLongUtil this (PrimitiveLongUtil.jm_createPowerOfTen_1 10000)))))
(define (SelectionHudPaintable.jnew_0)
  (JR.clinitChain InitUpdatePaintable%)
  (define this (new SelectionHudPaintable% [jclass "SelectionHudPaintable"]))
  (SelectionHudPaintable.jinit_0 this)
  this)



