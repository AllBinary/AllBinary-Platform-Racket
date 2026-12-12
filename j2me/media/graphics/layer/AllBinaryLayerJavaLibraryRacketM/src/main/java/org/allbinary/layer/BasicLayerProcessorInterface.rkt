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
;; package org.allbinary.layer

(require racket/class racket/lazy-require
  "../../../allbinary_java.rkt")
(provide (all-defined-out))

(define BasicLayerProcessorInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.layer.BasicLayerProcessorInterface")
    (define/public (jm_process_1 _allBinaryLayerManager)
      (raise (JR.newException "AbstractMethodError" "process")))))
(define (BasicLayerProcessorInterface.jclassValue) BasicLayerProcessorInterface%)
(JR.registerType "BasicLayerProcessorInterface" BasicLayerProcessorInterface%)

(define (BasicLayerProcessorInterface.jinit_0 this)
  (void))
(define (BasicLayerProcessorInterface.jnew_0)
  (define this (new BasicLayerProcessorInterface% [jclass "BasicLayerProcessorInterface"]))
  (BasicLayerProcessorInterface.jinit_0 this)
  this)



