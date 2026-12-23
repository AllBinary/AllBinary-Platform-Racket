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

(define ThemesData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.theme.ThemesData")
    (field [f_NAME JR.null])))
(define (ThemesData.jclassValue) ThemesData%)
(JR.registerType "ThemesData" ThemesData%)

(define ThemesData.jcell_instance 'jnone)
(define (ThemesData.jstatic_instance)
  (when (eq? ThemesData.jcell_instance 'jnone) (set! ThemesData.jcell_instance (ThemesData.jnew_0)))
  ThemesData.jcell_instance)
(define (ThemesData.jsetstatic_instance value) (set! ThemesData.jcell_instance value))

(define (ThemesData.jinit_0 this)
    (set-field! f_NAME this "THEMES_NAME")
    (let ()
      (let/ec jreturn (void))))
(define (ThemesData.jnew_0)
  (define this (new ThemesData% [jclass "ThemesData"]))
  (ThemesData.jinit_0 this)
  this)

(define (ThemesData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (ThemesData.jstatic_instance)))))



