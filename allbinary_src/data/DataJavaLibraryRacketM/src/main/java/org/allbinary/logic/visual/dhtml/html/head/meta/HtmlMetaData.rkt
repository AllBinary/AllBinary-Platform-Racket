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

(define HtmlMetaData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaData")
    (field [f_NAME JR.null])
    (field [f_LABEL JR.null])
    (field [f_VALUE JR.null])))
(define (HtmlMetaData.jclassValue) HtmlMetaData%)
(JR.registerType "HtmlMetaData" HtmlMetaData%)

(define HtmlMetaData.jcell_instance 'jnone)
(define (HtmlMetaData.jstatic_instance)
  (when (eq? HtmlMetaData.jcell_instance 'jnone) (set! HtmlMetaData.jcell_instance (HtmlMetaData.jnew_0)))
  HtmlMetaData.jcell_instance)
(define (HtmlMetaData.jsetstatic_instance value) (set! HtmlMetaData.jcell_instance value))

(define (HtmlMetaData.jinit_0 this)
    (set-field! f_NAME this "HTMLMETA_NAME")
    (set-field! f_LABEL this "HTMLMETA_LABEL")
    (set-field! f_VALUE this "meta")
    (let ()
      (let/ec jreturn (void))))
(define (HtmlMetaData.jnew_0)
  (define this (new HtmlMetaData% [jclass "HtmlMetaData"]))
  (HtmlMetaData.jinit_0 this)
  this)

(define (HtmlMetaData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HtmlMetaData.jstatic_instance)))))



