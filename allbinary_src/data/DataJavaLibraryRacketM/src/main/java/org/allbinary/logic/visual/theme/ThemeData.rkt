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
;; package org.allbinary.logic.visual.theme

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ThemeData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.theme.ThemeData")
    (field [f_NAME JR.null])
    (field [f_PATH JR.null])
    (field [f_PREVIEW_IMAGE_NAME JR.null])
    (field [f_PREVIEW_IMAGE_PATH JR.null])))
(define (ThemeData.jclassValue) ThemeData%)
(JR.registerType "ThemeData" ThemeData%)

(define ThemeData.jcell_instance 'jnone)
(define (ThemeData.jstatic_instance)
  (when (eq? ThemeData.jcell_instance 'jnone) (set! ThemeData.jcell_instance (ThemeData.jnew_0)))
  ThemeData.jcell_instance)
(define (ThemeData.jsetstatic_instance value) (set! ThemeData.jcell_instance value))

(define (ThemeData.jinit_0 this)
    (set-field! f_NAME this "THEME_NAME")
    (set-field! f_PATH this "THEME_PATH")
    (set-field! f_PREVIEW_IMAGE_NAME this "THEME_PREVIEW_IMAGE_NAME")
    (set-field! f_PREVIEW_IMAGE_PATH this "THEME_PREVIEW_IMAGE_PATH")
    (let ()
      (let/ec jreturn (void))))
(define (ThemeData.jnew_0)
  (define this (new ThemeData% [jclass "ThemeData"]))
  (ThemeData.jinit_0 this)
  this)

(define (ThemeData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ThemeData.jstatic_instance)))))



