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
;; package org.allbinary.business.page

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PageData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.page.PageData")
    (field [f_NAME JR.null])))
(define (PageData.jclassValue) PageData%)
(JR.registerType "PageData" PageData%)

(define PageData.jcell_instance 'jnone)
(define (PageData.jstatic_instance)
  (when (eq? PageData.jcell_instance 'jnone) (set! PageData.jcell_instance (PageData.jnew_0)))
  PageData.jcell_instance)
(define (PageData.jsetstatic_instance value) (set! PageData.jcell_instance value))

(define (PageData.jinit_0 this)
    (set-field! f_NAME this "PAGE_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (PageData.jnew_0)
  (define this (new PageData% [jclass "PageData"]))
  (PageData.jinit_0 this)
  this)

(define (PageData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PageData.jstatic_instance)))))



