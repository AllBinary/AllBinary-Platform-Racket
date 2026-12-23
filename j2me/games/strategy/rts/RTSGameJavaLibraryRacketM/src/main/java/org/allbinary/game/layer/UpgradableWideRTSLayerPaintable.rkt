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
  "./RTSLayerCompositePaintable.rkt")
(lazy-require ["../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./RTSLayerCompositePaintable.rkt"))

(define UpgradableWideRTSLayerPaintable%
  (class RTSLayerCompositePaintable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.UpgradableWideRTSLayerPaintable")
    (field [f_cost JR.null])
    (define/override (jm_update_1 _rtsLayer)
    (let ()
      (let/ec jreturn
        (super jm_update_1 _rtsLayer)
        (JR.send this jm_setCost_1 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.send this jm_getUpgradeCost_0)) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.send this jm_getDownGradeCost_0)) jm_toString_0)))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawString_4 (JR.send this jm_getCost_0) (JR.get-field f_textX (JR.get-field f_upgradableRTSLayerHudPaintable this)) (JR.get-field f_costY (JR.get-field f_upgradableRTSLayerHudPaintable this)) 0))))
    (define/public (jm_setCost_1 _cost)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_cost this _cost))))
    (define/public (jm_getCost_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_cost this)))))))
(define (UpgradableWideRTSLayerPaintable.jclassValue) UpgradableWideRTSLayerPaintable%)
(JR.registerType "UpgradableWideRTSLayerPaintable" UpgradableWideRTSLayerPaintable%)

(JR.registerClass! UpgradableWideRTSLayerPaintable% RTSLayerCompositePaintable% #f)

(define (UpgradableWideRTSLayerPaintable.jinit_1 this _upgradableRTSLayerHudPaintable)
  (RTSLayerCompositePaintable.jinit_1 this _upgradableRTSLayerHudPaintable)
    (set-field! f_cost this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
    (let ()
      (let/ec jreturn
        (void))))
(define (UpgradableWideRTSLayerPaintable.jnew_1 _upgradableRTSLayerHudPaintable)
  (JR.clinitChain RTSLayerCompositePaintable%)
  (define this (new UpgradableWideRTSLayerPaintable% [jclass "UpgradableWideRTSLayerPaintable"]))
  (UpgradableWideRTSLayerPaintable.jinit_1 this _upgradableRTSLayerHudPaintable)
  this)



