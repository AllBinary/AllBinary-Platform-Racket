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
  "../../java/util/HashMap.rkt"
  "./TagHelperFactoryInterface.rkt")
(lazy-require ["../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "./TagHelperFactoryInterface.rkt"))

(define TagHelperFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.TagHelperFactory")
    (field [f_commonStrings JR.null])
    (define/public (jm_getInstance_2 _hashMap _pageContext)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))))
(define (TagHelperFactory.jclassValue) TagHelperFactory%)
(JR.registerType "TagHelperFactory" TagHelperFactory%)

(define (TagHelperFactory.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (TagHelperFactory.jnew_0)
  (define this (new TagHelperFactory% [jclass "TagHelperFactory"]))
  (TagHelperFactory.jinit_0 this)
  this)



