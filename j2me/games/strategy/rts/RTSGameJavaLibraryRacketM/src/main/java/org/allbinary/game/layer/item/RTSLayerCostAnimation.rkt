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
;; package org.allbinary.game.layer.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/rts/technology/event/TechEventListenerInterface.rkt"
  "../../../../../org/allbinary/animation/Animation.rkt"
  "../../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt")
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/ForcedLogUtil.rkt" (ForcedLogUtil.jm_log_2)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/font/MyFontProcessor.rkt" (MyFontProcessor.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor.rkt" (UpdateMyFontProcessor.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/math/PrimitiveLongUtil.rkt" (PrimitiveLongUtil.jm_createPowerOfTen_1)])
(lazy-require ["../../../../../org/allbinary/logic/util/event/EventStrings.rkt" (EventStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/animation/Animation.rkt"))
(provide (all-from-out "../../../../../org/allbinary/game/rts/technology/event/TechEventListenerInterface.rkt"))
(provide (all-from-out "../../../../../org/allbinary/graphics/font/UpdateMyFontInterface.rkt"))

(define RTSLayerCostAnimation%
  (class Animation%
    (super-new)
    (field [f_logUtil JR.null])
    (field [f_primitiveLongUtil JR.null])
    (field [f_DOLLAR JR.null])
    (field [f_image JR.null])
    (field [f_layerInterfaceFactoryInterface JR.null])
    (field [f_myFontProcessor JR.null])
    (field [f_costString JR.null])
    (field [f_len 0])
    (field [f_adjustedCostX 0])
    (field [f_fontHeight 0])
    (define/public (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (send _graphics jm_getFont_0))
        (set-field! f_fontHeight this (send _font jm_getHeight_0))
        (set-field! f_adjustedCostX this (send _font jm_stringWidth_1 (get-field f_DOLLAR this)))
        (set-field! f_myFontProcessor this (MyFontProcessor.jm_getInstance_0)))))
    (define/public (jm_onEvent_1 _event)
    (let ()
      (let/ec jreturn
        (ForcedLogUtil.jm_log_2 (get-field f_PERFORMANCE_MESSAGE (EventStrings.jm_getInstance_0)) this))))
    (define/public (jm_onTechEvent_1 _event)
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) #t) (lambda (_e)
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (send (get-field f_logUtil this) jm_put_4 (get-field f_EXCEPTION _commonStrings) this "onTechEvent" _e))])
            (send this jm_update_0)))))
    (define/public (jm_update_0)
    (let ()
      (let/ec jreturn
        (set-field! f_len this 0)
        (set-field! f_costString this (send (get-field f_primitiveLongUtil this) jm_getCharArray_1 (send (get-field f_layerInterfaceFactoryInterface this) jm_getCost_0)))
        (set-field! f_len this (send (get-field f_primitiveLongUtil this) jm_getCurrentTotalDigits_0)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_adjustedCostY JR.null][_xa JR.null])
      (let/ec jreturn
        (send (get-field f_myFontProcessor this) jm_process_1 _graphics)
        (super jm_paintXY_3 _graphics _x _y)
        (set! _adjustedCostY (JR.i32 (- (send (get-field f_image this) jm_getHeight_0) (get-field f_fontHeight this))))
        (set! _xa (JR.i32 (+ _x 2)))
        (send _graphics jm_drawString_4 (get-field f_DOLLAR this) _xa (JR.i32 (+ _y _adjustedCostY)) 0)
        (send _graphics jm_drawChars_6 (get-field f_costString this) 0 (get-field f_len this) (JR.i32 (+ _x (get-field f_adjustedCostX this))) (JR.i32 (+ _y _adjustedCostY)) 0))))))
(define (RTSLayerCostAnimation.jclassValue) RTSLayerCostAnimation%)

(JR.registerClass! RTSLayerCostAnimation% Animation% #f)

(define (RTSLayerCostAnimation.jinit_2 this _image _layerInterfaceFactoryInterface)
  (Animation.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_primitiveLongUtil this (PrimitiveLongUtil.jm_createPowerOfTen_1 10000))
    (set-field! f_DOLLAR this "$")
    
    
    (set-field! f_myFontProcessor this (UpdateMyFontProcessor.jnew_1 this))
    (set-field! f_costString this (get-field f_NULL_CHAR_ARRAY (NullUtil.jm_getInstance_0)))
    
    
    (set-field! f_fontHeight this 0)
    (let ()
      (let/ec jreturn
        (set-field! f_image this _image)
        (set-field! f_layerInterfaceFactoryInterface this _layerInterfaceFactoryInterface)
        (send this jm_update_0))))
(define (RTSLayerCostAnimation.jnew_2 _image _layerInterfaceFactoryInterface)
  (JR.clinitChain Animation%)
  (define this (new RTSLayerCostAnimation% [jclass "RTSLayerCostAnimation"]))
  (RTSLayerCostAnimation.jinit_2 this _image _layerInterfaceFactoryInterface)
  this)



