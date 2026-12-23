#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
  "../../../../org/allbinary/graphics/form/item/ABCustomItem.rkt"
  "../../../../org/allbinary/graphics/form/item/ABCustomItemInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/graphics/form/item/ABCustomItem.rkt"))
(provide (all-from-out "../../../../org/allbinary/graphics/form/item/ABCustomItemInterface.rkt"))

(define TileLayerItem%
  (class ABCustomItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.TileLayerItem")
    (field [f_tiledLayer JR.null])
    (define/override (jm_setOwner_1 _owner)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getMinimumWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_tiledLayer this) jm_getWidth_0)))))
    (define/override (jm_getMinimumHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_tiledLayer this) jm_getHeight_0)))))
    (define/public (jm_getMinContentHeight_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_tiledLayer this) jm_getHeight_0)))))
    (define/public (jm_getMinContentWidth_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_tiledLayer this) jm_getWidth_0)))))
    (define/public (jm_getPrefContentHeight_1 _width)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_tiledLayer this) jm_getHeight_0)))))
    (define/public (jm_getPrefContentWidth_1 _height)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_tiledLayer this) jm_getWidth_0)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_tiledLayer this) jm_setPosition_3 _x _y (JR.send (JR.get-field f_tiledLayer this) jm_getZP_0))
        (JR.send (JR.get-field f_tiledLayer this) jm_paint_1 _graphics))))
    (define/override (jm_paintUnselected_3 _graphics _x _y)
    (let ()
      (let/ec jreturn (void))))
    (define/override (jm_getLabel_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getLabel_0)))))))
(define (TileLayerItem.jclassValue) TileLayerItem%)
(JR.registerType "TileLayerItem" TileLayerItem%)

(JR.registerClass! TileLayerItem% ABCustomItem% #f)

(define (TileLayerItem.jinit_6 this _label _tiledLayer _layout _altText _backgroundBasicColor _foregroundBasicColor)
  (ABCustomItem.jinit_3 this _label _backgroundBasicColor _foregroundBasicColor)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_tiledLayer this _tiledLayer))))
(define (TileLayerItem.jnew_6 _label _tiledLayer _layout _altText _backgroundBasicColor _foregroundBasicColor)
  (JR.clinitChain ABCustomItem%)
  (define this (new TileLayerItem% [jclass "TileLayerItem"]))
  (TileLayerItem.jinit_6 this _label _tiledLayer _layout _altText _backgroundBasicColor _foregroundBasicColor)
  this)



