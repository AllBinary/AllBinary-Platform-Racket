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
;; package org.allbinary.media.graphics.geography.map

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define PathData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.PathData")
    (field [f_OFFSET 0])))
(define (PathData.jclassValue) PathData%)
(JR.registerType "PathData" PathData%)

(define PathData.jcell_instance 'jnone)
(define (PathData.jstatic_instance)
  (when (eq? PathData.jcell_instance 'jnone) (set! PathData.jcell_instance (PathData.jnew_0)))
  PathData.jcell_instance)
(define (PathData.jsetstatic_instance value) (set! PathData.jcell_instance value))

(define (PathData.jinit_0 this)
    (set-field! f_OFFSET this 400)
  (void))
(define (PathData.jnew_0)
  (define this (new PathData% [jclass "PathData"]))
  (PathData.jinit_0 this)
  this)

(define (PathData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (PathData.jstatic_instance)))))



