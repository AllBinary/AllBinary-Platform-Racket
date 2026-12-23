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
(lazy-require ["./SelectionTool.rkt" (SelectionTool.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./GraphicsItemInterfaceFactoryInterface.rkt"))

(define SelectionToolFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.j2me.workarea.tools.SelectionToolFactory")
    (define/public (jm_getInstance_1 _canvasJPanel)
    (let ()
      (let/ec jreturn
        (jreturn (SelectionTool.jnew_1 _canvasJPanel)))))))
(define (SelectionToolFactory.jclassValue) SelectionToolFactory%)
(JR.registerType "SelectionToolFactory" SelectionToolFactory%)

(define (SelectionToolFactory.jinit_0 this)
  (void))
(define (SelectionToolFactory.jnew_0)
  (define this (new SelectionToolFactory% [jclass "SelectionToolFactory"]))
  (SelectionToolFactory.jinit_0 this)
  this)



