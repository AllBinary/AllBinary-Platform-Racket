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
;; package org.allbinary.animation.resource

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ResourceAnimationInterfaceFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.animation.resource.ResourceAnimationInterfaceFactoryInterface")
    (define/public (jm_getBasicAnimationInterfaceFactoryInstance_1 _resource)
      (raise (JR.newException "AbstractMethodError" "getBasicAnimationInterfaceFactoryInstance")))))
(define (ResourceAnimationInterfaceFactoryInterface.jclassValue) ResourceAnimationInterfaceFactoryInterface%)
(JR.registerType "ResourceAnimationInterfaceFactoryInterface" ResourceAnimationInterfaceFactoryInterface%)

(define (ResourceAnimationInterfaceFactoryInterface.jinit_0 this)
  (void))
(define (ResourceAnimationInterfaceFactoryInterface.jnew_0)
  (define this (new ResourceAnimationInterfaceFactoryInterface% [jclass "ResourceAnimationInterfaceFactoryInterface"]))
  (ResourceAnimationInterfaceFactoryInterface.jinit_0 this)
  this)



