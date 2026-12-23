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
  "../../allbinary_java.rkt")
(provide (all-defined-out))

(define TagHelperInterface%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.TagHelperInterface")))
(define (TagHelperInterface.jclassValue) TagHelperInterface%)
(JR.registerType "TagHelperInterface" TagHelperInterface%)

(define (TagHelperInterface.jinit_0 this)
  (void))
(define (TagHelperInterface.jnew_0)
  (define this (new TagHelperInterface% [jclass "TagHelperInterface"]))
  (TagHelperInterface.jinit_0 this)
  this)



