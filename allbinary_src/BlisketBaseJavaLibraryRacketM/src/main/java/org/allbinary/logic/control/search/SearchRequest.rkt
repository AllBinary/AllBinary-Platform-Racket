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
;; package org.allbinary.logic.control.search

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/business/context/AbContext.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["./SearchData.rkt" (SearchData.jstatic_FILENAME)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/business/context/AbContext.rkt"))

(define SearchRequest%
  (class AbContext%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.search.SearchRequest")
    (field [f_xslFile JR.null])
    (field [f_pageName JR.null])
    (field [f_contentType JR.null])
    (field [f_searchParams JR.null])
    (field [f_storeFront JR.null])
    (define/public (jm_setStoreFront_1 _storeFront)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_storeFront this _storeFront))))
    (define/public (jm_setParams_1 _searchParams)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_searchParams this _searchParams))))
    (define/public (jm_setXslFile_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_xslFile this _value))))
    (define/public (jm_setFileBaseName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pageName this _value))))
    (define/public (jm_setContentType_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_contentType this _value))))
    (define/public (jm_getStoreFront_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_storeFront this)))))
    (define/public (jm_getParams_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_searchParams this)))))
    (define/public (jm_getXslFile_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_xslFile this)))))
    (define/public (jm_getFileBaseName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_pageName this)))))
    (define/public (jm_getContentType_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_contentType this)))))
    (define/public (jm_getFileBaseNameNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn (ModDomHelper.jm_createNameValueNodes_3 _document (SearchData.jstatic_FILENAME) (JR.send this jm_getFileBaseName_0))))))))
(define (SearchRequest.jclassValue) SearchRequest%)
(JR.registerType "SearchRequest" SearchRequest%)

(JR.registerClass! SearchRequest% AbContext% #f)

(define (SearchRequest.jinit_6 this _storeFront _searchParams _xslFile _contentType _propertiesHashMap _pageContext)
  (AbContext.jinit_2 this _propertiesHashMap _pageContext)
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_storeFront this _storeFront)
        (JR.set-field! f_searchParams this _searchParams)
        (JR.set-field! f_xslFile this _xslFile)
        (JR.set-field! f_pageName this (JR.get-field f_pageName this))
        (JR.set-field! f_contentType this _contentType))))
(define (SearchRequest.jnew_6 _storeFront _searchParams _xslFile _contentType _propertiesHashMap _pageContext)
  (JR.clinitChain AbContext%)
  (define this (new SearchRequest% [jclass "SearchRequest"]))
  (SearchRequest.jinit_6 this _storeFront _searchParams _xslFile _contentType _propertiesHashMap _pageContext)
  this)



