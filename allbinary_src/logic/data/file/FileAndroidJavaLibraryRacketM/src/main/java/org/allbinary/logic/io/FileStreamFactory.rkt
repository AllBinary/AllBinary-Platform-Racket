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
;; package org.allbinary.logic.io

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/data/resource/ResourceUtil.rkt" (ResourceUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/NullUtil.rkt" (NullUtil.jm_getInstance_0)])
(lazy-require ["./AbFileInputStream.rkt" (AbFileInputStream.jnew_1)])
(lazy-require ["./AbFileOutputStream.rkt" (AbFileOutputStream.jnew_1)])
(provide (all-defined-out))

(define FileStreamFactory%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.FileStreamFactory")
    (field [f_context JR.null])
    (define/public (jm_getFileInputStreamInstance_2 _path _fileName)
    (let ()
      (let/ec jreturn
        (jreturn (AbFileInputStream.jnew_1 (JR.send (JR.send this jm_getContext_0) jm_openFileInput_1 _fileName))))))
    (define/public (jm_getFileOutputStreamInstance_2 _path _fileName)
    (let ([_context JR.null])
      (let/ec jreturn
        (set! _context (JR.send this jm_getContext_0))
        (JR.send _context jm_deleteFile_1 _fileName)
        (jreturn (AbFileOutputStream.jnew_1 (JR.send _context jm_openFileOutput_2 _fileName 0))))))
    (define/public (jm_delete_2 _path _fileName)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getContext_0) jm_deleteFile_1 _fileName))))
    (define/public (jm_getContext_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_context this)))))))
(define (FileStreamFactory.jclassValue) FileStreamFactory%)
(JR.registerType "FileStreamFactory" FileStreamFactory%)

(define FileStreamFactory.jcell_SINGLETON 'jnone)
(define (FileStreamFactory.jstatic_SINGLETON)
  (when (eq? FileStreamFactory.jcell_SINGLETON 'jnone) (set! FileStreamFactory.jcell_SINGLETON (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0))))
  FileStreamFactory.jcell_SINGLETON)
(define (FileStreamFactory.jsetstatic_SINGLETON value) (set! FileStreamFactory.jcell_SINGLETON value))

(define (FileStreamFactory.jinit_1 this _context)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_context this _context))))
(define (FileStreamFactory.jnew_1 _context)
  (define this (new FileStreamFactory% [jclass "FileStreamFactory"]))
  (FileStreamFactory.jinit_1 this _context)
  this)

(define (FileStreamFactory.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (when (eq? (FileStreamFactory.jstatic_SINGLETON) (JR.get-field f_NULL_OBJECT (NullUtil.jm_getInstance_0)))
            (begin
            (set! FileStreamFactory.jcell_SINGLETON (FileStreamFactory.jnew_1 (JR.send (ResourceUtil.jm_getInstance_0) jm_getContext_0)))))
        (jreturn (FileStreamFactory.jstatic_SINGLETON)))))



