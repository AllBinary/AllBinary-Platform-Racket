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
;; package org.allbinary.game.layer.hud.basic

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./HealthGraphic.rkt")
(lazy-require ["../../../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../../../org/allbinary/image/ImageCacheFactory.rkt" (ImageCacheFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define ImageHealthGraphic%
  (class HealthGraphic%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.hud.basic.ImageHealthGraphic")
    (field [f_image JR.null])
    (define/public (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawImage_4 (vector-ref (JR.get-field f_image this) (JR.get-field f_max this)) (JR.get-field f_x this) (JR.get-field f_y this) (Anchor.jstatic_TOP_LEFT)))))))
(define (ImageHealthGraphic.jclassValue) ImageHealthGraphic%)
(JR.registerType "ImageHealthGraphic" ImageHealthGraphic%)

(define (ImageHealthGraphic.jinit_4 this _animationInterface _healthInterface _location _direction)
  (JR.superInit this 'jsuper_4 _animationInterface _healthInterface _location _direction)
    
    (let ([_imageCacheFactory JR.null][_numOfHealth JR.null][_index JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_image this (JR.newArray JR.null (JR.send (JR.get-field f_healthInterface this) jm_getMaxHealth_0)))
        (set! _imageCacheFactory (ImageCacheFactory.jm_getInstance_0))
        (begin
            (set! _numOfHealth 0)
            (let/ec jbreak (let jloop () (when (<= _numOfHealth (JR.get-field f_max this))
                (let/ec jcontinue
            (vector-set! (JR.get-field f_image this) _numOfHealth (JR.send _imageCacheFactory jm_get_3 this (JR.i32 (+ _numOfHealth (JR.i32 (* 1 10)))) 10)))
                (set! _numOfHealth (JR.i32 (+ _numOfHealth 1))) (jloop)))))
        (begin
            (set! _numOfHealth 0)
            (let/ec jbreak (let jloop () (when (<= _numOfHealth (JR.get-field f_max this))
                (let/ec jcontinue
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _numOfHealth)
                    (let/ec jcontinue
                (JR.send (JR.get-field f_animationInterface this) jm_paint_3 (JR.send (vector-ref (JR.get-field f_image this) _numOfHealth) jm_getGraphics_0) (JR.i32 (* _numOfHealth 10)) 0))
                    (set! _index (JR.i32 (+ _index 1))) (jloop))))))
                (set! _numOfHealth (JR.i32 (+ _numOfHealth 1))) (jloop))))))))
(define (ImageHealthGraphic.jnew_4 _animationInterface _healthInterface _location _direction)
  (define this (new ImageHealthGraphic% [jclass "ImageHealthGraphic"]))
  (ImageHealthGraphic.jinit_4 this _animationInterface _healthInterface _location _direction)
  this)



