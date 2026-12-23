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
  "../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define FileData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.FileData")
    (field [f_NAME JR.null])
    (field [f_ISFILE JR.null])
    (field [f_ISDIRECTORY JR.null])
    (field [f_ISHIDDEN JR.null])
    (field [f_ISABSOLUTE JR.null])
    (field [f_ROOT_NAME JR.null])
    (field [f_PATH JR.null])
    (field [f_ABSOLUTE_PATH JR.null])
    (field [f_CANONICAL_PATH JR.null])
    (field [f_PARENT JR.null])
    (field [f_MINLEN 0])
    (field [f_MAXLEN 0])
    (field [f_MAXIMAGEFILESIZE 0])
    (field [f_MINIMAGEFILESIZE 0])
    (field [f_MAXDOWNLOADABLEFILESIZE 0])
    (field [f_MINDOWNLOADABLEFILESIZE 0])))
(define (FileData.jclassValue) FileData%)
(JR.registerType "FileData" FileData%)

(define FileData.jcell_instance 'jnone)
(define (FileData.jstatic_instance)
  (when (eq? FileData.jcell_instance 'jnone) (set! FileData.jcell_instance (FileData.jnew_0)))
  FileData.jcell_instance)
(define (FileData.jsetstatic_instance value) (set! FileData.jcell_instance value))

(define (FileData.jinit_0 this)
    (set-field! f_NAME this "FILE_NAME")
    (set-field! f_ISFILE this "FILE_ISFILE")
    (set-field! f_ISDIRECTORY this "FILE_ISDIRECTORY")
    (set-field! f_ISHIDDEN this "FILE_ISHIDDEN")
    (set-field! f_ISABSOLUTE this "FILE_ISABSOLUTE")
    (set-field! f_ROOT_NAME this "FILE_ROOT_NAME")
    (set-field! f_PATH this "FILE_PATH")
    (set-field! f_ABSOLUTE_PATH this "FILE_ABSOLUTE_PATH")
    (set-field! f_CANONICAL_PATH this "FILE_CANONICAL_PATH")
    (set-field! f_PARENT this "FILE_PARENT")
    (set-field! f_MINLEN this 1)
    (set-field! f_MAXLEN this 120)
    (set-field! f_MAXIMAGEFILESIZE this 1048576)
    (set-field! f_MINIMAGEFILESIZE this 32)
    (set-field! f_MAXDOWNLOADABLEFILESIZE this (JR.i32 (* 1048576 20)))
    (set-field! f_MINDOWNLOADABLEFILESIZE this 1)
    (let ()
      (let/ec jreturn (void))))
(define (FileData.jnew_0)
  (define this (new FileData% [jclass "FileData"]))
  (FileData.jinit_0 this)
  this)

(define (FileData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FileData.jstatic_instance)))))



