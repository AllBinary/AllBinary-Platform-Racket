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
;; package org.allbinary.logic.io.file.filter

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/io/FileFilter.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/io/file/visitor/IncludeFileExtensionsBooleanFileVisitor.rkt" (IncludeFileExtensionsBooleanFileVisitor.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["./VisitorFileFilter.rkt" (VisitorFileFilter.jnew_1)])
(provide (all-defined-out))

(define BasicFileFilterUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.filter.BasicFileFilterUtil")))
(define (BasicFileFilterUtil.jclassValue) BasicFileFilterUtil%)
(JR.registerType "BasicFileFilterUtil" BasicFileFilterUtil%)

(define (BasicFileFilterUtil.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (BasicFileFilterUtil.jnew_0)
  (define this (new BasicFileFilterUtil% [jclass "BasicFileFilterUtil"]))
  (BasicFileFilterUtil.jinit_0 this)
  this)

(define (BasicFileFilterUtil.jm_getInstance_1 _extension)
    (let ([_vector JR.null][_includeFileExtensionsBooleanFileVisitor JR.null])
      (let/ec jreturn
        (set! _vector (BasicArrayListD.jnew_0))
        (JR.send _vector jm_add_1 _extension)
        (set! _includeFileExtensionsBooleanFileVisitor (IncludeFileExtensionsBooleanFileVisitor.jnew_1 _vector))
        (jreturn (VisitorFileFilter.jnew_1 _includeFileExtensionsBooleanFileVisitor)))))



