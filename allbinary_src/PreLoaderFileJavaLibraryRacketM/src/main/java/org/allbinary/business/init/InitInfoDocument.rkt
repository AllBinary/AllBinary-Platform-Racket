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
;; package org.allbinary.business.init

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define InitInfoDocument%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.init.InitInfoDocument")
    (field [f_initInfoDocument JR.null])))
(define (InitInfoDocument.jclassValue) InitInfoDocument%)
(JR.registerType "InitInfoDocument" InitInfoDocument%)

(define (InitInfoDocument.jinit_0 this)
    
    (let ()
      (let/ec jreturn (void))))
(define (InitInfoDocument.jnew_0)
  (define this (new InitInfoDocument% [jclass "InitInfoDocument"]))
  (InitInfoDocument.jinit_0 this)
  this)



