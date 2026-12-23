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
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/graphics/form/item/ABCustomImageItem.rkt"
  "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../org/allbinary/logic/java/character/CharArrayFactory.rkt" (CharArrayFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(lazy-require ["../../../../org/allbinary/logic/math/PrimitiveLongUtil.rkt" (PrimitiveLongUtil.jm_createPowerOfTen_1)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/form/item/ABCustomImageItem.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define TechnologyRTSInterfaceImageItem%
  (class ABCustomImageItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.TechnologyRTSInterfaceImageItem")
    (field [f_rtsInterface JR.null])
    (field [f_primitiveLongUtil JR.null])
    (field [f_LEVEL JR.null])
    (field [f_COST JR.null])
    (field [f_DOLLAR JR.null])
    (field [f_costString JR.null])
    (field [f_costLength 0])
    (field [f_levelString JR.null])
    (field [f_levelLength 0])
    (field [f_adjustedCostLabelY 0])
    (field [f_adjustedCostX 0])
    (field [f_adjustedCostY 0])
    (field [f_adjustedLevelX 0])
    (field [f_adjustedLevelY 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null][_fontHeight JR.null][_imageHeight JR.null][_image JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (set! _fontHeight (JR.send _font jm_getHeight_0))
        (set! _imageHeight 0)
        (set! _image (JR.send this jm_getImage_0))
        (when (not (eq? _image (NullImage.jstatic_NULL_IMAGE)))
            (begin
            (set! _imageHeight (JR.send _image jm_getHeight_0))))
        (JR.set-field! f_adjustedCostLabelY this (JR.i32 (- (JR.i32 (+ (JR.i32 (- (JR.get-field f_yOffset this))) _imageHeight)) (JR.i32 (* 3 _fontHeight)))))
        (JR.set-field! f_adjustedCostY this (JR.i32 (- (JR.i32 (+ (JR.i32 (- (JR.get-field f_yOffset this))) _imageHeight)) (JR.i32 (* 2 _fontHeight)))))
        (JR.set-field! f_adjustedCostX this (JR.i32 (+ 2 (JR.i32 (* (string-length (JR.get-field f_DOLLAR this)) (JR.i32 (- _fontHeight 1)))))))
        (JR.set-field! f_adjustedLevelY this (JR.i32 (- (JR.i32 (+ (JR.i32 (- (JR.get-field f_yOffset this))) _imageHeight)) _fontHeight)))
        (JR.set-field! f_adjustedLevelX this (JR.i32 (+ 2 (JR.i32 (* (string-length (JR.get-field f_LEVEL this)) (JR.i32 (- _fontHeight 1)))))))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/public (jm_getRtsInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_rtsInterface this)))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_costString this (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCharArray_1 (JR.send (JR.send this jm_getRtsInterface_0) jm_getUpgradeCost_0)))
        (JR.set-field! f_levelString this (JR.send (JR.get-field f_primitiveLongUtil this) jm_getCharArray_1 (JR.send (JR.send this jm_getRtsInterface_0) jm_getLevel_0))))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_xa JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (super jm_paintXY_3 _graphics _x _y)
        (set! _xa (JR.i32 (+ _x 2)))
        (JR.send _graphics jm_drawString_4 (JR.get-field f_COST this) _xa (JR.i32 (+ _y (JR.get-field f_adjustedCostLabelY this))) 0)
        (JR.send _graphics jm_drawString_4 (JR.get-field f_DOLLAR this) _xa (JR.i32 (+ _y (JR.get-field f_adjustedCostY this))) 0)
        (JR.send _graphics jm_drawChars_6 (JR.get-field f_costString this) 0 (JR.get-field f_costLength this) (JR.i32 (+ _x (JR.get-field f_adjustedCostX this))) (JR.i32 (+ _y (JR.get-field f_adjustedCostY this))) 0)
        (JR.send _graphics jm_drawString_4 (JR.get-field f_LEVEL this) _xa (JR.i32 (+ _y (JR.get-field f_adjustedLevelY this))) 0)
        (JR.send _graphics jm_drawChars_6 (JR.get-field f_levelString this) 0 (JR.get-field f_levelLength this) (JR.i32 (+ _x (JR.get-field f_adjustedLevelX this))) (JR.i32 (+ _y (JR.get-field f_adjustedLevelY this))) 0))))))
(define (TechnologyRTSInterfaceImageItem.jclassValue) TechnologyRTSInterfaceImageItem%)
(JR.registerType "TechnologyRTSInterfaceImageItem" TechnologyRTSInterfaceImageItem%)

(JR.registerClass! TechnologyRTSInterfaceImageItem% ABCustomImageItem% #f)

(define (TechnologyRTSInterfaceImageItem.jinit_6 this _label _img _layout _altText _basicColor _rtsInterface)
  (ABCustomImageItem.jinit_6 this _label _img _layout _altText _basicColor 0)
    
    (set-field! f_primitiveLongUtil this (PrimitiveLongUtil.jm_createPowerOfTen_1 10000))
    (set-field! f_LEVEL this "Level")
    (set-field! f_COST this "Cost")
    (set-field! f_DOLLAR this "$")
    (set-field! f_myFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    (set-field! f_costString this (JR.send (CharArrayFactory.jm_getInstance_0) jm_getZeroCharArray_0))
    
    (set-field! f_levelString this (JR.send (CharArrayFactory.jm_getInstance_0) jm_getZeroCharArray_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_rtsInterface this _rtsInterface)
        (JR.send this jm_update_0))))
(define (TechnologyRTSInterfaceImageItem.jnew_6 _label _img _layout _altText _basicColor _rtsInterface)
  (JR.clinitChain ABCustomImageItem%)
  (define this (new TechnologyRTSInterfaceImageItem% [jclass "TechnologyRTSInterfaceImageItem"]))
  (TechnologyRTSInterfaceImageItem.jinit_6 this _label _img _layout _altText _basicColor _rtsInterface)
  this)



