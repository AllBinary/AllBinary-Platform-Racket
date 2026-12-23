#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package javax.microedition.lcdui

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt"
  "./PlatformImage.rkt")
(provide (all-defined-out))
(provide (all-from-out "./PlatformImage.rkt"))

;PlatformNullImageJavaLibrary
(define PreLoadPlatformImage%
  (class PlatformImage%
    (super-new)
    (define/override (jm_getClass_0) "javax.microedition.lcdui.PreLoadPlatformImage")))
(define (PreLoadPlatformImage.jclassValue) PreLoadPlatformImage%)
(JR.registerType "PreLoadPlatformImage" PreLoadPlatformImage%)

(JR.registerClass! PreLoadPlatformImage% PlatformImage% #f)

(define PreLoadPlatformImage.jcell_instance 'jnone)
(define (PreLoadPlatformImage.jstatic_instance)
  (JR.clinitChain PlatformImage%)
  (when (eq? PreLoadPlatformImage.jcell_instance 'jnone) (set! PreLoadPlatformImage.jcell_instance (PreLoadPlatformImage.jnew_0)))
  PreLoadPlatformImage.jcell_instance)
(define (PreLoadPlatformImage.jsetstatic_instance value)
  (JR.clinitChain PlatformImage%) (set! PreLoadPlatformImage.jcell_instance value))

(define (PreLoadPlatformImage.jinit_0 this)
  (PlatformImage.jinit_0 this)
  (void))
(define (PreLoadPlatformImage.jnew_0)
  (JR.clinitChain PlatformImage%)
  (define this (new PreLoadPlatformImage% [jclass "PreLoadPlatformImage"]))
  (PreLoadPlatformImage.jinit_0 this)
  this)

(define (PreLoadPlatformImage.jm_getInstance_0)
  (JR.clinitChain PlatformImage%)
    (let ()
      (let/ec jreturn
        (jreturn (PreLoadPlatformImage.jstatic_instance)))))



