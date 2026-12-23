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
;; package org.allbinary.game.layer.building

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/ag/layer/hud/basic/NumberStringHud.rkt"
  "../../../../../org/allbinary/game/layer/SelectionHudPaintable.rkt")
(lazy-require ["../../../../../org/allbinary/game/ag/layer/hud/basic/NumberStringHudFactory.rkt" (NumberStringHudFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/graphics/hud/BasicHudFactory.rkt" (BasicHudFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/layer/NullPathFindingLayer.rkt" (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)])
(lazy-require ["../../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_defaultStringWidth_2 MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/MathUtil.rkt" (MathUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/layer/SelectionHudPaintable.rkt"))

(define BuildingInfoHudPaintable%
  (class SelectionHudPaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.building.BuildingInfoHudPaintable")
    (field [f_logUtil JR.null])
    (field [f_HEALTH JR.null])
    (field [f_productivityHud JR.null])
    (field [f_efficiencyHud JR.null])
    (field [f_healthHud JR.null])
    (field [f_maxHealthHud JR.null])
    (field [f_rtsLayer JR.null])
    (field [f_currentHealth 0])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null][_totalLength JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (set! _totalLength (JR.i32 (+ (string-length (JR.get-field f_HEALTH this)) (JR.send (MathUtil.jm_getInstance_0) jm_getTotalDigits_1 (JR.get-field f_currentHealth this)))))
        (JR.send (JR.get-field f_maxHealthHud this) jm_setX_1 (JR.i32 (+ (JR.get-field f_textX this) (MyFontProcessor.jm_defaultStringWidth_2 _font _totalLength))))
        (JR.set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/override (jm_setBasicColorP_1 _basicColor)
    (let ()
      (let/ec jreturn
        (super jm_setBasicColorP_1 _basicColor)
        (JR.send (JR.get-field f_productivityHud this) jm_setBasicColorP_1 _basicColor)
        (JR.send (JR.get-field f_efficiencyHud this) jm_setBasicColorP_1 _basicColor)
        (JR.send (JR.get-field f_healthHud this) jm_setBasicColorP_1 _basicColor)
        (JR.send (JR.get-field f_maxHealthHud this) jm_setBasicColorP_1 _basicColor))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (super jm_paint_1 _graphics)
        (JR.send (JR.get-field f_myFontProcessor this) jm_process_1 _graphics)
        (JR.send (JR.get-field f_productivityHud this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_efficiencyHud this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_healthHud this) jm_paint_1 _graphics)
        (JR.send (JR.get-field f_maxHealthHud this) jm_paint_1 _graphics)
        (JR.send (JR.send this jm_getAnimationInterface_0) jm_paintXY_3 _graphics (JR.get-field f_imageX this) (JR.get-field f_y this)))))
    (define/override (jm_updateSelectionInfo_0)
    (let ([_buildingLayer JR.null])
      (let/ec jreturn
        (set! _buildingLayer (JR.get-field f_rtsLayer this))
        (JR.send this jm_setName_1 (JR.send _buildingLayer jm_getName_0))
        (JR.send this jm_setAnimationInterface_1 (JR.send _buildingLayer jm_getVerticleBuildAnimationInterface_0))
        (JR.send (JR.get-field f_productivityHud this) jm_set_1 (JR.send _buildingLayer jm_getProductivity_0))
        (JR.send (JR.get-field f_efficiencyHud this) jm_set_1 (JR.idiv (JR.send _buildingLayer jm_getEfficiency_0) 100))
        (JR.set-field! f_currentHealth this (JR.send (JR.send _buildingLayer jm_getHealthInterface_0) jm_getHealth_0))
        (JR.send (JR.get-field f_healthHud this) jm_set_1 (JR.get-field f_currentHealth this))
        (JR.set-field! f_myFontProcessor this (JR.get-field f_updateMyFontProcessor this))
        (JR.send (JR.get-field f_maxHealthHud this) jm_set_1 (JR.send (JR.send _buildingLayer jm_getHealthInterface_0) jm_getMaxHealth_0)))))
    (define/public (jm_setRtsLayer_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rtsLayer this _rtsLayer))))))
(define (BuildingInfoHudPaintable.jclassValue) BuildingInfoHudPaintable%)
(JR.registerType "BuildingInfoHudPaintable" BuildingInfoHudPaintable%)

(JR.registerClass! BuildingInfoHudPaintable% SelectionHudPaintable% #f)

(define BuildingInfoHudPaintable.jcell_instance 'jnone)
(define (BuildingInfoHudPaintable.jstatic_instance)
  (JR.clinitChain SelectionHudPaintable%)
  (when (eq? BuildingInfoHudPaintable.jcell_instance 'jnone) (set! BuildingInfoHudPaintable.jcell_instance (BuildingInfoHudPaintable.jnew_0)))
  BuildingInfoHudPaintable.jcell_instance)
(define (BuildingInfoHudPaintable.jsetstatic_instance value)
  (JR.clinitChain SelectionHudPaintable%) (set! BuildingInfoHudPaintable.jcell_instance value))

(define (BuildingInfoHudPaintable.jinit_0 this)
  (SelectionHudPaintable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_HEALTH this "Health:")
    
    
    
    
    (set-field! f_rtsLayer this (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (set-field! f_currentHealth this 0)
    (let ([_numberStringHudFactory JR.null][_productivityHud JR.null][_efficiencyHud JR.null][_healthHud JR.null][_maxHealthHud JR.null][_basicHudFactory JR.null][_basicColor JR.null][_textX JR.null][_y JR.null][_commonStrings JR.null])
      (let/ec jreturn
        (set! _numberStringHudFactory (NumberStringHudFactory.jm_getInstance_0))
        (set! _productivityHud (JR.get-field f_NULL_NUMBER_STRING_HUD _numberStringHudFactory))
        (set! _efficiencyHud (JR.get-field f_NULL_NUMBER_STRING_HUD _numberStringHudFactory))
        (set! _healthHud (JR.get-field f_NULL_NUMBER_STRING_HUD _numberStringHudFactory))
        (set! _maxHealthHud (JR.get-field f_NULL_NUMBER_STRING_HUD _numberStringHudFactory))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION _commonStrings) this (JR.get-field f_CONSTRUCTOR _commonStrings) _e)))])
            (set! _basicHudFactory (BasicHudFactory.jm_getInstance_0))
            (set! _basicColor (JR.send this jm_getBasicColorP_0))
            (set! _textX (JR.get-field f_textX this))
            (set! _y (JR.get-field f_y this))
            (set! _productivityHud (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 "Productivity:" 999 _basicHudFactory _basicColor _textX _y 1 0 #t))
            (set! _efficiencyHud (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 "Efficiency:" 999 _basicHudFactory _basicColor _textX _y 2 0 #f))
            (set! _healthHud (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 (JR.get-field f_HEALTH this) 99999 _basicHudFactory _basicColor _textX _y 3 0 #t))
            (set! _maxHealthHud (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 "/ " 99999 _basicHudFactory _basicColor _textX _y 3 (JR.i32 (+ (string-length (JR.get-field f_HEALTH this)) 1)) #f)))
        (JR.set-field! f_productivityHud this _productivityHud)
        (JR.set-field! f_efficiencyHud this _efficiencyHud)
        (JR.set-field! f_healthHud this _healthHud)
        (JR.set-field! f_maxHealthHud this _maxHealthHud))))
(define (BuildingInfoHudPaintable.jnew_0)
  (JR.clinitChain SelectionHudPaintable%)
  (define this (new BuildingInfoHudPaintable% [jclass "BuildingInfoHudPaintable"]))
  (BuildingInfoHudPaintable.jinit_0 this)
  this)

(define (BuildingInfoHudPaintable.jm_getInstance_0)
  (JR.clinitChain SelectionHudPaintable%)
    (let ()
      (let/ec jreturn
        (jreturn (BuildingInfoHudPaintable.jstatic_instance)))))

(define BuildingInfoHudPaintable_BuildingNumberHud%
  (class NumberStringHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.building.BuildingInfoHudPaintable_BuildingNumberHud")
    (field [f_baseTextX 0])
    (field [f_baseY 0])
    (field [f_row 0])
    (field [f_prefixLength 0])
    (field [f_positionBeforeMeasurement #f])
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
            (when (not (JR.get-field f_positionBeforeMeasurement this))
                (begin
                (super jm_updateMeasurement_1 _graphics)))
            (set! _font (JR.send _graphics jm_getFont_0))
            (JR.set-field! f_updateMaxWidth this (JR.i32 (+ (JR.get-field f_baseTextX this) (JR.i32 (* (JR.get-field f_prefixLength this) (JR.send _font jm_getHeight_0))))))
            (JR.set-field! f_updateMaxHeight this (JR.i32 (+ (JR.get-field f_baseY this) (JR.i32 (* (JR.get-field f_row this) (JR.send _font jm_getHeight_0))))))
            (when (JR.get-field f_positionBeforeMeasurement this)
                (begin
                (super jm_updateMeasurement_1 _graphics))))))))
(define (BuildingInfoHudPaintable_BuildingNumberHud.jclassValue) BuildingInfoHudPaintable_BuildingNumberHud%)
(JR.registerType "BuildingInfoHudPaintable_BuildingNumberHud" BuildingInfoHudPaintable_BuildingNumberHud%)

(JR.registerClass! BuildingInfoHudPaintable_BuildingNumberHud% NumberStringHud% #f)

(define (BuildingInfoHudPaintable_BuildingNumberHud.jinit_9 this _label _maximum _basicHudFactory _basicColor _baseTextX _baseY _row _prefixLength _positionBeforeMeasurement)
  (NumberStringHud.jinit_6 this _label _maximum (JR.get-field f_ABSOLUTE _basicHudFactory) (JR.get-field f_HORIZONTAL _basicHudFactory) 0 _basicColor)
        
        
        
        
        
    (let ()
      (let/ec jreturn
            (void)
            (JR.set-field! f_baseTextX this _baseTextX)
            (JR.set-field! f_baseY this _baseY)
            (JR.set-field! f_row this _row)
            (JR.set-field! f_prefixLength this _prefixLength)
            (JR.set-field! f_positionBeforeMeasurement this _positionBeforeMeasurement))))
(define (BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 _label _maximum _basicHudFactory _basicColor _baseTextX _baseY _row _prefixLength _positionBeforeMeasurement)
  (JR.clinitChain NumberStringHud%)
  (define this (new BuildingInfoHudPaintable_BuildingNumberHud% [jclass "BuildingInfoHudPaintable_BuildingNumberHud"]))
  (BuildingInfoHudPaintable_BuildingNumberHud.jinit_9 this _label _maximum _basicHudFactory _basicColor _baseTextX _baseY _row _prefixLength _positionBeforeMeasurement)
  this)




