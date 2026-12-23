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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "./BasicTableInterface.rkt"
  "./ModifyTableInterface.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BasicTableInterface.rkt"))
(provide (all-from-out "./ModifyTableInterface.rkt"))

(define TableInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.TableInterface")))
(define (TableInterface.jclassValue) TableInterface%)
(JR.registerType "TableInterface" TableInterface%)

(define (TableInterface.jinit_0 this)
  (void))
(define (TableInterface.jnew_0)
  (define this (new TableInterface% [jclass "TableInterface"]))
  (TableInterface.jinit_0 this)
  this)



