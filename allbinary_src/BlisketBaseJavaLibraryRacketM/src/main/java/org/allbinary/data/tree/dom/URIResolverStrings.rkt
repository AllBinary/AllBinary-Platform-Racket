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
;; package org.allbinary.data.tree.dom

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define URIResolverStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.dom.URIResolverStrings")
    (field [f_IMPORT_URL JR.null])
    (field [f_ATTEMPT JR.null])
    (field [f_BASE JR.null])
    (field [f_NEW_PATH JR.null])
    (field [f_NOTE JR.null])
    (field [f_URL_GLOBAL JR.null])
    (field [f_REQUIRED_EXTENSION JR.null])
    (field [f_RESOLVE JR.null])))
(define (URIResolverStrings.jclassValue) URIResolverStrings%)
(JR.registerType "URIResolverStrings" URIResolverStrings%)

(define URIResolverStrings.jcell_instance 'jnone)
(define (URIResolverStrings.jstatic_instance)
  (when (eq? URIResolverStrings.jcell_instance 'jnone) (set! URIResolverStrings.jcell_instance (URIResolverStrings.jnew_0)))
  URIResolverStrings.jcell_instance)
(define (URIResolverStrings.jsetstatic_instance value) (set! URIResolverStrings.jcell_instance value))

(define (URIResolverStrings.jinit_0 this)
    (set-field! f_IMPORT_URL this "/{import url}")
    (set-field! f_ATTEMPT this "attempt to use xsl:import: href=")
    (set-field! f_BASE this "\nBase= ")
    (set-field! f_NEW_PATH this "\nNew path= ")
    (set-field! f_NOTE this "\nNote: ")
    (set-field! f_URL_GLOBAL this " is a urlglobal")
    (set-field! f_REQUIRED_EXTENSION this "\nRequired Extension: ")
    (set-field! f_RESOLVE this "resolve")
  (void))
(define (URIResolverStrings.jnew_0)
  (define this (new URIResolverStrings% [jclass "URIResolverStrings"]))
  (URIResolverStrings.jinit_0 this)
  this)

(define (URIResolverStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (URIResolverStrings.jstatic_instance)))))



