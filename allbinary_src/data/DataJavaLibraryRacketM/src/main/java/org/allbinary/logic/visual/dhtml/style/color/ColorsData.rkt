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

(define ColorsData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.color.ColorsData")
    (field [f_NAME JR.null])))
(define (ColorsData.jclassValue) ColorsData%)
(JR.registerType "ColorsData" ColorsData%)

(define ColorsData.jcell_instance 'jnone)
(define (ColorsData.jstatic_instance)
  (when (eq? ColorsData.jcell_instance 'jnone) (set! ColorsData.jcell_instance (ColorsData.jnew_0)))
  ColorsData.jcell_instance)
(define (ColorsData.jsetstatic_instance value) (set! ColorsData.jcell_instance value))

(define (ColorsData.jinit_0 this)
    (set-field! f_NAME this "COLORS_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (ColorsData.jnew_0)
  (define this (new ColorsData% [jclass "ColorsData"]))
  (ColorsData.jinit_0 this)
  this)

(define (ColorsData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ColorsData.jstatic_instance)))))



