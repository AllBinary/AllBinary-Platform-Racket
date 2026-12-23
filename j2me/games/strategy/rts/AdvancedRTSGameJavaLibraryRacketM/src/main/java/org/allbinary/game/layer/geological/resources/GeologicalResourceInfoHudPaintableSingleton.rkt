#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2006 AllBinary 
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
;; package org.allbinary.game.layer.geological.resources

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["./GeologicalResourceInfoHudPaintable.rkt" (GeologicalResourceInfoHudPaintable.jnew_0)])
(provide (all-defined-out))

(define GeologicalResourceInfoHudPaintableSingleton%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintableSingleton")))
(define (GeologicalResourceInfoHudPaintableSingleton.jclassValue) GeologicalResourceInfoHudPaintableSingleton%)
(JR.registerType "GeologicalResourceInfoHudPaintableSingleton" GeologicalResourceInfoHudPaintableSingleton%)

(define GeologicalResourceInfoHudPaintableSingleton.jcell_instance 'jnone)
(define (GeologicalResourceInfoHudPaintableSingleton.jstatic_instance)
  (when (eq? GeologicalResourceInfoHudPaintableSingleton.jcell_instance 'jnone) (set! GeologicalResourceInfoHudPaintableSingleton.jcell_instance (GeologicalResourceInfoHudPaintable.jnew_0)))
  GeologicalResourceInfoHudPaintableSingleton.jcell_instance)
(define (GeologicalResourceInfoHudPaintableSingleton.jsetstatic_instance value) (set! GeologicalResourceInfoHudPaintableSingleton.jcell_instance value))

(define (GeologicalResourceInfoHudPaintableSingleton.jinit_0 this)
  (void))
(define (GeologicalResourceInfoHudPaintableSingleton.jnew_0)
  (define this (new GeologicalResourceInfoHudPaintableSingleton% [jclass "GeologicalResourceInfoHudPaintableSingleton"]))
  (GeologicalResourceInfoHudPaintableSingleton.jinit_0 this)
  this)

(define (GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (GeologicalResourceInfoHudPaintableSingleton.jstatic_instance)))))



