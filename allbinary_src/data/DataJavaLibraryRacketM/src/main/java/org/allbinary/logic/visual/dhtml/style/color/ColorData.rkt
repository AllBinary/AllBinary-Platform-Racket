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
;; package org.allbinary.logic.visual.dhtml.style.color

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ColorData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.color.ColorData")
    (field [f_NAME JR.null])))
(define (ColorData.jclassValue) ColorData%)
(JR.registerType "ColorData" ColorData%)

(define ColorData.jcell_instance 'jnone)
(define (ColorData.jstatic_instance)
  (when (eq? ColorData.jcell_instance 'jnone) (set! ColorData.jcell_instance (ColorData.jnew_0)))
  ColorData.jcell_instance)
(define (ColorData.jsetstatic_instance value) (set! ColorData.jcell_instance value))

(define (ColorData.jinit_0 this)
    (set-field! f_NAME this "COLOR_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (ColorData.jnew_0)
  (define this (new ColorData% [jclass "ColorData"]))
  (ColorData.jinit_0 this)
  this)

(define (ColorData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ColorData.jstatic_instance)))))



