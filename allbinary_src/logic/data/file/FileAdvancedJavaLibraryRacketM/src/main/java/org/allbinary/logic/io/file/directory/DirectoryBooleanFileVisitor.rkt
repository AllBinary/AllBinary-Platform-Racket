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
;; package org.allbinary.logic.io.file.directory

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../org/allbinary/logic/util/visitor/VisitorInterface.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/visitor/VisitorInterface.rkt"))

(define DirectoryBooleanFileVisitor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor")
    (define/public (jm_visit_1 jp1)
      (cond
        [(and #t)
         ((lambda (_anyType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_visit_1 _anyType))))) jp1)]
        [else
         ((lambda (_file)
    (let ()
      (let/ec jreturn
        (when (JR.send _file jm_isDirectory_0)
            (begin
            (jreturn #t)))
        (jreturn #f)))) jp1)]))))
(define (DirectoryBooleanFileVisitor.jclassValue) DirectoryBooleanFileVisitor%)
(JR.registerType "DirectoryBooleanFileVisitor" DirectoryBooleanFileVisitor%)

(define (DirectoryBooleanFileVisitor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DirectoryBooleanFileVisitor.jnew_0)
  (define this (new DirectoryBooleanFileVisitor% [jclass "DirectoryBooleanFileVisitor"]))
  (DirectoryBooleanFileVisitor.jinit_0 this)
  this)



