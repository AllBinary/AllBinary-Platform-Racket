#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.layer.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/allbinary/graphics/form/item/ABCustomImageItem.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/graphics/form/item/ABCustomImageItem.rkt"))

(define LayerInterfaceFactoryImageItem%
  (class ABCustomImageItem%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem")
    (field [f_animationArray JR.null])
    (field [f_layerInterfaceFactoryInterface JR.null])
    (define/public (jm_getLayerInterfaceFactoryInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_layerInterfaceFactoryInterface this)))))
    (define/override (jm_paintXY_3 _graphics _x _y)
    (let ([_index JR.null])
      (let/ec jreturn
        (super jm_paintXY_3 _graphics _x _y)
        (begin
            (set! _index (JR.length (JR.get-field f_animationArray this)))
            (let/ec jbreak (let jloop () (when (>= (let ([jvalue (JR.i32 (- _index 1))]) (set! _index jvalue) jvalue) 0)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_animationArray this) _index) jm_paintXY_3 _graphics _x _y)) (jloop))))))))))
(define (LayerInterfaceFactoryImageItem.jclassValue) LayerInterfaceFactoryImageItem%)
(JR.registerType "LayerInterfaceFactoryImageItem" LayerInterfaceFactoryImageItem%)

(JR.registerClass! LayerInterfaceFactoryImageItem% ABCustomImageItem% #f)

(define (LayerInterfaceFactoryImageItem.jinit_7 this _label _img _layout _altText _basicColor _animationArray _layerInterfaceFactoryInterface)
  (ABCustomImageItem.jinit_6 this _label _img _layout _altText _basicColor 0)
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_animationArray this _animationArray)
        (JR.set-field! f_layerInterfaceFactoryInterface this _layerInterfaceFactoryInterface))))
(define (LayerInterfaceFactoryImageItem.jnew_7 _label _img _layout _altText _basicColor _animationArray _layerInterfaceFactoryInterface)
  (JR.clinitChain ABCustomImageItem%)
  (define this (new LayerInterfaceFactoryImageItem% [jclass "LayerInterfaceFactoryImageItem"]))
  (LayerInterfaceFactoryImageItem.jinit_7 this _label _img _layout _altText _basicColor _animationArray _layerInterfaceFactoryInterface)
  this)



