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
;; package org.allbinary.osgi

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define OSGIServiceInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.osgi.OSGIServiceInterface")))
(define (OSGIServiceInterface.jclassValue) OSGIServiceInterface%)
(JR.registerType "OSGIServiceInterface" OSGIServiceInterface%)

(define (OSGIServiceInterface.jinit_0 this)
  (void))
(define (OSGIServiceInterface.jnew_0)
  (define this (new OSGIServiceInterface% [jclass "OSGIServiceInterface"]))
  (OSGIServiceInterface.jinit_0 this)
  this)



