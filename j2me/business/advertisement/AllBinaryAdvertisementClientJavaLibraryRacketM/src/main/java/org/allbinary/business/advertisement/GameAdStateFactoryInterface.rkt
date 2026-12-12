#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
;; package org.allbinary.business.advertisement

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GameAdStateFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.advertisement.GameAdStateFactoryInterface")
    (define/public (jm_getInstanceForApp_1 _softwareInformation)
      (raise (JR.newException "AbstractMethodError" "getInstanceForApp")))))
(define (GameAdStateFactoryInterface.jclassValue) GameAdStateFactoryInterface%)
(JR.registerType "GameAdStateFactoryInterface" GameAdStateFactoryInterface%)

(define (GameAdStateFactoryInterface.jinit_0 this)
  (void))
(define (GameAdStateFactoryInterface.jnew_0)
  (define this (new GameAdStateFactoryInterface% [jclass "GameAdStateFactoryInterface"]))
  (GameAdStateFactoryInterface.jinit_0 this)
  this)



