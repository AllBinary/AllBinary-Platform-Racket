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

(define HtmlMetasData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetasData")
    (field [f_NAME JR.null])))
(define (HtmlMetasData.jclassValue) HtmlMetasData%)
(JR.registerType "HtmlMetasData" HtmlMetasData%)

(define HtmlMetasData.jcell_instance 'jnone)
(define (HtmlMetasData.jstatic_instance)
  (when (eq? HtmlMetasData.jcell_instance 'jnone) (set! HtmlMetasData.jcell_instance (HtmlMetasData.jnew_0)))
  HtmlMetasData.jcell_instance)
(define (HtmlMetasData.jsetstatic_instance value) (set! HtmlMetasData.jcell_instance value))

(define (HtmlMetasData.jinit_0 this)
    (set-field! f_NAME this "HTMLMETAS_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (HtmlMetasData.jnew_0)
  (define this (new HtmlMetasData% [jclass "HtmlMetasData"]))
  (HtmlMetasData.jinit_0 this)
  this)

(define (HtmlMetasData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (HtmlMetasData.jstatic_instance)))))



