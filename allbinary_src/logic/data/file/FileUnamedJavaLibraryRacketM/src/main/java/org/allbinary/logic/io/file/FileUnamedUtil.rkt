#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2025 AllBinary 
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
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(provide (all-defined-out))

(define FileUnamedUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.io.file.FileUnamedUtil")
    (field [f_commonSeps JR.null])
    (define/public (jm_process_1 _string)
    (let ([_simplifiedString JR.null])
      (let/ec jreturn
        (set! _simplifiedString (JR.toLowerCase _string))
        (set! _simplifiedString (JR.replace _simplifiedString (JR.get-field f_SPACE (JR.get-field f_commonSeps this)) (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this))))
        (set! _simplifiedString (JR.replace _simplifiedString (JR.get-field f_DASH (JR.get-field f_commonSeps this)) (JR.get-field f_UNDERSCORE (JR.get-field f_commonSeps this))))
        (jreturn _simplifiedString))))))
(define (FileUnamedUtil.jclassValue) FileUnamedUtil%)
(JR.registerType "FileUnamedUtil" FileUnamedUtil%)

(define FileUnamedUtil.jcell_instance 'jnone)
(define (FileUnamedUtil.jstatic_instance)
  (when (eq? FileUnamedUtil.jcell_instance 'jnone) (set! FileUnamedUtil.jcell_instance (FileUnamedUtil.jnew_0)))
  FileUnamedUtil.jcell_instance)
(define (FileUnamedUtil.jsetstatic_instance value) (set! FileUnamedUtil.jcell_instance value))

(define (FileUnamedUtil.jinit_0 this)
    (set-field! f_commonSeps this (CommonSeps.jm_getInstance_0))
  (void))
(define (FileUnamedUtil.jnew_0)
  (define this (new FileUnamedUtil% [jclass "FileUnamedUtil"]))
  (FileUnamedUtil.jinit_0 this)
  this)

(define (FileUnamedUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FileUnamedUtil.jstatic_instance)))))



