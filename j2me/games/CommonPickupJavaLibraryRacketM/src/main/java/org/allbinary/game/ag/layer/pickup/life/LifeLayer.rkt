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
;; package org.allbinary.game.ag.layer.pickup.life

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/game/ag/life/LifeVisitorInterface.rkt"
  "../../../../../../../org/allbinary/layer/AllBinaryLayer.rkt")
(lazy-require ["../../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/view/ViewPosition.rkt" (ViewPosition.jm_getInstanceD_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/layer/AllBinaryLayer.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/game/ag/life/LifeVisitorInterface.rkt"))

(define LifeLayer%
  (class AllBinaryLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.life.LifeLayer")
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_visit_1 _lifeInterface)
    (let ()
      (let/ec jreturn
        (JR.send _lifeInterface jm_add_1 (JR.castIntegral 'SHORT 1)))))))
(define (LifeLayer.jclassValue) LifeLayer%)
(JR.registerType "LifeLayer" LifeLayer%)

(JR.registerClass! LifeLayer% AllBinaryLayer% #f)

(define (LifeLayer.jinit_0 this)
  (AllBinaryLayer.jinit_3 this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) 0 0) (ViewPosition.jm_getInstanceD_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (LifeLayer.jnew_0)
  (JR.clinitChain AllBinaryLayer%)
  (define this (new LifeLayer% [jclass "LifeLayer"]))
  (LifeLayer.jinit_0 this)
  this)



