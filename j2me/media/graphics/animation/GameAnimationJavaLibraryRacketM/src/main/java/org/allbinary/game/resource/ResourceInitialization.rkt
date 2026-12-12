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
;; package org.allbinary.game.resource

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/init/Init.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/init/Init.rkt"))

(define ResourceInitialization%
  (class Init%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.resource.ResourceInitialization")))
(define (ResourceInitialization.jclassValue) ResourceInitialization%)
(JR.registerType "ResourceInitialization" ResourceInitialization%)

(JR.registerClass! ResourceInitialization% Init% #f)

(define (ResourceInitialization.jinit_0 this)
  (Init.jinit_0 this)
  (void))
(define (ResourceInitialization.jnew_0)
  (JR.clinitChain Init%)
  (define this (new ResourceInitialization% [jclass "ResourceInitialization"]))
  (ResourceInitialization.jinit_0 this)
  this)



