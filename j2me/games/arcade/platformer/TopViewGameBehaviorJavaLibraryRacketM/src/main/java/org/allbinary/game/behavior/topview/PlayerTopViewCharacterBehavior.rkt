#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.game.behavior.topview

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./TopViewCharacterBehavior.rkt")
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEventCircularStaticPool.rkt" (TrackingEventCircularStaticPool.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/game/tracking/TrackingEventHandler.rkt" (TrackingEventHandler.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton.rkt" (DisplayInfoSingleton.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil.rkt" (BasicGeographicMapUtil.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TopViewCharacterBehavior.rkt"))

(define PlayerTopViewCharacterBehavior%
  (class TopViewCharacterBehavior%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.behavior.topview.PlayerTopViewCharacterBehavior")
    (field [f_logUtil JR.null])
    (define/override (jm_terrainEvent_6 _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellPosition)
    (let ()
      (let/ec jreturn
        (JR.send (TrackingEventHandler.jm_getInstance_0) jm_fireEvent_1 (JR.send (TrackingEventCircularStaticPool.jm_getInstance_0) jm_getNextInstance_1 _layer)))))
    (define/override (jm_terrainMove_4 _layer _geographicMapInterfaceArray _x _y)
    (let ([_basicGeographicMapUtil JR.null])
      (let/ec jreturn
        (set! _basicGeographicMapUtil (BasicGeographicMapUtil.jm_getInstance_0))
        (JR.send _basicGeographicMapUtil jm_setPosition_3 _geographicMapInterfaceArray _x _y))))
    (define/public (jm_moveIfOnScreen_3 _layer _ax _ay)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_isTiledLayerMoveable_3 _terrainTiledLayer _x _y)
    (let ()
      (let/ec jreturn
        (jreturn (and (or (< (JR.i32 (+ (JR.send _terrainTiledLayer jm_getXP_0) (JR.send (DisplayInfoSingleton.jm_getInstance_0) jm_getLastWidth_0))) (JR.send _terrainTiledLayer jm_getWidth_0)) (< _x 0)) (or (> (JR.send _terrainTiledLayer jm_getXP_0) 0) (> _x 0)))))))))
(define (PlayerTopViewCharacterBehavior.jclassValue) PlayerTopViewCharacterBehavior%)
(JR.registerType "PlayerTopViewCharacterBehavior" PlayerTopViewCharacterBehavior%)

(JR.registerClass! PlayerTopViewCharacterBehavior% TopViewCharacterBehavior% #f)

(define (PlayerTopViewCharacterBehavior.jinit_0 this)
  (TopViewCharacterBehavior.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
  (void))
(define (PlayerTopViewCharacterBehavior.jnew_0)
  (JR.clinitChain TopViewCharacterBehavior%)
  (define this (new PlayerTopViewCharacterBehavior% [jclass "PlayerTopViewCharacterBehavior"]))
  (PlayerTopViewCharacterBehavior.jinit_0 this)
  this)



