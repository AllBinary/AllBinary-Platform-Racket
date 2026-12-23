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
;; package org.allbinary.logic.io.file.visitor

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/lang/Boolean.rkt"
  "./BooleanFileVisitor.rkt")
(provide (all-defined-out))
(provide (all-from-out "./BooleanFileVisitor.rkt"))

(define ExcludeFileExtensionsBooleanFileVisitor%
  (class BooleanFileVisitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.visitor.ExcludeFileExtensionsBooleanFileVisitor")
    (define/override (jm_visit_1 _file)
    (let ()
      (let/ec jreturn
        (when (= (JR.send (JR.send this jm_getFilterStringBasicArrayList_0) jm_size_0) 0)
            (begin
            (jreturn #t)))
        (jreturn (super jm_visit_1 _file)))))
    (define/override (jm_visit_2 _file _fileNameString)
    (let ([_fileNameAndExtension JR.null][_startIndex JR.null][_fileName JR.null])
      (let/ec jreturn
        (set! _fileNameAndExtension (JR.send _file jm_getPath_0))
        (when (> (string-length _fileNameAndExtension) (string-length _fileNameString))
            (begin
            (set! _startIndex (JR.i32 (- (string-length _fileNameAndExtension) (string-length _fileNameString))))
            (set! _fileName (JR.substring _fileNameAndExtension _startIndex))
            (when (= (JR.compareTo _fileName _fileNameString) 0)
                (begin
                (jreturn #f)))))
        (jreturn #t))))))
(define (ExcludeFileExtensionsBooleanFileVisitor.jclassValue) ExcludeFileExtensionsBooleanFileVisitor%)
(JR.registerType "ExcludeFileExtensionsBooleanFileVisitor" ExcludeFileExtensionsBooleanFileVisitor%)

(JR.registerClass! ExcludeFileExtensionsBooleanFileVisitor% BooleanFileVisitor% #f)

(define (ExcludeFileExtensionsBooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
  (BooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
    (let ()
      (let/ec jreturn
        (void))))
(define (ExcludeFileExtensionsBooleanFileVisitor.jnew_1 _filterStringBasicArrayList)
  (JR.clinitChain BooleanFileVisitor%)
  (define this (new ExcludeFileExtensionsBooleanFileVisitor% [jclass "ExcludeFileExtensionsBooleanFileVisitor"]))
  (ExcludeFileExtensionsBooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
  this)



