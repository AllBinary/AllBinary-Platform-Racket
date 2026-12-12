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
;; package org.allbinary.graphics.form.item

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define ItemArraySingletonFactoryInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.graphics.form.item.ItemArraySingletonFactoryInterface")
    (define/public (jm_getItems_0)
      (raise (JR.newException "AbstractMethodError" "getItems")))))
(define (ItemArraySingletonFactoryInterface.jclassValue) ItemArraySingletonFactoryInterface%)
(JR.registerType "ItemArraySingletonFactoryInterface" ItemArraySingletonFactoryInterface%)

(define (ItemArraySingletonFactoryInterface.jinit_0 this)
  (void))
(define (ItemArraySingletonFactoryInterface.jnew_0)
  (define this (new ItemArraySingletonFactoryInterface% [jclass "ItemArraySingletonFactoryInterface"]))
  (ItemArraySingletonFactoryInterface.jinit_0 this)
  this)



