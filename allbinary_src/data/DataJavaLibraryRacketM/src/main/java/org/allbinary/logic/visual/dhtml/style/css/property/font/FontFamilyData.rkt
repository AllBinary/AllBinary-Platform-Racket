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
;; package org.allbinary.logic.visual.dhtml.style.css.property.font

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define FontFamilyData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyData")
    (field [f_NAME JR.null])
    (field [f_VALUE JR.null])))
(define (FontFamilyData.jclassValue) FontFamilyData%)
(JR.registerType "FontFamilyData" FontFamilyData%)

(define FontFamilyData.jcell_instance 'jnone)
(define (FontFamilyData.jstatic_instance)
  (when (eq? FontFamilyData.jcell_instance 'jnone) (set! FontFamilyData.jcell_instance (FontFamilyData.jnew_0)))
  FontFamilyData.jcell_instance)
(define (FontFamilyData.jsetstatic_instance value) (set! FontFamilyData.jcell_instance value))

(define (FontFamilyData.jinit_0 this)
    (set-field! f_NAME this "FONT_FAMILY_NAME")
    (set-field! f_VALUE this "font-family")
    (let ()
      (let/ec jreturn (void))))
(define (FontFamilyData.jnew_0)
  (define this (new FontFamilyData% [jclass "FontFamilyData"]))
  (FontFamilyData.jinit_0 this)
  this)

(define (FontFamilyData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FontFamilyData.jstatic_instance)))))



