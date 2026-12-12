#lang racket/base
;; 
;; AllBinary Open License Version 1 
;; Copyright (c) 2022 AllBinary 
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
;; package org.allbinary

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/lang/System.rkt")
(lazy-require ["../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define DisposalUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.DisposalUtil")
    (field [f_commonStrings JR.null])
    (define/public (jm_disposeImage_1 _image)
    (let ([_mutableImage JR.null])
      (let/ec jreturn
        (when (JR.null? _image)
            (begin
            (jreturn (void))))
        (if (JR.send _image jm_isMutable_0)
            (begin
            (set! _mutableImage _image)
            (JR.send this jm_disposeResource_1 (JR.send _mutableImage jm_getImage_0)))
            (begin
            (void))))))
    (define/public (jm_disposeResource_1 _resource)
    (let ()
      (let/ec jreturn
        (when (not (JR.send _resource jm_isDisposed_0))
            (begin
            (JR.println (JR.get-field f_CLOSE (JR.get-field f_commonStrings this)))
            (JR.send _resource jm_dispose_0))))))))
(define (DisposalUtil.jclassValue) DisposalUtil%)
(JR.registerType "DisposalUtil" DisposalUtil%)

(define DisposalUtil.jcell_instance 'jnone)
(define (DisposalUtil.jstatic_instance)
  (when (eq? DisposalUtil.jcell_instance 'jnone) (set! DisposalUtil.jcell_instance (DisposalUtil.jnew_0)))
  DisposalUtil.jcell_instance)
(define (DisposalUtil.jsetstatic_instance value) (set! DisposalUtil.jcell_instance value))

(define (DisposalUtil.jinit_0 this)
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
  (void))
(define (DisposalUtil.jnew_0)
  (define this (new DisposalUtil% [jclass "DisposalUtil"]))
  (DisposalUtil.jinit_0 this)
  this)

(define (DisposalUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (DisposalUtil.jstatic_instance)))))



