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
;; package org.allbinary.logic.visual.dhtml.html.head.meta

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define HtmlMetaAttributeValuesData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeValuesData")
    (field [f_ABSTRACT JR.null])
    (field [f_DESCRIPTION JR.null])
    (field [f_KEYWORDS JR.null])))
(define (HtmlMetaAttributeValuesData.jclassValue) HtmlMetaAttributeValuesData%)
(JR.registerType "HtmlMetaAttributeValuesData" HtmlMetaAttributeValuesData%)

(define HtmlMetaAttributeValuesData.jcell_instance 'jnone)
(define (HtmlMetaAttributeValuesData.jstatic_instance)
  (when (eq? HtmlMetaAttributeValuesData.jcell_instance 'jnone) (set! HtmlMetaAttributeValuesData.jcell_instance (HtmlMetaAttributeValuesData.jnew_0)))
  HtmlMetaAttributeValuesData.jcell_instance)
(define (HtmlMetaAttributeValuesData.jsetstatic_instance value) (set! HtmlMetaAttributeValuesData.jcell_instance value))

(define (HtmlMetaAttributeValuesData.jinit_0 this)
    (set-field! f_ABSTRACT this "abstract")
    (set-field! f_DESCRIPTION this "description")
    (set-field! f_KEYWORDS this "keywords")
    (let ()
      (let/ec jreturn (void))))
(define (HtmlMetaAttributeValuesData.jnew_0)
  (define this (new HtmlMetaAttributeValuesData% [jclass "HtmlMetaAttributeValuesData"]))
  (HtmlMetaAttributeValuesData.jinit_0 this)
  this)

(define (HtmlMetaAttributeValuesData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HtmlMetaAttributeValuesData.jstatic_instance)))))



