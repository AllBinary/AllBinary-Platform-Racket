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
  "../../../../../../allbinary_java.rkt")
(lazy-require ["./PointsDomUtil.rkt" (PointsDomUtil.jm_getInstance_0)])
(lazy-require ["./LinesGraphicItem.rkt" (LinesGraphicItem.jnew_1)])
(provide (all-defined-out))

(define GraphicItemBuilder%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.GraphicItemBuilder")))
(define (GraphicItemBuilder.jclassValue) GraphicItemBuilder%)
(JR.registerType "GraphicItemBuilder" GraphicItemBuilder%)

(define (GraphicItemBuilder.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GraphicItemBuilder.jnew_0)
  (define this (new GraphicItemBuilder% [jclass "GraphicItemBuilder"]))
  (GraphicItemBuilder.jinit_0 this)
  this)

(define (GraphicItemBuilder.jm_getInstance_1 _node)
    (let ([_graphicItemName JR.null])
      (let/ec jreturn
        (set! _graphicItemName (JR.send _node jm_getNodeName_0))
        (if (eq? (JR.compareTo _graphicItemName (JR.get-field f_LINES (PointsDomUtil.jm_getInstance_0))) 0)
            (begin
            (jreturn (LinesGraphicItem.jnew_1 _node)))
            (begin
            (raise (JR.newException "Exception" (JR.concat "Graphic Item Does Not Exist: " _graphicItemName))))))))



