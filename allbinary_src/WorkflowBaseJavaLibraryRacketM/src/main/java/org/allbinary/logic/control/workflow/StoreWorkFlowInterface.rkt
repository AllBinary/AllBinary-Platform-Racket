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
;; package org.allbinary.logic.control.workflow

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./WorkFlowInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./WorkFlowInterface.rkt"))

;extends ValidationComponentInterface, ValidationInterface, ComponentInterface, DomNodeInterface, DataMappingInterface
(define StoreWorkFlowInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.workflow.StoreWorkFlowInterface")
    (define/public (jm_getStoreName_0)
      (raise (JR.newException "AbstractMethodError" "getStoreName")))))
(define (StoreWorkFlowInterface.jclassValue) StoreWorkFlowInterface%)
(JR.registerType "StoreWorkFlowInterface" StoreWorkFlowInterface%)

(define (StoreWorkFlowInterface.jinit_0 this)
  (void))
(define (StoreWorkFlowInterface.jnew_0)
  (define this (new StoreWorkFlowInterface% [jclass "StoreWorkFlowInterface"]))
  (StoreWorkFlowInterface.jinit_0 this)
  this)



