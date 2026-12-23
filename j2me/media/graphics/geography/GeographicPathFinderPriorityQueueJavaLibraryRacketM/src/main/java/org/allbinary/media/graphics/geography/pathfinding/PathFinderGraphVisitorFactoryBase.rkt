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
;; package org.allbinary.media.graphics.geography.pathfinding

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PathFinderGraphVisitorFactoryBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorFactoryBase")
    (define/public (jm_getInstance_1 _geographicMapInterface)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (PathFinderGraphVisitorFactoryBase.jclassValue) PathFinderGraphVisitorFactoryBase%)
(JR.registerType "PathFinderGraphVisitorFactoryBase" PathFinderGraphVisitorFactoryBase%)

(define (PathFinderGraphVisitorFactoryBase.jinit_0 this)
  (void))
(define (PathFinderGraphVisitorFactoryBase.jnew_0)
  (define this (new PathFinderGraphVisitorFactoryBase% [jclass "PathFinderGraphVisitorFactoryBase"]))
  (PathFinderGraphVisitorFactoryBase.jinit_0 this)
  this)



