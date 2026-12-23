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
;; package org.allbinary.logic.visual.dhtml.html

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(provide (all-defined-out))

(define HtmlTags%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.dhtml.html.HtmlTags")
    (field [f_htmlTagVector JR.null])
    (define/public (jm_get_1 _index)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_htmlTagVector this) jm_get_1 _index)))))
    (define/public (jm_add_1 _htmlTag)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_htmlTagVector this) jm_add_1 _htmlTag))))
    (define/public (jm_size_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.get-field f_htmlTagVector this) jm_size_0)))))))
(define (HtmlTags.jclassValue) HtmlTags%)
(JR.registerType "HtmlTags" HtmlTags%)

(define (HtmlTags.jinit_0 this)
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_htmlTagVector this (BasicArrayListD.jnew_0)))))
(define (HtmlTags.jnew_0)
  (define this (new HtmlTags% [jclass "HtmlTags"]))
  (HtmlTags.jinit_0 this)
  this)



