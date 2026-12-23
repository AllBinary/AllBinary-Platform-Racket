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
;; package org.allbinary.logic.communication.http

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/TsUtil.rkt" (TsUtil.jm_getInstance_0)])
(lazy-require ["./AcceptableResponseFactory.rkt" (AcceptableResponseFactory.jm_getInstance_0)])
(provide (all-defined-out))

(define AcceptableResponseUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.communication.http.AcceptableResponseUtil")
    (field [f_candidateVector JR.null])
    (field [f_tagNameVector JR.null])
    (define/public (jm_get_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_candidateVector this) jm_get_1 _index)))))
    (define/public (jm_getTagName_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_tagNameVector this) jm_get_1 _index)))))
    (define/public (jm_size_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_candidateVector this) jm_size_0)))))))
(define (AcceptableResponseUtil.jclassValue) AcceptableResponseUtil%)
(JR.registerType "AcceptableResponseUtil" AcceptableResponseUtil%)

(define AcceptableResponseUtil.jclinit_done #f)
(define (AcceptableResponseUtil.jclinit)
  (unless AcceptableResponseUtil.jclinit_done
    (set! AcceptableResponseUtil.jclinit_done #t)
    (AcceptableResponseUtil.jinitializer)))

(JR.registerClass! AcceptableResponseUtil% #f AcceptableResponseUtil.jclinit)

(define AcceptableResponseUtil.jcell_instance 'jnone)
(define (AcceptableResponseUtil.jstatic_instance)
  (AcceptableResponseUtil.jclinit)
  (when (eq? AcceptableResponseUtil.jcell_instance 'jnone) (set! AcceptableResponseUtil.jcell_instance (AcceptableResponseUtil.jnew_0)))
  AcceptableResponseUtil.jcell_instance)
(define (AcceptableResponseUtil.jsetstatic_instance value)
  (AcceptableResponseUtil.jclinit) (set! AcceptableResponseUtil.jcell_instance value))

(define (AcceptableResponseUtil.jinit_0 this)
    (set-field! f_candidateVector this (BasicArrayListD.jnew_0))
    (set-field! f_tagNameVector this (BasicArrayListD.jnew_0))
  (void))
(define (AcceptableResponseUtil.jnew_0)
  (AcceptableResponseUtil.jclinit)
  (define this (new AcceptableResponseUtil% [jclass "AcceptableResponseUtil"]))
  (AcceptableResponseUtil.jinit_0 this)
  this)

(define (AcceptableResponseUtil.jm_getInstance_0)
  (AcceptableResponseUtil.jclinit)
    (let ()
      (let/ec jreturn
        (jreturn (AcceptableResponseUtil.jstatic_instance)))))

(define (AcceptableResponseUtil.jinitializer)
    (let ()
      (let/ec jreturn
        (JR.send (TsUtil.jm_getInstance_0) jm_hashCode_1 (JR.get-field f_HTML (AcceptableResponseFactory.jm_getInstance_0))))))



