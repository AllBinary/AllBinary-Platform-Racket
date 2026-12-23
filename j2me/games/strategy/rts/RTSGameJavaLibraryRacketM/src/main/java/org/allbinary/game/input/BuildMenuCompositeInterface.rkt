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

(define BuildMenuCompositeInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.input.BuildMenuCompositeInterface")
    (define/public (jm_getCurrentScrollSelectionForm_0)
      (raise (JR.newException "AbstractMethodError" "getCurrentScrollSelectionForm")))
    (define/public (jm_setCurrentScrollSelectionForm_1 _currentScrollSelectionForm)
      (raise (JR.newException "AbstractMethodError" "setCurrentScrollSelectionForm")))
    (define/public (jm_getBuildingScrollSelectionForm_0)
      (raise (JR.newException "AbstractMethodError" "getBuildingScrollSelectionForm")))))
(define (BuildMenuCompositeInterface.jclassValue) BuildMenuCompositeInterface%)
(JR.registerType "BuildMenuCompositeInterface" BuildMenuCompositeInterface%)

(define (BuildMenuCompositeInterface.jinit_0 this)
  (void))
(define (BuildMenuCompositeInterface.jnew_0)
  (define this (new BuildMenuCompositeInterface% [jclass "BuildMenuCompositeInterface"]))
  (BuildMenuCompositeInterface.jinit_0 this)
  this)



