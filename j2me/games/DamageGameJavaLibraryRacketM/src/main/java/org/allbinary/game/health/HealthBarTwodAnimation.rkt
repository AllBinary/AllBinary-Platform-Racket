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
;; package org.allbinary.game.health

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./HealthBarAnimation.rkt")
(provide (all-defined-out))
(provide (all-from-out "./HealthBarAnimation.rkt"))

(define HealthBarTwodAnimation%
  (class HealthBarAnimation%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.health.HealthBarTwodAnimation")
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_ax JR.null])
      (let/ec jreturn
        (set! _ax (JR.send (JR.send (JR.get-field f_allbinaryLayer this) jm_getViewPosition_0) jm_getX_0))
        (JR.send (JR.get-field f_basicSetColorUtil this) jm_setBasicColorP3_3 _graphics (JR.get-field f_basicColor this) (JR.get-field f_colorP this))
        (JR.send _graphics jm_fillRect_4 _ax (JR.i32 (- (JR.send this jm_getY_0) 1)) (JR.get-field f_x2 this) (JR.get-field f_thickness this)))))))
(define (HealthBarTwodAnimation.jclassValue) HealthBarTwodAnimation%)
(JR.registerType "HealthBarTwodAnimation" HealthBarTwodAnimation%)

(JR.registerClass! HealthBarTwodAnimation% HealthBarAnimation% #f)

(define (HealthBarTwodAnimation.jinit_2 this _layerInterface _location)
  (HealthBarAnimation.jinit_2 this _layerInterface _location)
    (let ()
      (let/ec jreturn
        (void))))
(define (HealthBarTwodAnimation.jnew_2 _layerInterface _location)
  (JR.clinitChain HealthBarAnimation%)
  (define this (new HealthBarTwodAnimation% [jclass "HealthBarTwodAnimation"]))
  (HealthBarTwodAnimation.jinit_2 this _layerInterface _location)
  this)



