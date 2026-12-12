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
;; package org.allbinary.game.ag.layer.hud.basic.score

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../org/allbinary/game/ag/layer/hud/basic/NumberStringHud.rkt")
(lazy-require ["../../../../../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/game/ag/layer/hud/basic/NumberStringHud.rkt"))

(define ScoreHudWidget%
  (class NumberStringHud%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.hud.basic.score.ScoreHudWidget")
    (define/override (jm_updateMeasurement_1 _graphics)
    (let ([_font JR.null])
      (let/ec jreturn
        (set! _font (JR.send _graphics jm_getFont_0))
        (JR.set-field! f_updateMaxWidth this (JR.i32 (* (JR.send _font jm_getSize_0) 5)))
        (super jm_updateMeasurement_1 _graphics))))))
(define (ScoreHudWidget.jclassValue) ScoreHudWidget%)
(JR.registerType "ScoreHudWidget" ScoreHudWidget%)

(JR.registerClass! ScoreHudWidget% NumberStringHud% #f)

(define (ScoreHudWidget.jinit_5 this _maxscore _location _direction _bufferZone _basicColor)
  (NumberStringHud.jinit_6 this "Pts " _maxscore _location _direction _bufferZone _basicColor)
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_updateMaxHeight this 14))))
(define (ScoreHudWidget.jnew_5 _maxscore _location _direction _bufferZone _basicColor)
  (JR.clinitChain NumberStringHud%)
  (define this (new ScoreHudWidget% [jclass "ScoreHudWidget"]))
  (ScoreHudWidget.jinit_5 this _maxscore _location _direction _bufferZone _basicColor)
  this)

(define (ScoreHudWidget.jm_getInstance_3 _maxscore _location _direction)
  (JR.clinitChain NumberStringHud%)
    (let ()
      (let/ec jreturn
        (jreturn (ScoreHudWidget.jnew_5 _maxscore _location _direction 2 (JR.get-field f_GREY (BasicColorFactory.jm_getInstance_0)))))))



