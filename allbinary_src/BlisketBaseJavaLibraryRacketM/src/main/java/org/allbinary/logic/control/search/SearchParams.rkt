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
  "../../../../../java/util/Set.rkt"
  "../../../../../java/lang/Integer.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/ModDomHelper.rkt" (ModDomHelper.jm_createNameValueNodes_4 ModDomHelper.jm_createNameValueNodes_3)])
(lazy-require ["../../../../../org/allbinary/data/tree/dom/ToDomHelper.rkt" (ToDomHelper.jm_convertNull_1)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["./SearchData.rkt" (SearchData.jstatic_PAGE SearchData.jstatic_COLUMNNAME SearchData.jstatic_COLUMNVALUE SearchData.jstatic_PARAMS SearchData.jstatic_FIELDS SearchData.jstatic_FIELD SearchData.jstatic_ORDER SearchData.jstatic_SORTBY SearchData.jstatic_LENGTH)])
(provide (all-defined-out))

(define SearchParams%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.search.SearchParams")
    (field [f_columnsAndSearchValues JR.null])
    (field [f_order JR.null])
    (field [f_sortBy JR.null])
    (field [f_listLength JR.null])
    (field [f_startPage JR.null])
    (field [f_endPage JR.null])
    (define/public (jm_add_2 _column _value)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_columnsAndSearchValues this) jm_put_2 _column _value))))
    (define/public (jm_setOrder_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_order this _value))))
    (define/public (jm_setSortBy_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_sortBy this _value))))
    (define/public (jm_setLength_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_listLength this _value))))
    (define/public (jm_setStartPage_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_startPage this _value))))
    (define/public (jm_setEndPage_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_endPage this _value))))
    (define/public (jm_get_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_columnsAndSearchValues this)))))
    (define/public (jm_getOrder_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_order this)))))
    (define/public (jm_getSortBy_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_sortBy this)))))
    (define/public (jm_getLength_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_listLength this)))))
    (define/public (jm_getLengthInt_0)
    (let ()
      (let/ec jreturn
        (if (not (JR.null? (JR.get-field f_listLength this)))
            (begin
            (jreturn (JR.get-field f_listLength this)))
            (begin
            (jreturn 0))))))
    (define/public (jm_getStartPage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_startPage this)))))
    (define/public (jm_getEndPage_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_endPage this)))))
    (define/public (jm_getStartPageInt_0)
    (let ()
      (let/ec jreturn
        (if (not (JR.null? (JR.get-field f_startPage this)))
            (begin
            (jreturn (JR.get-field f_startPage this)))
            (begin
            (jreturn 0))))))
    (define/public (jm_getEndPageInt_0)
    (let ()
      (let/ec jreturn
        (if (not (JR.null? (JR.get-field f_endPage this)))
            (begin
            (jreturn (JR.get-field f_endPage this)))
            (begin
            (jreturn 0))))))
    (define/public (jm_getParamsNode_1 _document)
    (let ([_paramsNode JR.null])
      (let/ec jreturn
        (set! _paramsNode (ModDomHelper.jm_createNameValueNodes_3 _document (SearchData.jstatic_PARAMS) (SearchData.jstatic_PARAMS)))
        (JR.send _paramsNode jm_appendChild_1 (JR.send this jm_getFieldsNode_1 _document))
        (JR.send _paramsNode jm_appendChild_1 (JR.send this jm_getOrderNode_1 _document))
        (JR.send _paramsNode jm_appendChild_1 (JR.send this jm_getSortByNode_1 _document))
        (JR.send _paramsNode jm_appendChild_1 (JR.send this jm_getLengthNode_1 _document))
        (jreturn _paramsNode))))
    (define/public (jm_getFieldsNode_1 _document)
    (let ([_fieldsNode JR.null][_set JR.null][_searchValueArray JR.null][_size JR.null][_key JR.null][_searchValue JR.null][_index JR.null])
      (let/ec jreturn
        (set! _fieldsNode (ModDomHelper.jm_createNameValueNodes_3 _document (SearchData.jstatic_FIELDS) (JR.str (JR.send (JR.get-field f_columnsAndSearchValues this) jm_size_0))))
        (set! _set (JR.send (JR.get-field f_columnsAndSearchValues this) jm_keySet_0))
        (set! _searchValueArray (JR.send _set jm_toArray_0))
        (set! _size (JR.length _searchValueArray))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _key (vector-ref _searchValueArray _index))
            (set! _searchValue (JR.send (JR.get-field f_columnsAndSearchValues this) jm_get_1 _key))
            (JR.send _fieldsNode jm_appendChild_1 (ModDomHelper.jm_createNameValueNodes_4 _document (SearchData.jstatic_FIELD) _key (ToDomHelper.jm_convertNull_1 _searchValue))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _fieldsNode))))
    (define/public (jm_getOrderNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn (ModDomHelper.jm_createNameValueNodes_3 _document (SearchData.jstatic_ORDER) (ToDomHelper.jm_convertNull_1 (JR.send this jm_getOrder_0)))))))
    (define/public (jm_getSortByNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn (ModDomHelper.jm_createNameValueNodes_3 _document (SearchData.jstatic_SORTBY) (ToDomHelper.jm_convertNull_1 (JR.send this jm_getSortBy_0)))))))
    (define/public (jm_getLengthNode_1 _document)
    (let ()
      (let/ec jreturn
        (jreturn (ModDomHelper.jm_createNameValueNodes_3 _document (SearchData.jstatic_LENGTH) (ToDomHelper.jm_convertNull_1 (JR.send this jm_getLength_0)))))))))
