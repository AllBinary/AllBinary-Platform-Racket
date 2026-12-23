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
;; package admin.tags

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt")
(provide (all-defined-out))

(define AbTagData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.tags.AbTagData")))
(define (AbTagData.jclassValue) AbTagData%)
(JR.registerType "AbTagData" AbTagData%)

(define AbTagData.jcell_PARENT 'jnone)
(define (AbTagData.jstatic_PARENT)
  (when (eq? AbTagData.jcell_PARENT 'jnone) (set! AbTagData.jcell_PARENT "TAG_PARENT"))
  AbTagData.jcell_PARENT)
(define (AbTagData.jsetstatic_PARENT value) (set! AbTagData.jcell_PARENT value))

(define (AbTagData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (AbTagData.jnew_0)
  (define this (new AbTagData% [jclass "AbTagData"]))
  (AbTagData.jinit_0 this)
  this)



