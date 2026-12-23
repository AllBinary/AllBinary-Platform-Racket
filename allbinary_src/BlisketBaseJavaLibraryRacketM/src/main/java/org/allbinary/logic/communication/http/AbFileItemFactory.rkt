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
;; package org.allbinary.logic.communication.http

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../org/apache/commons/fileupload/DefaultFileItemFactory.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/apache/commons/fileupload/DefaultFileItemFactory.rkt"))

(define AbFileItemFactory%
  (class DefaultFileItemFactory%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.AbFileItemFactory")))
(define (AbFileItemFactory.jclassValue) AbFileItemFactory%)
(JR.registerType "AbFileItemFactory" AbFileItemFactory%)

(define (AbFileItemFactory.jinit_0 this)
  (JR.superInit this 'jsuper_0)
    (let ()
      (let/ec jreturn
        (void))))
(define (AbFileItemFactory.jnew_0)
  (define this (new AbFileItemFactory% [jclass "AbFileItemFactory"]))
  (AbFileItemFactory.jinit_0 this)
  this)



