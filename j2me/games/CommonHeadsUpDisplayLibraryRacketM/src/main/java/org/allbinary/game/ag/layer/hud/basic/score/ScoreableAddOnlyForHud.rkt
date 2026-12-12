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
  "../../../../../../../../org/allbinary/game/score/Scoreable.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/game/score/Scoreable.rkt"))

(define ScoreableAddOnlyForHud%
  (class Scoreable%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.ag.layer.hud.basic.score.ScoreableAddOnlyForHud")
    (field [f_scoreHudWidget JR.null])
    (define/override (jm_removePoints_1 _points)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_addPoints_1 _points)
    (let ()
      (let/ec jreturn
        (super jm_addPoints_1 _points)
        (JR.send (JR.send this jm_getScoreHudWidget_0) jm_add_1 _points))))
    (define/public (jm_getScoreHudWidget_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_scoreHudWidget this)))))))
(define (ScoreableAddOnlyForHud.jclassValue) ScoreableAddOnlyForHud%)
(JR.registerType "ScoreableAddOnlyForHud" ScoreableAddOnlyForHud%)

(JR.registerClass! ScoreableAddOnlyForHud% Scoreable% #f)

(define (ScoreableAddOnlyForHud.jinit_1 this _scoreVectorGraphic)
  (Scoreable.jinit_1 this 0)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_scoreHudWidget this _scoreVectorGraphic)
        (JR.send (JR.send this jm_getScoreHudWidget_0) jm_set_1 0))))
(define (ScoreableAddOnlyForHud.jnew_1 _scoreVectorGraphic)
  (JR.clinitChain Scoreable%)
  (define this (new ScoreableAddOnlyForHud% [jclass "ScoreableAddOnlyForHud"]))
  (ScoreableAddOnlyForHud.jinit_1 this _scoreVectorGraphic)
  this)



