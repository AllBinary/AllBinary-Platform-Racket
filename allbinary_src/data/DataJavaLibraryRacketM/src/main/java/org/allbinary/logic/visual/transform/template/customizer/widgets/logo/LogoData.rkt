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
;; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

(require racket/class racket/lazy-require
  "../../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LogoData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData")
    (field [f_NAME JR.null])
    (field [f_IMAGEPATH JR.null])
    (field [f_IMAGEFILENAME JR.null])
    (field [f_IMAGE JR.null])))
(define (LogoData.jclassValue) LogoData%)
(JR.registerType "LogoData" LogoData%)

(define LogoData.jcell_instance 'jnone)
(define (LogoData.jstatic_instance)
  (when (eq? LogoData.jcell_instance 'jnone) (set! LogoData.jcell_instance (LogoData.jnew_0)))
  LogoData.jcell_instance)
(define (LogoData.jsetstatic_instance value) (set! LogoData.jcell_instance value))

(define (LogoData.jinit_0 this)
    (set-field! f_NAME this "LOGO_NAME")
    (set-field! f_IMAGEPATH this "LOGO_IMAGE_PATH")
    (set-field! f_IMAGEFILENAME this "LOGO_IMAGE_FILE_NAME")
    (set-field! f_IMAGE this "LOGO_IMAGE")
    (let ()
      (let/ec jreturn (void))))
(define (LogoData.jnew_0)
  (define this (new LogoData% [jclass "LogoData"]))
  (LogoData.jinit_0 this)
  this)

(define (LogoData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LogoData.jstatic_instance)))))



