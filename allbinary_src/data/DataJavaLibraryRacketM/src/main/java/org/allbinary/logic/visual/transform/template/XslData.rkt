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
;; package org.allbinary.logic.visual.transform.template

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define XslData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.template.XslData")
    (field [f_NAME JR.null])
    (field [f_ROOT_IMPORT_URI JR.null])))
(define (XslData.jclassValue) XslData%)
(JR.registerType "XslData" XslData%)

(define XslData.jcell_instance 'jnone)
(define (XslData.jstatic_instance)
  (when (eq? XslData.jcell_instance 'jnone) (set! XslData.jcell_instance (XslData.jnew_0)))
  XslData.jcell_instance)
(define (XslData.jsetstatic_instance value) (set! XslData.jcell_instance value))

(define (XslData.jinit_0 this)
    (set-field! f_NAME this "XSL_NAME")
    (set-field! f_ROOT_IMPORT_URI this "ROOT_IMPORT_URI")
    (let ()
      (let/ec jreturn (void))))
(define (XslData.jnew_0)
  (define this (new XslData% [jclass "XslData"]))
  (XslData.jinit_0 this)
  this)

(define (XslData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (XslData.jstatic_instance)))))



