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
  "../../../../../../java/io/File.rkt"
  "../../../../../../java/io/FileFilter.rkt"
  "../../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../../org/allbinary/logic/io/file/FileWrapperUtil.rkt" (FileWrapperUtil.jm_wrapFile_1)])
(provide (all-defined-out))

(define VisitorFileFilter%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.filter.VisitorFileFilter")
    (field [f_booleanVisitorInterface JR.null])
    (define/public (jm_accept_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "File"))
         ((lambda (_file)
    (let ([_abFile JR.null][_isFileAcceptable JR.null])
      (let/ec jreturn
        (set! _abFile (FileWrapperUtil.jm_wrapFile_1 _file))
        (set! _isFileAcceptable (JR.send (JR.get-field f_booleanVisitorInterface this) jm_visit_1 _abFile))
        (jreturn (or _isFileAcceptable (JR.send _file jm_isDirectory_0)))))) jp1)]
        [else
         ((lambda (_file)
    (let ([_isFileAcceptable JR.null])
      (let/ec jreturn
        (set! _isFileAcceptable (JR.send (JR.get-field f_booleanVisitorInterface this) jm_visit_1 _file))
        (jreturn (or _isFileAcceptable (JR.send _file jm_isDirectory_0)))))) jp1)]))))
(define (VisitorFileFilter.jclassValue) VisitorFileFilter%)
(JR.registerType "VisitorFileFilter" VisitorFileFilter%)

(define (VisitorFileFilter.jinit_1 this _booleanVisitorInterface)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_booleanVisitorInterface this _booleanVisitorInterface))))
(define (VisitorFileFilter.jnew_1 _booleanVisitorInterface)
  (define this (new VisitorFileFilter% [jclass "VisitorFileFilter"]))
  (VisitorFileFilter.jinit_1 this _booleanVisitorInterface)
  this)



