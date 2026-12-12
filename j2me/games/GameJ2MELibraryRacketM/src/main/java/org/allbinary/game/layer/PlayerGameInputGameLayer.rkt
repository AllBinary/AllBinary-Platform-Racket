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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/game/input/PlayerGameInputCompositeInterface.rkt"
  "./AllBinaryGameLayer.rkt")
(lazy-require ["../../../../org/allbinary/game/input/PlayerGameInput.rkt" (PlayerGameInput.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../org/allbinary/graphics/displayable/CanvasStrings.rkt" (CanvasStrings.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/view/StaticViewPosition.rkt" (StaticViewPosition.jnew_3)])
(provide (all-defined-out))
(provide (all-from-out "./AllBinaryGameLayer.rkt"))
(provide (all-from-out "../../../../org/allbinary/game/input/PlayerGameInputCompositeInterface.rkt"))

(define PlayerGameInputGameLayer%
  (class AllBinaryGameLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.PlayerGameInputGameLayer")
    (field [f_playerGameInput JR.null])
    (define/public (jm_getPlayerGameInput_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_playerGameInput this)))))
    (define/public (jm_initInputProcessors_0)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_processInput_1 _myManager)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))))
(define (PlayerGameInputGameLayer.jclassValue) PlayerGameInputGameLayer%)
(JR.registerType "PlayerGameInputGameLayer" PlayerGameInputGameLayer%)

(JR.registerClass! PlayerGameInputGameLayer% AllBinaryGameLayer% #f)

(define (PlayerGameInputGameLayer.jinit_1 this _playerInputId)
  (AllBinaryGameLayer.jinit_3 this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) 0 0) (StaticViewPosition.jnew_3 0 0 0))
    
    (let ([_canvasStrings JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_playerGameInput this (PlayerGameInput.jnew_3 (JR.send this jm_getGameKeyEventList_0) (BasicArrayListD.jnew_0) _playerInputId))
        (set! _canvasStrings (CanvasStrings.jm_getInstance_0))
        (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Danger Danger Danger: Should Not Be Called Except For Testing Input" this (JR.get-field f_PAINT _canvasStrings)))))
(define (PlayerGameInputGameLayer.jnew_1 _playerInputId)
  (JR.clinitChain AllBinaryGameLayer%)
  (define this (new PlayerGameInputGameLayer% [jclass "PlayerGameInputGameLayer"]))
  (PlayerGameInputGameLayer.jinit_1 this _playerInputId)
  this)



