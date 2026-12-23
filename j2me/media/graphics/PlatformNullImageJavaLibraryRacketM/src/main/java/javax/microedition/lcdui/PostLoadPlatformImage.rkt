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
(define PostLoadPlatformImage%
  (class PlatformImage%
    (super-new)
    (define/override (jm_getClass_0) "javax.microedition.lcdui.PostLoadPlatformImage")))
(define (PostLoadPlatformImage.jclassValue) PostLoadPlatformImage%)
(JR.registerType "PostLoadPlatformImage" PostLoadPlatformImage%)

(JR.registerClass! PostLoadPlatformImage% PlatformImage% #f)

(define PostLoadPlatformImage.jcell_instance 'jnone)
(define (PostLoadPlatformImage.jstatic_instance)
  (JR.clinitChain PlatformImage%)
  (when (eq? PostLoadPlatformImage.jcell_instance 'jnone) (set! PostLoadPlatformImage.jcell_instance (PostLoadPlatformImage.jnew_0)))
  PostLoadPlatformImage.jcell_instance)
(define (PostLoadPlatformImage.jsetstatic_instance value)
  (JR.clinitChain PlatformImage%) (set! PostLoadPlatformImage.jcell_instance value))

(define (PostLoadPlatformImage.jinit_0 this)
  (PlatformImage.jinit_0 this)
  (void))
(define (PostLoadPlatformImage.jnew_0)
  (JR.clinitChain PlatformImage%)
  (define this (new PostLoadPlatformImage% [jclass "PostLoadPlatformImage"]))
  (PostLoadPlatformImage.jinit_0 this)
  this)

(define (PostLoadPlatformImage.jm_getInstance_0)
  (JR.clinitChain PlatformImage%)
    (let ()
      (let/ec jreturn
        (jreturn (PostLoadPlatformImage.jstatic_instance)))))



