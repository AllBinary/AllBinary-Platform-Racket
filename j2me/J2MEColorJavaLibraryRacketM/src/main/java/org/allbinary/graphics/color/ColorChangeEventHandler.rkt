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
;; package org.allbinary.graphics.color

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/logic/util/event/handler/BasicEventHandler.rkt"))

(define ColorChangeEventHandler%
  (class BasicEventHandler%
    (super-new)))
(define (ColorChangeEventHandler.jclassValue) ColorChangeEventHandler%)

(define ColorChangeEventHandler.jcell_eventHandler 'jnone)
(define (ColorChangeEventHandler.jstatic_eventHandler)
  (when (eq? ColorChangeEventHandler.jcell_eventHandler 'jnone) (set! ColorChangeEventHandler.jcell_eventHandler (ColorChangeEventHandler.jnew_0)))
  ColorChangeEventHandler.jcell_eventHandler)
(define (ColorChangeEventHandler.jsetstatic_eventHandler value) (set! ColorChangeEventHandler.jcell_eventHandler value))

(define (ColorChangeEventHandler.jinit_0 this)
  (BasicEventHandler.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ColorChangeEventHandler.jnew_0)
  (define this (new ColorChangeEventHandler% [jclass "ColorChangeEventHandler"]))
  (ColorChangeEventHandler.jinit_0 this)
  this)

(define (ColorChangeEventHandler.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ColorChangeEventHandler.jstatic_eventHandler)))))



