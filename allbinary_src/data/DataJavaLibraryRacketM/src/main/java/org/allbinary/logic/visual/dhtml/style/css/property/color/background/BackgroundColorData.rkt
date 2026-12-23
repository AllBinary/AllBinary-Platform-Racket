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
;; package org.allbinary.logic.visual.dhtml.style.css.property.color.background

(require racket/class racket/lazy-require
  "../../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BackgroundColorData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.color.background.BackgroundColorData")
    (field [f_VALUE JR.null])))
(define (BackgroundColorData.jclassValue) BackgroundColorData%)
(JR.registerType "BackgroundColorData" BackgroundColorData%)

(define BackgroundColorData.jcell_instance 'jnone)
(define (BackgroundColorData.jstatic_instance)
  (when (eq? BackgroundColorData.jcell_instance 'jnone) (set! BackgroundColorData.jcell_instance (BackgroundColorData.jnew_0)))
  BackgroundColorData.jcell_instance)
(define (BackgroundColorData.jsetstatic_instance value) (set! BackgroundColorData.jcell_instance value))

(define (BackgroundColorData.jinit_0 this)
    (set-field! f_VALUE this "background-color")
    (let ()
      (let/ec jreturn (void))))
(define (BackgroundColorData.jnew_0)
  (define this (new BackgroundColorData% [jclass "BackgroundColorData"]))
  (BackgroundColorData.jinit_0 this)
  this)

(define (BackgroundColorData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (BackgroundColorData.jstatic_instance)))))



