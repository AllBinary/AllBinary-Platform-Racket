#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.graphics.displayable.screen

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/graphics/paint/NullPaintable.rkt" (NullPaintable.jm_getInstance_0)])
(provide (all-defined-out))

(define AboutPaintableFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.displayable.screen.AboutPaintableFactory")
    (field [f_paintableArray JR.null])))
(define (AboutPaintableFactory.jclassValue) AboutPaintableFactory%)
(JR.registerType "AboutPaintableFactory" AboutPaintableFactory%)

(define AboutPaintableFactory.jcell_instance 'jnone)
(define (AboutPaintableFactory.jstatic_instance)
  (when (eq? AboutPaintableFactory.jcell_instance 'jnone) (set! AboutPaintableFactory.jcell_instance (AboutPaintableFactory.jnew_0)))
  AboutPaintableFactory.jcell_instance)
(define (AboutPaintableFactory.jsetstatic_instance value) (set! AboutPaintableFactory.jcell_instance value))

(define (AboutPaintableFactory.jinit_0 this)
    (set-field! f_paintableArray this (vector (NullPaintable.jm_getInstance_0)))
  (void))
(define (AboutPaintableFactory.jnew_0)
  (define this (new AboutPaintableFactory% [jclass "AboutPaintableFactory"]))
  (AboutPaintableFactory.jinit_0 this)
  this)

(define (AboutPaintableFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (AboutPaintableFactory.jstatic_instance)))))