(define (SearchParams.jclassValue) SearchParams%)
(JR.registerType "SearchParams" SearchParams%)

(define (SearchParams.jinit_1 this _request)
    
    
    
    
    
    
    (let ([_page JR.null][_index JR.null][_columnName JR.null][_columnValue JR.null])
      (let/ec jreturn
        (JR.set-field! f_columnsAndSearchValues this (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send this jm_setLength_1 (JR.send _request jm_getParameter_1 (SearchData.jstatic_LENGTH)))
        (JR.send this jm_setOrder_1 (JR.send _request jm_getParameter_1 (SearchData.jstatic_ORDER)))
        (set! _page (JR.send _request jm_getParameter_1 (SearchData.jstatic_PAGE)))
        (JR.send this jm_setStartPage_1 _page)
        (JR.send this jm_setEndPage_1 _page)
        (JR.send this jm_setSortBy_1 (JR.send _request jm_getParameter_1 (SearchData.jstatic_SORTBY)))
        (set! _index 0)
        (set! _columnName (JR.send _request jm_getParameter_1 (JR.concat (SearchData.jstatic_COLUMNNAME) "[0]")))
        (set! _columnValue (JR.send _request jm_getParameter_1 (JR.concat (SearchData.jstatic_COLUMNVALUE) "[0]")))
        (let/ec jbreak (let jloop () (when (not (JR.null? _columnName))
                (let/ec jcontinue
            (JR.send this jm_add_2 _columnName _columnValue)
            (set! _index (JR.i32 (+ _index 1)))
            (set! _columnName (JR.send _request jm_getParameter_1 (JR.concat (JR.concat (JR.concat (SearchData.jstatic_COLUMNNAME) "[") (JR.str _index)) "]")))
            (set! _columnValue (JR.send _request jm_getParameter_1 (JR.concat (JR.concat (JR.concat (SearchData.jstatic_COLUMNVALUE) "[") (JR.str _index)) "]")))) (jloop)))))))
(define (SearchParams.jnew_1 _request)
  (define this (new SearchParams% [jclass "SearchParams"]))
  (SearchParams.jinit_1 this _request)
  this)



