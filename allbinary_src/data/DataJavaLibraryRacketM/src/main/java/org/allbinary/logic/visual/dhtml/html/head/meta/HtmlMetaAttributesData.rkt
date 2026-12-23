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

(define HtmlMetaAttributesData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributesData")
    (field [f_NAME_VALUE JR.null])
    (field [f_HTTP_EQUIV_VALUE JR.null])))
(define (HtmlMetaAttributesData.jclassValue) HtmlMetaAttributesData%)
(JR.registerType "HtmlMetaAttributesData" HtmlMetaAttributesData%)

(define HtmlMetaAttributesData.jcell_instance 'jnone)
(define (HtmlMetaAttributesData.jstatic_instance)
  (when (eq? HtmlMetaAttributesData.jcell_instance 'jnone) (set! HtmlMetaAttributesData.jcell_instance (HtmlMetaAttributesData.jnew_0)))
  HtmlMetaAttributesData.jcell_instance)
(define (HtmlMetaAttributesData.jsetstatic_instance value) (set! HtmlMetaAttributesData.jcell_instance value))

(define (HtmlMetaAttributesData.jinit_0 this)
    (set-field! f_NAME_VALUE this "name")
    (set-field! f_HTTP_EQUIV_VALUE this "http-equiv")
    (let ()
      (let/ec jreturn (void))))
(define (HtmlMetaAttributesData.jnew_0)
  (define this (new HtmlMetaAttributesData% [jclass "HtmlMetaAttributesData"]))
  (HtmlMetaAttributesData.jinit_0 this)
  this)

(define (HtmlMetaAttributesData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HtmlMetaAttributesData.jstatic_instance)))))



