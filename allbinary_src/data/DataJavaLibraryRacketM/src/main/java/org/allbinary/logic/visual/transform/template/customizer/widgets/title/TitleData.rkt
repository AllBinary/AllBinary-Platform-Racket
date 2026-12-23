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
;; package org.allbinary.logic.visual.transform.template.customizer.widgets.title

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TitleData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData")
    (field [f_NAME JR.null])
    (field [f_TEXT JR.null])
    (field [f_VIEWNAMEKEY JR.null])
    (field [f_MAXLEN 0])))
(define (TitleData.jclassValue) TitleData%)
(JR.registerType "TitleData" TitleData%)

(define TitleData.jcell_instance 'jnone)
(define (TitleData.jstatic_instance)
  (when (eq? TitleData.jcell_instance 'jnone) (set! TitleData.jcell_instance (TitleData.jnew_0)))
  TitleData.jcell_instance)
(define (TitleData.jsetstatic_instance value) (set! TitleData.jcell_instance value))

(define (TitleData.jinit_0 this)
    (set-field! f_NAME this "TITLE_NAME")
    (set-field! f_TEXT this "TITLE_TEXT")
    (set-field! f_VIEWNAMEKEY this "Title")
    (set-field! f_MAXLEN this 255)
    (let ()
      (let/ec jreturn (void))))
(define (TitleData.jnew_0)
  (define this (new TitleData% [jclass "TitleData"]))
  (TitleData.jinit_0 this)
  this)

(define (TitleData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TitleData.jstatic_instance)))))



