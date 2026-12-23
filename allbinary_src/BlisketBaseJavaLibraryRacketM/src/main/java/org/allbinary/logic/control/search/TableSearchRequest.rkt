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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../org/allbinary/globals/FREEBLISKET_PATH_GLOBALS.rkt" (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getMainPath_0)])
(lazy-require ["./SearchData.rkt" (SearchData.jstatic_FILENAME)])
(provide (all-defined-out))

(define TableSearchRequest%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.search.TableSearchRequest")
    (field [f_xslFile JR.null])
    (field [f_pageName JR.null])
    (field [f_contentType JR.null])
    (field [f_keywords JR.null])
    (field [f_searchParams JR.null])
    (define/public (jm_setKeywords_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_keywords this _value))))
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
    (define/public (jm_getKeywords_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_keywords this)))))
    (define/public (jm_getParams_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_searchParams this)))))
    (define/public (jm_getXslFile_0)
    (let ([_path JR.null])
      (let/ec jreturn
        (set! _path (JR.concat (JR.concat (URLGLOBALS.jm_getMainPath_0) (JR.get-field f_XSLPATH (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0))) (JR.get-field f_xslFile this)))
        (jreturn _path))))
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
(define (TableSearchRequest.jclassValue) TableSearchRequest%)
(JR.registerType "TableSearchRequest" TableSearchRequest%)

(define (TableSearchRequest.jinit_4 this _keywords _searchParams _xslFile _contentType)
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_keywords this _keywords)
        (JR.set-field! f_searchParams this _searchParams)
        (JR.set-field! f_xslFile this _xslFile)
        (JR.set-field! f_pageName this (JR.get-field f_pageName this))
        (JR.set-field! f_contentType this _contentType))))
(define (TableSearchRequest.jnew_4 _keywords _searchParams _xslFile _contentType)
  (define this (new TableSearchRequest% [jclass "TableSearchRequest"]))
  (TableSearchRequest.jinit_4 this _keywords _searchParams _xslFile _contentType)
  this)



