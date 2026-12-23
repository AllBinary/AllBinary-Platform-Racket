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

(define RootTransformInfoData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.RootTransformInfoData")))
(define (RootTransformInfoData.jclassValue) RootTransformInfoData%)
(JR.registerType "RootTransformInfoData" RootTransformInfoData%)

(define RootTransformInfoData.jcell_NAME 'jnone)
(define (RootTransformInfoData.jstatic_NAME)
  (when (eq? RootTransformInfoData.jcell_NAME 'jnone) (set! RootTransformInfoData.jcell_NAME "ROOT_TRANSFORM_INFO_NAME"))
  RootTransformInfoData.jcell_NAME)
(define (RootTransformInfoData.jsetstatic_NAME value) (set! RootTransformInfoData.jcell_NAME value))

(define (RootTransformInfoData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (RootTransformInfoData.jnew_0)
  (define this (new RootTransformInfoData% [jclass "RootTransformInfoData"]))
  (RootTransformInfoData.jinit_0 this)
  this)



