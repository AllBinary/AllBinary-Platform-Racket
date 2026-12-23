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
;; package org.allbinary.media.graphics.geography.map.drop

(require racket/class racket/lazy-require
  "../../../../../../../allbinary_java.rkt"
  "./BaseDropCellPositionGenerator.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BaseDropCellPositionGenerator.rkt"))

(define NullDropCellPositionGenerator%
  (class BaseDropCellPositionGenerator%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.media.graphics.geography.map.drop.NullDropCellPositionGenerator")))
(define (NullDropCellPositionGenerator.jclassValue) NullDropCellPositionGenerator%)
(JR.registerType "NullDropCellPositionGenerator" NullDropCellPositionGenerator%)

(JR.registerClass! NullDropCellPositionGenerator% BaseDropCellPositionGenerator% #f)

(define NullDropCellPositionGenerator.jcell_instance 'jnone)
(define (NullDropCellPositionGenerator.jstatic_instance)
  (JR.clinitChain BaseDropCellPositionGenerator%)
  (when (eq? NullDropCellPositionGenerator.jcell_instance 'jnone) (set! NullDropCellPositionGenerator.jcell_instance (NullDropCellPositionGenerator.jnew_0)))
  NullDropCellPositionGenerator.jcell_instance)
(define (NullDropCellPositionGenerator.jsetstatic_instance value)
  (JR.clinitChain BaseDropCellPositionGenerator%) (set! NullDropCellPositionGenerator.jcell_instance value))

(define (NullDropCellPositionGenerator.jinit_0 this)
  (BaseDropCellPositionGenerator.jinit_0 this)
  (void))
(define (NullDropCellPositionGenerator.jnew_0)
  (JR.clinitChain BaseDropCellPositionGenerator%)
  (define this (new NullDropCellPositionGenerator% [jclass "NullDropCellPositionGenerator"]))
  (NullDropCellPositionGenerator.jinit_0 this)
  this)

(define (NullDropCellPositionGenerator.jm_getInstance_0)
  (JR.clinitChain BaseDropCellPositionGenerator%)
    (let ()
      (let/ec jreturn
        (jreturn (NullDropCellPositionGenerator.jstatic_instance)))))



