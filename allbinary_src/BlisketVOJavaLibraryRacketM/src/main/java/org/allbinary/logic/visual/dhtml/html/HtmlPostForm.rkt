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
;; package org.allbinary.logic.visual.dhtml.html

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "./HtmlForm.rkt")
(provide (all-defined-out))
(provide (all-from-out "./HtmlForm.rkt"))

(define HtmlPostForm%
  (class HtmlForm%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.HtmlPostForm")))
(define (HtmlPostForm.jclassValue) HtmlPostForm%)
(JR.registerType "HtmlPostForm" HtmlPostForm%)

(JR.registerClass! HtmlPostForm% HtmlForm% #f)

(define (HtmlPostForm.jinit_1 this _action)
  (HtmlForm.jinit_1 this _action)
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setPost_0))))
(define (HtmlPostForm.jnew_1 _action)
  (JR.clinitChain HtmlForm%)
  (define this (new HtmlPostForm% [jclass "HtmlPostForm"]))
  (HtmlPostForm.jinit_1 this _action)
  this)



