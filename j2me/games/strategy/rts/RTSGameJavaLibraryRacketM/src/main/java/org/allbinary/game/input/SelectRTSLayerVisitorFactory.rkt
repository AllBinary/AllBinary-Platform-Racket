#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2003 AllBinary 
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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./SelectRTSLayerVisitorFactoryInterface.rkt")
(lazy-require ["./SelectRTSLayerVisitor.rkt" (SelectRTSLayerVisitor.jnew_0)])
(provide (all-defined-out))
(provide (all-from-out "./SelectRTSLayerVisitorFactoryInterface.rkt"))

(define SelectRTSLayerVisitorFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.SelectRTSLayerVisitorFactory")
    (define/public (jm_create_1 _selectedRTSLayersPlayerGameInput)
    (let ()
      (let/ec jreturn
        (jreturn (SelectRTSLayerVisitor.jnew_0)))))))
(define (SelectRTSLayerVisitorFactory.jclassValue) SelectRTSLayerVisitorFactory%)
(JR.registerType "SelectRTSLayerVisitorFactory" SelectRTSLayerVisitorFactory%)

(define SelectRTSLayerVisitorFactory.jcell_instance 'jnone)
(define (SelectRTSLayerVisitorFactory.jstatic_instance)
  (when (eq? SelectRTSLayerVisitorFactory.jcell_instance 'jnone) (set! SelectRTSLayerVisitorFactory.jcell_instance (SelectRTSLayerVisitorFactory.jnew_0)))
  SelectRTSLayerVisitorFactory.jcell_instance)
(define (SelectRTSLayerVisitorFactory.jsetstatic_instance value) (set! SelectRTSLayerVisitorFactory.jcell_instance value))

(define (SelectRTSLayerVisitorFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (SelectRTSLayerVisitorFactory.jnew_0)
  (define this (new SelectRTSLayerVisitorFactory% [jclass "SelectRTSLayerVisitorFactory"]))
  (SelectRTSLayerVisitorFactory.jinit_0 this)
  this)

(define (SelectRTSLayerVisitorFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SelectRTSLayerVisitorFactory.jstatic_instance)))))



