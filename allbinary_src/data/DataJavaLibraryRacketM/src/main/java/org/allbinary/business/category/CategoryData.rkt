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
;; package org.allbinary.business.category

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt")
(lazy-require ["../../../../org/allbinary/logic/io/file/CommonDataFileStrings.rkt" (CommonDataFileStrings.jm_getInstance_0)])
(provide (all-defined-out))

(define CategoryData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.category.CategoryData")
    (field [f_PARENT JR.null])
    (field [f_NAME JR.null])
    (field [f_PATH JR.null])
    (field [f_LABEL JR.null])
    (field [f_VIEW JR.null])
    (field [f_LEVEL JR.null])
    (field [f_REQUEST JR.null])
    (field [f_ROOTCATEGORY JR.null])
    (field [f_UNCRYPTED_EXTENSION JR.null])
    (field [f_ENCRYPTED_EXTENSION JR.null])))
(define (CategoryData.jclassValue) CategoryData%)
(JR.registerType "CategoryData" CategoryData%)

(define CategoryData.jcell_instance 'jnone)
(define (CategoryData.jstatic_instance)
  (when (eq? CategoryData.jcell_instance 'jnone) (set! CategoryData.jcell_instance (CategoryData.jnew_0)))
  CategoryData.jcell_instance)
(define (CategoryData.jsetstatic_instance value) (set! CategoryData.jcell_instance value))

(define (CategoryData.jinit_0 this)
    (set-field! f_PARENT this "CATEGORY_PARENT")
    (set-field! f_NAME this "CATEGORY_NAME")
    (set-field! f_PATH this "CATEGORY_PATH")
    (set-field! f_LABEL this "CATEGORY_LABEL")
    (set-field! f_VIEW this "CATEGORY_VIEW_CATEGORY")
    (set-field! f_LEVEL this "CATEGORY_LEVEL")
    (set-field! f_REQUEST this "request")
    (set-field! f_ROOTCATEGORY this "Category")
    (set-field! f_UNCRYPTED_EXTENSION this (JR.get-field f_UNCRYPTED_EXTENSION (CommonDataFileStrings.jm_getInstance_0)))
    (set-field! f_ENCRYPTED_EXTENSION this (JR.get-field f_ENCRYPTED_EXTENSION (CommonDataFileStrings.jm_getInstance_0)))
    (let ()
      (let/ec jreturn (void))))
(define (CategoryData.jnew_0)
  (define this (new CategoryData% [jclass "CategoryData"]))
  (CategoryData.jinit_0 this)
  this)

(define (CategoryData.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (CategoryData.jstatic_instance)))))



