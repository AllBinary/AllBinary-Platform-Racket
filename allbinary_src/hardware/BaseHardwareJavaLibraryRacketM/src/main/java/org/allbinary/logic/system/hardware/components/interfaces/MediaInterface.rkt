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
;; package org.allbinary.logic.system.hardware.components.interfaces

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define MediaInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.system.hardware.components.interfaces.MediaInterface")))
(define (MediaInterface.jclassValue) MediaInterface%)
(JR.registerType "MediaInterface" MediaInterface%)

(define (MediaInterface.jinit_0 this)
  (void))
(define (MediaInterface.jnew_0)
  (define this (new MediaInterface% [jclass "MediaInterface"]))
  (MediaInterface.jinit_0 this)
  this)



