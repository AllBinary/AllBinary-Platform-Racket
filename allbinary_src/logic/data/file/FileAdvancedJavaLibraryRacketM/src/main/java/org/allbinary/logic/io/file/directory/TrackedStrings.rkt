#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2026 AllBinary 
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
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define TrackedStrings%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.directory.TrackedStrings")
    (field [f_TARGET_PATH_WINDOWS JR.null])
    (field [f_TARGET_PATH_UNIX JR.null])
    (field [f_HTML_TEMP JR.null])
    (field [f_APPLICATION JR.null])
    (field [f_APP JR.null])
    (field [f_GIT_COMMAND JR.null])
    (field [f_CHANGE_DIRECTORY_OPTION JR.null])
    (field [f_LIST_FILES_COMMAND JR.null])
    (field [f_ERROR_UNMATCH_OPTION JR.null])
    (field [f_PATHSPEC_SEPARATOR JR.null])
    (field [f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE JR.null])))
(define (TrackedStrings.jclassValue) TrackedStrings%)
(JR.registerType "TrackedStrings" TrackedStrings%)

(define TrackedStrings.jcell_instance 'jnone)
(define (TrackedStrings.jstatic_instance)
  (when (eq? TrackedStrings.jcell_instance 'jnone) (set! TrackedStrings.jcell_instance (TrackedStrings.jnew_0)))
  TrackedStrings.jcell_instance)
(define (TrackedStrings.jsetstatic_instance value) (set! TrackedStrings.jcell_instance value))

(define (TrackedStrings.jinit_0 this)
    (set-field! f_TARGET_PATH_WINDOWS this "\\target\\")
    (set-field! f_TARGET_PATH_UNIX this "/target/")
    (set-field! f_HTML_TEMP this "HTMLTemp")
    (set-field! f_APPLICATION this "Application")
    (set-field! f_APP this "\\app")
    (set-field! f_GIT_COMMAND this "git")
    (set-field! f_CHANGE_DIRECTORY_OPTION this "-C")
    (set-field! f_LIST_FILES_COMMAND this "ls-files")
    (set-field! f_ERROR_UNMATCH_OPTION this "--error-unmatch")
    (set-field! f_PATHSPEC_SEPARATOR this "--")
    (set-field! f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE this "-z")
  (void))
(define (TrackedStrings.jnew_0)
  (define this (new TrackedStrings% [jclass "TrackedStrings"]))
  (TrackedStrings.jinit_0 this)
  this)

(define (TrackedStrings.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (TrackedStrings.jstatic_instance)))))



