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
;; package org.allbinary.business.user.group

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define GroupData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.group.GroupData")))
(define (GroupData.jclassValue) GroupData%)
(JR.registerType "GroupData" GroupData%)

(define GroupData.jcell_NAME 'jnone)
(define (GroupData.jstatic_NAME)
  (when (eq? GroupData.jcell_NAME 'jnone) (set! GroupData.jcell_NAME "GROUP_NAME"))
  GroupData.jcell_NAME)
(define (GroupData.jsetstatic_NAME value) (set! GroupData.jcell_NAME value))

(define (GroupData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (GroupData.jnew_0)
  (define this (new GroupData% [jclass "GroupData"]))
  (GroupData.jinit_0 this)
  this)



