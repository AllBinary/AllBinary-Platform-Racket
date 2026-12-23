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
;; package org.allbinary.game.ag.ai

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/game/ai/BasicAI.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/game/ai/BasicAI.rkt"))

(define BoundBounceAI%
  (class BasicAI%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.ai.BoundBounceAI")
    (field [f_currentRelativeAngle 0])
    (field [f_layerBounds JR.null])
    (field [f_boundsVisitorInterface JR.null])
    (define/public (jm_paint_1 _graphics)
    (let ([_rectange JR.null])
      (let/ec jreturn
        (set! _rectange (JR.send (JR.get-field f_layerBounds this) jm_getRectangleP_0))
        (JR.send _graphics jm_drawRect_4 (JR.send (JR.send _rectange jm_getPoint_0) jm_getX_0) (JR.send (JR.send _rectange jm_getPoint_0) jm_getY_0) (JR.send _rectange jm_getWidth_0) (JR.send _rectange jm_getHeight_0)))))
    (define/override (jm_processAI_1 _allBinaryLayerManager)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_layerBounds this) jm_visit_1 (JR.get-field f_boundsVisitorInterface this)))))))
(define (BoundBounceAI.jclassValue) BoundBounceAI%)
(JR.registerType "BoundBounceAI" BoundBounceAI%)

(JR.registerClass! BoundBounceAI% BasicAI% #f)

(define (BoundBounceAI.jinit_4 this _ownerLayerInterface _gameInput _layerBounds _boundsVisitorInterface)
  (BasicAI.jinit_2 this _ownerLayerInterface _gameInput)
    (set-field! f_currentRelativeAngle this 0)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_layerBounds this _layerBounds)
        (JR.set-field! f_boundsVisitorInterface this _boundsVisitorInterface))))
(define (BoundBounceAI.jnew_4 _ownerLayerInterface _gameInput _layerBounds _boundsVisitorInterface)
  (JR.clinitChain BasicAI%)
  (define this (new BoundBounceAI% [jclass "BoundBounceAI"]))
  (BoundBounceAI.jinit_4 this _ownerLayerInterface _gameInput _layerBounds _boundsVisitorInterface)
  this)



