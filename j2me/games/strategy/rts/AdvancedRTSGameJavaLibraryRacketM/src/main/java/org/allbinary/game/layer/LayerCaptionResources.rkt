#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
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
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define LayerCaptionResources%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.LayerCaptionResources")
    (field [f_RESOURCE JR.null])))
(define (LayerCaptionResources.jclassValue) LayerCaptionResources%)
(JR.registerType "LayerCaptionResources" LayerCaptionResources%)

(define LayerCaptionResources.jcell_instance 'jnone)
(define (LayerCaptionResources.jstatic_instance)
  (when (eq? LayerCaptionResources.jcell_instance 'jnone) (set! LayerCaptionResources.jcell_instance (LayerCaptionResources.jnew_0)))
  LayerCaptionResources.jcell_instance)
(define (LayerCaptionResources.jsetstatic_instance value) (set! LayerCaptionResources.jcell_instance value))

(define (LayerCaptionResources.jinit_0 this)
    (set-field! f_RESOURCE this "/unit_message_bubbled_box.png")
    (let ()
      (let/ec jreturn (void))))
(define (LayerCaptionResources.jnew_0)
  (define this (new LayerCaptionResources% [jclass "LayerCaptionResources"]))
  (LayerCaptionResources.jinit_0 this)
  this)

(define (LayerCaptionResources.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (LayerCaptionResources.jstatic_instance)))))



