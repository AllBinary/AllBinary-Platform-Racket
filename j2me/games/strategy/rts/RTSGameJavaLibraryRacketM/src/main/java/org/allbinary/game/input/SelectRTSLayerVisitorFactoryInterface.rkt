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
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define SelectRTSLayerVisitorFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface")
    (define/public (jm_create_1 _selectedRTSLayersPlayerGameInput)
      (raise (JR.newException "AbstractMethodError" "create")))))
(define (SelectRTSLayerVisitorFactoryInterface.jclassValue) SelectRTSLayerVisitorFactoryInterface%)
(JR.registerType "SelectRTSLayerVisitorFactoryInterface" SelectRTSLayerVisitorFactoryInterface%)

(define (SelectRTSLayerVisitorFactoryInterface.jinit_0 this)
  (void))
(define (SelectRTSLayerVisitorFactoryInterface.jnew_0)
  (define this (new SelectRTSLayerVisitorFactoryInterface% [jclass "SelectRTSLayerVisitorFactoryInterface"]))
  (SelectRTSLayerVisitorFactoryInterface.jinit_0 this)
  this)



