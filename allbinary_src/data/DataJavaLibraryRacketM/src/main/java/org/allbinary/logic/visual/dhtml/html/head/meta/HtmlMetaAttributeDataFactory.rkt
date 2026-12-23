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
(lazy-require ["./HtmlMetaAttributeData.rkt" (HtmlMetaAttributeData.jnew_2)])
(provide (all-defined-out))

(define HtmlMetaAttributeDataFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory")
    (field [f_NAME JR.null])
    (field [f_HTTP_EQUIV JR.null])
    (field [f_CONTENT JR.null])))
(define (HtmlMetaAttributeDataFactory.jclassValue) HtmlMetaAttributeDataFactory%)
(JR.registerType "HtmlMetaAttributeDataFactory" HtmlMetaAttributeDataFactory%)

(define HtmlMetaAttributeDataFactory.jcell_instance 'jnone)
(define (HtmlMetaAttributeDataFactory.jstatic_instance)
  (when (eq? HtmlMetaAttributeDataFactory.jcell_instance 'jnone) (set! HtmlMetaAttributeDataFactory.jcell_instance (HtmlMetaAttributeDataFactory.jnew_0)))
  HtmlMetaAttributeDataFactory.jcell_instance)
(define (HtmlMetaAttributeDataFactory.jsetstatic_instance value) (set! HtmlMetaAttributeDataFactory.jcell_instance value))

(define (HtmlMetaAttributeDataFactory.jinit_0 this)
    (set-field! f_NAME this (HtmlMetaAttributeData.jnew_2 0 "HTMLMETA_ATTRIBUTE_NAME"))
    (set-field! f_HTTP_EQUIV this (HtmlMetaAttributeData.jnew_2 1 "HTMLMETA_ATTRIBUTE_HTTPEQUIV"))
    (set-field! f_CONTENT this (HtmlMetaAttributeData.jnew_2 2 "HTMLMETA_ATTRIBUTE_CONTENT"))
    (let ()
      (let/ec jreturn (void))))
(define (HtmlMetaAttributeDataFactory.jnew_0)
  (define this (new HtmlMetaAttributeDataFactory% [jclass "HtmlMetaAttributeDataFactory"]))
  (HtmlMetaAttributeDataFactory.jinit_0 this)
  this)

(define (HtmlMetaAttributeDataFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HtmlMetaAttributeDataFactory.jstatic_instance)))))



