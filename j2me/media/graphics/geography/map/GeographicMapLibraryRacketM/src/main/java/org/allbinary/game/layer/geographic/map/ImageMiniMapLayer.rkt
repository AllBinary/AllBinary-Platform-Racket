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
;; package org.allbinary.game.layer.geographic.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./MiniMapLayer.rkt")
(lazy-require ["../../../../../../javax/microedition/lcdui/NullImage.rkt" (NullImage.jstatic_NULL_IMAGE)])
(lazy-require ["../../../../../../org/allbinary/graphics/Anchor.rkt" (Anchor.jstatic_TOP_LEFT)])
(lazy-require ["../../../../../../org/allbinary/image/PaintableToImageUtil.rkt" (PaintableToImageUtil.jm_getImage_3)])
(provide (all-defined-out))
(provide (all-from-out "./MiniMapLayer.rkt"))

(define ImageMiniMapLayer%
  (class MiniMapLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geographic.map.ImageMiniMapLayer")
    (field [f_image JR.null])
    (field [f_anchor 0])
    (define/override (jm_init_0)
    (let ([_aWidth JR.null][_aHeight JR.null])
      (let/ec jreturn
        (set! _aWidth (JR.send (JR.get-field f_allBinaryTiledLayer this) jm_getWidth_0))
        (set! _aHeight (JR.send (JR.get-field f_allBinaryTiledLayer this) jm_getHeight_0))
        (JR.set-field! f_image this (PaintableToImageUtil.jm_getImage_3 (JR.get-field f_allBinaryTiledLayer this) _aWidth _aHeight)))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send _graphics jm_drawImage_4 (JR.get-field f_image this) (JR.get-field f_x this) (JR.get-field f_y this) (JR.get-field f_anchor this))
        (JR.send this jm_paintDots_1 _graphics))))))
(define (ImageMiniMapLayer.jclassValue) ImageMiniMapLayer%)
(JR.registerType "ImageMiniMapLayer" ImageMiniMapLayer%)

(JR.registerClass! ImageMiniMapLayer% MiniMapLayer% #f)

(define (ImageMiniMapLayer.jinit_2 this _geographicMapInterface _viewPosition)
  (MiniMapLayer.jinit_2 this _geographicMapInterface _viewPosition)
    (set-field! f_image this (NullImage.jstatic_NULL_IMAGE))
    (set-field! f_anchor this (Anchor.jstatic_TOP_LEFT))
    (let ()
      (let/ec jreturn
        (void))))
(define (ImageMiniMapLayer.jnew_2 _geographicMapInterface _viewPosition)
  (JR.clinitChain MiniMapLayer%)
  (define this (new ImageMiniMapLayer% [jclass "ImageMiniMapLayer"]))
  (ImageMiniMapLayer.jinit_2 this _geographicMapInterface _viewPosition)
  this)



