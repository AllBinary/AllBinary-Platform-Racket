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
;; package org.allbinary.logic.io.file

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/FileNotFoundException.rkt")
(lazy-require ["../../../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["./AbFile.rkt" (AbFile.jm_createAbFileFromRawPath_1 AbFile.jm_createAbFileWithChild_2)])
(provide (all-defined-out))

(define FileFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.FileFactory")
    (field [f_context JR.null])
    (define/public (jm_isFile_1 _path)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "FileNotFoundException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (jreturn #f)))])
            (JR.send (JR.get-field f_context this) jm_openFileInput_1 _path)
            (jreturn #t)))))
    (define/public (jm_getContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_context this)))))
    (define/public (jm_getFile_1 _filePath)
    (let ()
      (let/ec jreturn
        (jreturn (AbFile.jm_createAbFileFromRawPath_1 _filePath)))))
    (define/public (jm_getInstance_2 _file _childFilePath)
    (let ()
      (let/ec jreturn
        (jreturn (AbFile.jm_createAbFileWithChild_2 _file _childFilePath)))))))
(define (FileFactory.jclassValue) FileFactory%)
(JR.registerType "FileFactory" FileFactory%)

(define FileFactory.jcell_SINGLETON 'jnone)
(define (FileFactory.jstatic_SINGLETON)
  (when (eq? FileFactory.jcell_SINGLETON 'jnone) (set! FileFactory.jcell_SINGLETON (FileFactory.jnew_1 (JR.send (ResourceUtil.jm_getInstance_0) jm_getContext_0))))
  FileFactory.jcell_SINGLETON)
(define (FileFactory.jsetstatic_SINGLETON value) (set! FileFactory.jcell_SINGLETON value))

(define (FileFactory.jinit_1 this _context)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_context this _context))))
(define (FileFactory.jnew_1 _context)
  (define this (new FileFactory% [jclass "FileFactory"]))
  (FileFactory.jinit_1 this _context)
  this)

(define (FileFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FileFactory.jstatic_SINGLETON)))))



