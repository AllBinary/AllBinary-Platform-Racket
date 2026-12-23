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
  "./GraphicsItemInterfaceFactoryInterface.rkt")
(lazy-require ["./LinesGraphicItem.rkt" (LinesGraphicItem.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./GraphicsItemInterfaceFactoryInterface.rkt"))

(define LinesGraphicItemFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItemFactory")
    (define/public (jm_getInstance_1 _canvasJPanel)
    (let ()
      (let/ec jreturn
        (jreturn (LinesGraphicItem.jnew_0)))))))
(define (LinesGraphicItemFactory.jclassValue) LinesGraphicItemFactory%)
(JR.registerType "LinesGraphicItemFactory" LinesGraphicItemFactory%)

(define (LinesGraphicItemFactory.jinit_0 this)
  (void))
(define (LinesGraphicItemFactory.jnew_0)
  (define this (new LinesGraphicItemFactory% [jclass "LinesGraphicItemFactory"]))
  (LinesGraphicItemFactory.jinit_0 this)
  this)



