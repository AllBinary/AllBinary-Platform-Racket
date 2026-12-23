#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary.media.graphics.geography.map.racetrack

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(provide (all-defined-out))

(define CustomMapGeneratorBase%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBase")
    (define/public (jm_copyMapIntoCustomMap_0)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_getCustomMapArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_NULL_INT_ARRAY_ARRAY (NullUtil.jm_getInstance_0))))))
    (define/public (jm_getCustomType_3 _column _row _currentType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- 1))))))))
(define (CustomMapGeneratorBase.jclassValue) CustomMapGeneratorBase%)
(JR.registerType "CustomMapGeneratorBase" CustomMapGeneratorBase%)

(define (CustomMapGeneratorBase.jinit_0 this)
  (void))
(define (CustomMapGeneratorBase.jnew_0)
  (define this (new CustomMapGeneratorBase% [jclass "CustomMapGeneratorBase"]))
  (CustomMapGeneratorBase.jinit_0 this)
  this)



