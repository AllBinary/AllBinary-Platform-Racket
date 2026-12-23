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
;; package org.allbinary.game.gd.resource

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GDLazyResources%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.gd.resource.GDLazyResources")
    (field [f_imageResourceWidthArray JR.null])
    (field [f_imageResourceHeightArray JR.null])
    (field [f_requiredResourcesBeforeLoadingArray JR.null])))
(define (GDLazyResources.jclassValue) GDLazyResources%)
(JR.registerType "GDLazyResources" GDLazyResources%)

(define GDLazyResources.jcell_instance 'jnone)
(define (GDLazyResources.jstatic_instance)
  (when (eq? GDLazyResources.jcell_instance 'jnone) (set! GDLazyResources.jcell_instance (GDLazyResources.jnew_0)))
  GDLazyResources.jcell_instance)
(define (GDLazyResources.jsetstatic_instance value) (set! GDLazyResources.jcell_instance value))

(define (GDLazyResources.jinit_0 this)
    (set-field! f_imageResourceWidthArray this (JR.typedArray #\I (vector)))
    (set-field! f_imageResourceHeightArray this (JR.typedArray #\I (vector)))
    (set-field! f_requiredResourcesBeforeLoadingArray this (vector))
  (void))
(define (GDLazyResources.jnew_0)
  (define this (new GDLazyResources% [jclass "GDLazyResources"]))
  (GDLazyResources.jinit_0 this)
  this)

(define (GDLazyResources.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GDLazyResources.jstatic_instance)))))



