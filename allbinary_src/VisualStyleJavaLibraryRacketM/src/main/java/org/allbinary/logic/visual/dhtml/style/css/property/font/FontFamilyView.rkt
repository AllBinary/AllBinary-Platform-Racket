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
  "../../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../../org/allbinary/logic/visual/dhtml/style/css/property/CssPropertyView.rkt")
(lazy-require ["../../../../../../../../../org/allbinary/logic/visual/dhtml/style/css/property/CssProperty.rkt" (CssProperty.jnew_1)])
(lazy-require ["./FontFamilyData.rkt" (FontFamilyData.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../../org/allbinary/logic/visual/dhtml/style/css/property/CssPropertyView.rkt"))

(define FontFamilyView%
  (class CssPropertyView%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyView")))
(define (FontFamilyView.jclassValue) FontFamilyView%)
(JR.registerType "FontFamilyView" FontFamilyView%)

(JR.registerClass! FontFamilyView% CssPropertyView% #f)

(define (FontFamilyView.jinit_0 this)
  (CssPropertyView.jinit_1 this (CssProperty.jnew_1 (JR.get-field f_VALUE (FontFamilyData.jm_getInstance_0))))
    (let ()
      (let/ec jreturn
        (void))))
(define (FontFamilyView.jnew_0)
  (JR.clinitChain CssPropertyView%)
  (define this (new FontFamilyView% [jclass "FontFamilyView"]))
  (FontFamilyView.jinit_0 this)
  this)

(define (FontFamilyView.jinit_1 this _node)
  (CssPropertyView.jinit_1 this (CssProperty.jnew_1 _node))
    (let ()
      (let/ec jreturn
        (void))))
(define (FontFamilyView.jnew_1 _node)
  (JR.clinitChain CssPropertyView%)
  (define this (new FontFamilyView% [jclass "FontFamilyView"]))
  (FontFamilyView.jinit_1 this _node)
  this)



