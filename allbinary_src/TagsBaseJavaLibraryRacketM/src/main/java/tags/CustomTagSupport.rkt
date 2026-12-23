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
;; package tags

(require racket/class racket/lazy-require
  "../allbinary_java.rkt")
(lazy-require ["../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["./TagStrings.rkt" (TagStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define CustomTagSupport%
  (class TagSupport%
    (super-new)
    (define/override (jm_getClass_0) "tags.CustomTagSupport")
    (field [f_commonStrings JR.null])
    (field [f_tagStrings JR.null])))
(define (CustomTagSupport.jclassValue) CustomTagSupport%)
(JR.registerType "CustomTagSupport" CustomTagSupport%)

(define (CustomTagSupport.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_tagStrings this (TagStrings.jm_getInstance_0))
  (void))
(define (CustomTagSupport.jnew_0)
  (define this (new CustomTagSupport% [jclass "CustomTagSupport"]))
  (CustomTagSupport.jinit_0 this)
  this)



