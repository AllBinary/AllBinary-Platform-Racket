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
  "../../../../org/allbinary/graphics/paint/Paintable.rkt")
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/paint/Paintable.rkt"))

(define RTSLayerCompositePaintable%
  (class Paintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.RTSLayerCompositePaintable")
    (field [f_upgradeCost JR.null])
    (field [f_downGradeCost JR.null])
    (field [f_UPGRADE JR.null])
    (field [f_DOWNGRADE JR.null])
    (field [f_upgradableRTSLayerHudPaintable JR.null])
    (define/public (jm_update_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (if (JR.send _rtsLayer jm_isUpgradeable_0)
            (begin
            (JR.send this jm_setUpgradeCost_1 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_UPGRADE this)) jm_appendint_1 (JR.send _rtsLayer jm_getUpgradeCost_0)) jm_toString_0)))
            (begin
            (JR.send this jm_setUpgradeCost_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))))
        (if (JR.send _rtsLayer jm_isDowngradeable_0)
            (begin
            (JR.send this jm_setDownGradeCost_1 (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_DOWNGRADE this)) jm_appendint_1 (JR.send _rtsLayer jm_getDowngradeCost_0)) jm_toString_0)))
            (begin
            (JR.send this jm_setDownGradeCost_1 (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawString_4 (JR.send this jm_getDownGradeCost_0) (JR.get-field f_textX (JR.get-field f_upgradableRTSLayerHudPaintable this)) (JR.get-field f_costY1 (JR.get-field f_upgradableRTSLayerHudPaintable this)) 0)
        (JR.send _graphics jm_drawString_4 (JR.send this jm_getUpgradeCost_0) (JR.get-field f_textX (JR.get-field f_upgradableRTSLayerHudPaintable this)) (JR.get-field f_costY (JR.get-field f_upgradableRTSLayerHudPaintable this)) 0))))
    (define/public (jm_setUpgradeCost_1 _upgradeCost)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_upgradeCost this _upgradeCost))))
    (define/public (jm_getUpgradeCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_upgradeCost this)))))
    (define/public (jm_setDownGradeCost_1 _downGradeCost)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_downGradeCost this _downGradeCost))))
    (define/public (jm_getDownGradeCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_downGradeCost this)))))))
(define (RTSLayerCompositePaintable.jclassValue) RTSLayerCompositePaintable%)
(JR.registerType "RTSLayerCompositePaintable" RTSLayerCompositePaintable%)

(JR.registerClass! RTSLayerCompositePaintable% Paintable% #f)

(define (RTSLayerCompositePaintable.jinit_1 this _upgradableRTSLayerHudPaintable)
  (Paintable.jinit_0 this)
    (set-field! f_upgradeCost this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_downGradeCost this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (set-field! f_UPGRADE this "Up: $")
    (set-field! f_DOWNGRADE this "Down: $-")
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_upgradableRTSLayerHudPaintable this _upgradableRTSLayerHudPaintable))))
(define (RTSLayerCompositePaintable.jnew_1 _upgradableRTSLayerHudPaintable)
  (JR.clinitChain Paintable%)
  (define this (new RTSLayerCompositePaintable% [jclass "RTSLayerCompositePaintable"]))
  (RTSLayerCompositePaintable.jinit_1 this _upgradableRTSLayerHudPaintable)
  this)



