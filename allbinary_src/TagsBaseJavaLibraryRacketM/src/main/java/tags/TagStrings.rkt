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
(provide (all-defined-out))

(define TagStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "tags.TagStrings")
    (field [f_DO_START_TAG JR.null])))
(define (TagStrings.jclassValue) TagStrings%)
(JR.registerType "TagStrings" TagStrings%)

(define TagStrings.jcell_instance 'jnone)
(define (TagStrings.jstatic_instance)
  (when (eq? TagStrings.jcell_instance 'jnone) (set! TagStrings.jcell_instance (TagStrings.jnew_0)))
  TagStrings.jcell_instance)
(define (TagStrings.jsetstatic_instance value) (set! TagStrings.jcell_instance value))

(define (TagStrings.jinit_0 this)
    (set-field! f_DO_START_TAG this "doStartTag")
  (void))
(define (TagStrings.jnew_0)
  (define this (new TagStrings% [jclass "TagStrings"]))
  (TagStrings.jinit_0 this)
  this)

(define (TagStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TagStrings.jstatic_instance)))))



