#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
  "./TagHelperInterface.rkt")
(lazy-require ["../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelperInterface.rkt"))

(define TagHelper%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.TagHelper")
    (field [f_commonStrings JR.null])))
(define (TagHelper.jclassValue) TagHelper%)
(JR.registerType "TagHelper" TagHelper%)

(define (TagHelper.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (TagHelper.jnew_0)
  (define this (new TagHelper% [jclass "TagHelper"]))
  (TagHelper.jinit_0 this)
  this)



