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
;; package org.allbinary.graphics.j2me.workarea.tools

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt")
(lazy-require ["../../../../../../org/allbinary/log/LOGGING.rkt" (LOGGING.jm_contains_1 LOGGING.jstatic_MENUEVENT)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./SelectionToolFactory.rkt" (SelectionToolFactory.jnew_0)])
(lazy-require ["./LinesGraphicItem.rkt" (LinesGraphicItem.jm_getStaticName_0)])
(lazy-require ["./LinesGraphicItemFactory.rkt" (LinesGraphicItemFactory.jnew_0)])
(lazy-require ["./GraphicItemBuilder.rkt" (GraphicItemBuilder.jm_getInstance_1)])
(provide (all-defined-out))

(define GraphicItemFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory")
    (field [f_graphicItems JR.null])
    (field [f_DEFAULT JR.null])
    (define/public (jm_getInstance_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (string? jp1)))
         ((lambda (_itemName)
    (let ([_graphicsItemInterfaceFactoryInterface JR.null])
      (let/ec jreturn
        (set! _graphicsItemInterfaceFactoryInterface (JR.send (JR.get-field f_graphicItems this) jm_get_1 _itemName))
        (when (JR.null? _graphicsItemInterfaceFactoryInterface)
            (begin
            (set! _graphicsItemInterfaceFactoryInterface (JR.get-field f_DEFAULT this))))
        (jreturn _graphicsItemInterfaceFactoryInterface)))) jp1)]
        [else
         ((lambda (_graphicItemNodeList)
    (let ([_numberOfItems JR.null][_graphicItemHashMap JR.null][_graphicItem JR.null][_index JR.null])
      (let/ec jreturn
        (set! _numberOfItems (JR.send _graphicItemNodeList jm_size_0))
        (set! _graphicItemHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (when (LOGGING.jm_contains_1 (LOGGING.jstatic_MENUEVENT))
            (begin
            (void)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _numberOfItems)
                (let/ec jcontinue
            (set! _graphicItem (GraphicItemBuilder.jm_getInstance_1 (JR.send _graphicItemNodeList jm_get_1 _index)))
            (JR.send _graphicItemHashMap jm_put_2 (JR.send _graphicItem jm_getTreeNode_0) _graphicItem))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _graphicItemHashMap)))) jp1)]))))
(define (GraphicItemFactory.jclassValue) GraphicItemFactory%)
(JR.registerType "GraphicItemFactory" GraphicItemFactory%)

(define GraphicItemFactory.jcell_instance 'jnone)
(define (GraphicItemFactory.jstatic_instance)
  (when (eq? GraphicItemFactory.jcell_instance 'jnone) (set! GraphicItemFactory.jcell_instance (GraphicItemFactory.jnew_0)))
  GraphicItemFactory.jcell_instance)
(define (GraphicItemFactory.jsetstatic_instance value) (set! GraphicItemFactory.jcell_instance value))

(define (GraphicItemFactory.jinit_0 this)
    
    (set-field! f_DEFAULT this (SelectionToolFactory.jnew_0))
    (let ()
      (let/ec jreturn
        (JR.set-field! f_graphicItems this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send (JR.get-field f_graphicItems this) jm_put_2 (LinesGraphicItem.jm_getStaticName_0) (LinesGraphicItemFactory.jnew_0)))))
(define (GraphicItemFactory.jnew_0)
  (define this (new GraphicItemFactory% [jclass "GraphicItemFactory"]))
  (GraphicItemFactory.jinit_0 this)
  this)

(define (GraphicItemFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GraphicItemFactory.jstatic_instance)))))



