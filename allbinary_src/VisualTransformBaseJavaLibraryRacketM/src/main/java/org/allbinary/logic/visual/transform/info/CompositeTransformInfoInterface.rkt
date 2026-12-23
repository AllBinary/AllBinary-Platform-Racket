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
;; package org.allbinary.logic.visual.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define CompositeTransformInfoInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface")
    (define/public (jm_getTransformInfoInterface_0)
      (raise (JR.newException "AbstractMethodError" "getTransformInfoInterface")))))
(define (CompositeTransformInfoInterface.jclassValue) CompositeTransformInfoInterface%)
(JR.registerType "CompositeTransformInfoInterface" CompositeTransformInfoInterface%)

(define (CompositeTransformInfoInterface.jinit_0 this)
  (void))
(define (CompositeTransformInfoInterface.jnew_0)
  (define this (new CompositeTransformInfoInterface% [jclass "CompositeTransformInfoInterface"]))
  (CompositeTransformInfoInterface.jinit_0 this)
  this)



