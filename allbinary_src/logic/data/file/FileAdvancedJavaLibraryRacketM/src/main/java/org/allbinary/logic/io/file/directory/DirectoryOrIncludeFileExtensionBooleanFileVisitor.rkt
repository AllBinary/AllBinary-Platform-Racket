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
  "../../../../../../org/allbinary/logic/io/file/visitor/IncludeFileExtensionsBooleanFileVisitor.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/io/file/visitor/IncludeFileExtensionsBooleanFileVisitor.rkt"))

(define DirectoryOrIncludeFileExtensionBooleanFileVisitor%
  (class IncludeFileExtensionsBooleanFileVisitor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor")
    (field [f_includesString JR.null])
    (define/override (jm_visit_1 _file)
    (let ()
      (let/ec jreturn
        (when (JR.send _file jm_isDirectory_0)
            (begin
            (jreturn #t)))
        (if (or (JR.null? (JR.get-field f_includesString this)) (>= (JR.send (JR.send _file jm_getAbsolutePath_0) jm_indexOf_1 (JR.get-field f_includesString this)) 0))
            (begin
            (jreturn (super jm_visit_1 _file)))
            (begin
            (jreturn #f))))))))
(define (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclassValue) DirectoryOrIncludeFileExtensionBooleanFileVisitor%)
(JR.registerType "DirectoryOrIncludeFileExtensionBooleanFileVisitor" DirectoryOrIncludeFileExtensionBooleanFileVisitor%)

(JR.registerClass! DirectoryOrIncludeFileExtensionBooleanFileVisitor% IncludeFileExtensionsBooleanFileVisitor% #f)

(define (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
  (IncludeFileExtensionsBooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_includesString this JR.null))))
(define (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_1 _filterStringBasicArrayList)
  (JR.clinitChain IncludeFileExtensionsBooleanFileVisitor%)
  (define this (new DirectoryOrIncludeFileExtensionBooleanFileVisitor% [jclass "DirectoryOrIncludeFileExtensionBooleanFileVisitor"]))
  (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
  this)

(define (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_2 this _filterStringBasicArrayList _includesString)
  (IncludeFileExtensionsBooleanFileVisitor.jinit_1 this _filterStringBasicArrayList)
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_includesString this _includesString))))
(define (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_2 _filterStringBasicArrayList _includesString)
  (JR.clinitChain IncludeFileExtensionsBooleanFileVisitor%)
  (define this (new DirectoryOrIncludeFileExtensionBooleanFileVisitor% [jclass "DirectoryOrIncludeFileExtensionBooleanFileVisitor"]))
  (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_2 this _filterStringBasicArrayList _includesString)
  this)



