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
;; package org.allbinary.input.automation

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/lang/System.rkt")
(lazy-require ["../../../../org/allbinary/logic/io/file/FilePathData.rkt" (FilePathData.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define ImageOutputData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.input.automation.ImageOutputData")))
(define (ImageOutputData.jclassValue) ImageOutputData%)
(JR.registerType "ImageOutputData" ImageOutputData%)

(define ImageOutputData.jcell_SAVE_PATH 'jnone)
(define (ImageOutputData.jstatic_SAVE_PATH)
  (when (eq? ImageOutputData.jcell_SAVE_PATH 'jnone) (set! ImageOutputData.jcell_SAVE_PATH (JR.send (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (System.jm_getProperty_1 "user.dir")) jm_appendchar_1 (JR.get-field f_SEPARATORCHAR (FilePathData.jm_getInstance_0))) jm_append_1 "saves") jm_appendchar_1 (JR.get-field f_SEPARATORCHAR (FilePathData.jm_getInstance_0))) jm_toString_0)))
  ImageOutputData.jcell_SAVE_PATH)
(define (ImageOutputData.jsetstatic_SAVE_PATH value) (set! ImageOutputData.jcell_SAVE_PATH value))

(define (ImageOutputData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (ImageOutputData.jnew_0)
  (define this (new ImageOutputData% [jclass "ImageOutputData"]))
  (ImageOutputData.jinit_0 this)
  this)



