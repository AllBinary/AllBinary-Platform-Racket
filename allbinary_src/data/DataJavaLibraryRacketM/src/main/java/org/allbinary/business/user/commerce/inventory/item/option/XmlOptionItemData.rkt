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
;; package org.allbinary.business.user.commerce.inventory.item.option

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt")
(provide (all-defined-out))

(define XmlOptionItemData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.commerce.inventory.item.option.XmlOptionItemData")))
(define (XmlOptionItemData.jclassValue) XmlOptionItemData%)
(JR.registerType "XmlOptionItemData" XmlOptionItemData%)

(define XmlOptionItemData.jcell_XML_FILE_STATUS 'jnone)
(define (XmlOptionItemData.jstatic_XML_FILE_STATUS)
  (when (eq? XmlOptionItemData.jcell_XML_FILE_STATUS 'jnone) (set! XmlOptionItemData.jcell_XML_FILE_STATUS "XMLOPTIONITEM_XML_FILE_STATUS"))
  XmlOptionItemData.jcell_XML_FILE_STATUS)
(define (XmlOptionItemData.jsetstatic_XML_FILE_STATUS value) (set! XmlOptionItemData.jcell_XML_FILE_STATUS value))

(define XmlOptionItemData.jcell_OPTION_XML_FILE 'jnone)
(define (XmlOptionItemData.jstatic_OPTION_XML_FILE)
  (when (eq? XmlOptionItemData.jcell_OPTION_XML_FILE 'jnone) (set! XmlOptionItemData.jcell_OPTION_XML_FILE "XMLOPTIONITEM_OPTION_XML_FILE"))
  XmlOptionItemData.jcell_OPTION_XML_FILE)
(define (XmlOptionItemData.jsetstatic_OPTION_XML_FILE value) (set! XmlOptionItemData.jcell_OPTION_XML_FILE value))

(define (XmlOptionItemData.jinit_0 this)
  (void))
(define (XmlOptionItemData.jnew_0)
  (define this (new XmlOptionItemData% [jclass "XmlOptionItemData"]))
  (XmlOptionItemData.jinit_0 this)
  this)



