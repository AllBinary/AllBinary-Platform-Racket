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
;; package org.allbinary.game.ag.layer.pickup.health

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "../../../../../../../org/allbinary/game/health/HealthVisitorInterface.rkt"
  "../../../../../../../org/allbinary/layer/AllBinaryLayer.rkt")
(lazy-require ["../../../../../../../org/allbinary/graphics/PointFactory.rkt" (PointFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/graphics/Rectangle.rkt" (Rectangle.jnew_3)])
(lazy-require ["../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../org/allbinary/view/ViewPosition.rkt" (ViewPosition.jm_getInstanceD_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../org/allbinary/layer/AllBinaryLayer.rkt"))
(provide (all-from-out "../../../../../../../org/allbinary/game/health/HealthVisitorInterface.rkt"))

(define HealLayer%
  (class AllBinaryLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.pickup.health.HealLayer")
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_visit_1 _healthInterface)
    (let ()
      (let/ec jreturn
        (if (JR.send _healthInterface jm_isAlive_0)
            (begin
            (JR.send _healthInterface jm_healMax_0))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Heal attempt on dead: Does not currently occur" this "visit"))))))))
(define (HealLayer.jclassValue) HealLayer%)
(JR.registerType "HealLayer" HealLayer%)

(JR.registerClass! HealLayer% AllBinaryLayer% #f)

(define (HealLayer.jinit_0 this)
  (AllBinaryLayer.jinit_3 this (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)) (Rectangle.jnew_3 (JR.get-field f_ZERO_ZERO (PointFactory.jm_getInstance_0)) 0 0) (ViewPosition.jm_getInstanceD_0))
    (let ()
      (let/ec jreturn
        (void))))
(define (HealLayer.jnew_0)
  (JR.clinitChain AllBinaryLayer%)
  (define this (new HealLayer% [jclass "HealLayer"]))
  (HealLayer.jinit_0 this)
  this)



