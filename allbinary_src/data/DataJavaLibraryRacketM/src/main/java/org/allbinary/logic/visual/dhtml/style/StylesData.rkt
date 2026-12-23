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

(define StylesData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.StylesData")
    (field [f_NAME JR.null])))
(define (StylesData.jclassValue) StylesData%)
(JR.registerType "StylesData" StylesData%)

(define StylesData.jcell_instance 'jnone)
(define (StylesData.jstatic_instance)
  (when (eq? StylesData.jcell_instance 'jnone) (set! StylesData.jcell_instance (StylesData.jnew_0)))
  StylesData.jcell_instance)
(define (StylesData.jsetstatic_instance value) (set! StylesData.jcell_instance value))

(define (StylesData.jinit_0 this)
    (set-field! f_NAME this "STYLES_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (StylesData.jnew_0)
  (define this (new StylesData% [jclass "StylesData"]))
  (StylesData.jinit_0 this)
  this)

(define (StylesData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (StylesData.jstatic_instance)))))



