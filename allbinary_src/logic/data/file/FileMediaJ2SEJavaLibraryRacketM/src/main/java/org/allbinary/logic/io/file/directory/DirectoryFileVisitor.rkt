#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2002 AllBinary 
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
  "../../../../../../java/io/File.rkt"
  "../../../../../../java/io/FileFilter.rkt"
  "../../../../../../org/allbinary/logic/util/visitor/VisitorInterface.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/util/visitor/VisitorInterface.rkt"))

(define DirectoryFileVisitor%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.directory.DirectoryFileVisitor")
    (define/public (jm_accept_1 _arg0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send this jm_visit_1 _arg0)))))
    (define/public (jm_visit_1 _anyType)
    (let ([_file JR.null][_index JR.null][_aFile JR.null])
      (let/ec jreturn
        (set! _file _anyType)
        (set! _index 1)
        (set! _aFile (JR.send _file jm_getParentFile_0))
        (let/ec jbreak (let jloop () (when (not (JR.null? (let ([jvalue (JR.send _aFile jm_getParentFile_0)]) (set! _aFile jvalue) jvalue)))
                (let/ec jcontinue
            (set! _index (JR.i32 (+ _index 1)))) (jloop))))
        (when (and (JR.send _file jm_isDirectory_0) (< _index 5))
            (begin
            (jreturn #t)))
        (jreturn #f))))))
(define (DirectoryFileVisitor.jclassValue) DirectoryFileVisitor%)
(JR.registerType "DirectoryFileVisitor" DirectoryFileVisitor%)

(define (DirectoryFileVisitor.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (DirectoryFileVisitor.jnew_0)
  (define this (new DirectoryFileVisitor% [jclass "DirectoryFileVisitor"]))
  (DirectoryFileVisitor.jinit_0 this)
  this)



