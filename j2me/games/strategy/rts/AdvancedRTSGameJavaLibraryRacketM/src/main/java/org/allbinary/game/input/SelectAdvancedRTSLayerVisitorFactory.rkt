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
;; package org.allbinary.game.input

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "./SelectRTSLayerVisitorFactoryInterface.rkt")
(lazy-require ["./SelectAdvancedRTSLayerVisitor.rkt" (SelectAdvancedRTSLayerVisitor.jnew_1)])
(provide (all-defined-out))
(provide (all-from-out "./SelectRTSLayerVisitorFactoryInterface.rkt"))

(define SelectAdvancedRTSLayerVisitorFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory")
    (define/public (jm_create_1 _selectedRTSLayersPlayerGameInput)
    (let ()
      (let/ec jreturn
        (jreturn (SelectAdvancedRTSLayerVisitor.jnew_1 _selectedRTSLayersPlayerGameInput)))))))
(define (SelectAdvancedRTSLayerVisitorFactory.jclassValue) SelectAdvancedRTSLayerVisitorFactory%)
(JR.registerType "SelectAdvancedRTSLayerVisitorFactory" SelectAdvancedRTSLayerVisitorFactory%)

(define SelectAdvancedRTSLayerVisitorFactory.jcell_instance 'jnone)
(define (SelectAdvancedRTSLayerVisitorFactory.jstatic_instance)
  (when (eq? SelectAdvancedRTSLayerVisitorFactory.jcell_instance 'jnone) (set! SelectAdvancedRTSLayerVisitorFactory.jcell_instance (SelectAdvancedRTSLayerVisitorFactory.jnew_0)))
  SelectAdvancedRTSLayerVisitorFactory.jcell_instance)
(define (SelectAdvancedRTSLayerVisitorFactory.jsetstatic_instance value) (set! SelectAdvancedRTSLayerVisitorFactory.jcell_instance value))

(define (SelectAdvancedRTSLayerVisitorFactory.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (SelectAdvancedRTSLayerVisitorFactory.jnew_0)
  (define this (new SelectAdvancedRTSLayerVisitorFactory% [jclass "SelectAdvancedRTSLayerVisitorFactory"]))
  (SelectAdvancedRTSLayerVisitorFactory.jinit_0 this)
  this)

(define (SelectAdvancedRTSLayerVisitorFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (SelectAdvancedRTSLayerVisitorFactory.jstatic_instance)))))



