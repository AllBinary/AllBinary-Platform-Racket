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
;; package org.allbinary.logic.visual.dhtml.style

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define StyleData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.StyleData")
    (field [f_NAME JR.null])
    (field [f_NAMEMAXLEN 0])))
(define (StyleData.jclassValue) StyleData%)
(JR.registerType "StyleData" StyleData%)

(define StyleData.jcell_instance 'jnone)
(define (StyleData.jstatic_instance)
  (when (eq? StyleData.jcell_instance 'jnone) (set! StyleData.jcell_instance (StyleData.jnew_0)))
  StyleData.jcell_instance)
(define (StyleData.jsetstatic_instance value) (set! StyleData.jcell_instance value))

(define (StyleData.jinit_0 this)
    (set-field! f_NAME this "STYLE_NAME")
    (set-field! f_NAMEMAXLEN this 255)
    (let ()
      (let/ec jreturn (void))))
(define (StyleData.jnew_0)
  (define this (new StyleData% [jclass "StyleData"]))
  (StyleData.jinit_0 this)
  this)

(define (StyleData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StyleData.jstatic_instance)))))



