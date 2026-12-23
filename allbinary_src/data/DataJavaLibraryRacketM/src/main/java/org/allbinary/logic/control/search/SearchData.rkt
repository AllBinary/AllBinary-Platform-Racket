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
(provide (all-defined-out))

(define SearchData%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.control.search.SearchData")))
(define (SearchData.jclassValue) SearchData%)
(JR.registerType "SearchData" SearchData%)

(define SearchData.jcell_TOTAL_NUMBER_PAGES 'jnone)
(define (SearchData.jstatic_TOTAL_NUMBER_PAGES)
  (when (eq? SearchData.jcell_TOTAL_NUMBER_PAGES 'jnone) (set! SearchData.jcell_TOTAL_NUMBER_PAGES "SEARCHDATA_TOTALNUMBEROFPAGES"))
  SearchData.jcell_TOTAL_NUMBER_PAGES)
(define (SearchData.jsetstatic_TOTAL_NUMBER_PAGES value) (set! SearchData.jcell_TOTAL_NUMBER_PAGES value))

(define SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE 'jnone)
(define (SearchData.jstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE)
  (when (eq? SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE 'jnone) (set! SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE "SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE"))
  SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE)
(define (SearchData.jsetstatic_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE value) (set! SearchData.jcell_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE value))

(define SearchData.jcell_TOTAL_NUMBER_ITEMS 'jnone)
(define (SearchData.jstatic_TOTAL_NUMBER_ITEMS)
  (when (eq? SearchData.jcell_TOTAL_NUMBER_ITEMS 'jnone) (set! SearchData.jcell_TOTAL_NUMBER_ITEMS "SEARCHDATA_TOTALNUMBEROFITEMS"))
  SearchData.jcell_TOTAL_NUMBER_ITEMS)
(define (SearchData.jsetstatic_TOTAL_NUMBER_ITEMS value) (set! SearchData.jcell_TOTAL_NUMBER_ITEMS value))

(define SearchData.jcell_DEFAULT_PAGE_LENGTH 'jnone)
(define (SearchData.jstatic_DEFAULT_PAGE_LENGTH)
  (when (eq? SearchData.jcell_DEFAULT_PAGE_LENGTH 'jnone) (set! SearchData.jcell_DEFAULT_PAGE_LENGTH 10))
  SearchData.jcell_DEFAULT_PAGE_LENGTH)
(define (SearchData.jsetstatic_DEFAULT_PAGE_LENGTH value) (set! SearchData.jcell_DEFAULT_PAGE_LENGTH value))

(define SearchData.jcell_GENERATESTATICPAGES 'jnone)
(define (SearchData.jstatic_GENERATESTATICPAGES)
  (when (eq? SearchData.jcell_GENERATESTATICPAGES 'jnone) (set! SearchData.jcell_GENERATESTATICPAGES "Generate Static Pages"))
  SearchData.jcell_GENERATESTATICPAGES)
(define (SearchData.jsetstatic_GENERATESTATICPAGES value) (set! SearchData.jcell_GENERATESTATICPAGES value))

(define SearchData.jcell_SEARCHBYSUMMARY 'jnone)
(define (SearchData.jstatic_SEARCHBYSUMMARY)
  (when (eq? SearchData.jcell_SEARCHBYSUMMARY 'jnone) (set! SearchData.jcell_SEARCHBYSUMMARY "Search By Summary"))
  SearchData.jcell_SEARCHBYSUMMARY)
(define (SearchData.jsetstatic_SEARCHBYSUMMARY value) (set! SearchData.jcell_SEARCHBYSUMMARY value))

(define SearchData.jcell_SEARCHBYDESCRIPTION 'jnone)
(define (SearchData.jstatic_SEARCHBYDESCRIPTION)
  (when (eq? SearchData.jcell_SEARCHBYDESCRIPTION 'jnone) (set! SearchData.jcell_SEARCHBYDESCRIPTION "Search By Description"))
  SearchData.jcell_SEARCHBYDESCRIPTION)
(define (SearchData.jsetstatic_SEARCHBYDESCRIPTION value) (set! SearchData.jcell_SEARCHBYDESCRIPTION value))

(define SearchData.jcell_SEARCHBYCATEGORY 'jnone)
(define (SearchData.jstatic_SEARCHBYCATEGORY)
  (when (eq? SearchData.jcell_SEARCHBYCATEGORY 'jnone) (set! SearchData.jcell_SEARCHBYCATEGORY "Search By Category"))
  SearchData.jcell_SEARCHBYCATEGORY)
(define (SearchData.jsetstatic_SEARCHBYCATEGORY value) (set! SearchData.jcell_SEARCHBYCATEGORY value))

(define SearchData.jcell_SEARCHCATEGORIES 'jnone)
(define (SearchData.jstatic_SEARCHCATEGORIES)
  (when (eq? SearchData.jcell_SEARCHCATEGORIES 'jnone) (set! SearchData.jcell_SEARCHCATEGORIES "Search Categories"))
  SearchData.jcell_SEARCHCATEGORIES)
(define (SearchData.jsetstatic_SEARCHCATEGORIES value) (set! SearchData.jcell_SEARCHCATEGORIES value))

(define SearchData.jcell_FILENAME 'jnone)
(define (SearchData.jstatic_FILENAME)
  (when (eq? SearchData.jcell_FILENAME 'jnone) (set! SearchData.jcell_FILENAME "SEARCHDATA_BASEFILENAME"))
  SearchData.jcell_FILENAME)
(define (SearchData.jsetstatic_FILENAME value) (set! SearchData.jcell_FILENAME value))

(define SearchData.jcell_COLUMNNAME 'jnone)
(define (SearchData.jstatic_COLUMNNAME)
  (when (eq? SearchData.jcell_COLUMNNAME 'jnone) (set! SearchData.jcell_COLUMNNAME "COLUMN_NAME"))
  SearchData.jcell_COLUMNNAME)
(define (SearchData.jsetstatic_COLUMNNAME value) (set! SearchData.jcell_COLUMNNAME value))

(define SearchData.jcell_COLUMNVALUE 'jnone)
(define (SearchData.jstatic_COLUMNVALUE)
  (when (eq? SearchData.jcell_COLUMNVALUE 'jnone) (set! SearchData.jcell_COLUMNVALUE "COLUMN_VALUE"))
  SearchData.jcell_COLUMNVALUE)
(define (SearchData.jsetstatic_COLUMNVALUE value) (set! SearchData.jcell_COLUMNVALUE value))

(define SearchData.jcell_PARAMS 'jnone)
(define (SearchData.jstatic_PARAMS)
  (when (eq? SearchData.jcell_PARAMS 'jnone) (set! SearchData.jcell_PARAMS "SEARCHDATA_PARAMS"))
  SearchData.jcell_PARAMS)
(define (SearchData.jsetstatic_PARAMS value) (set! SearchData.jcell_PARAMS value))

(define SearchData.jcell_LENGTH 'jnone)
(define (SearchData.jstatic_LENGTH)
  (when (eq? SearchData.jcell_LENGTH 'jnone) (set! SearchData.jcell_LENGTH "SEARCHDATA_LENGTH"))
  SearchData.jcell_LENGTH)
(define (SearchData.jsetstatic_LENGTH value) (set! SearchData.jcell_LENGTH value))

(define SearchData.jcell_ORDER 'jnone)
(define (SearchData.jstatic_ORDER)
  (when (eq? SearchData.jcell_ORDER 'jnone) (set! SearchData.jcell_ORDER "SEARCHDATA_ORDER"))
  SearchData.jcell_ORDER)
(define (SearchData.jsetstatic_ORDER value) (set! SearchData.jcell_ORDER value))

(define SearchData.jcell_PAGE 'jnone)
(define (SearchData.jstatic_PAGE)
  (when (eq? SearchData.jcell_PAGE 'jnone) (set! SearchData.jcell_PAGE "SEARCHDATA_PAGE"))
  SearchData.jcell_PAGE)
(define (SearchData.jsetstatic_PAGE value) (set! SearchData.jcell_PAGE value))

(define SearchData.jcell_FIELDS 'jnone)
(define (SearchData.jstatic_FIELDS)
  (when (eq? SearchData.jcell_FIELDS 'jnone) (set! SearchData.jcell_FIELDS "SEARCHDATA_FIELDS"))
  SearchData.jcell_FIELDS)
(define (SearchData.jsetstatic_FIELDS value) (set! SearchData.jcell_FIELDS value))

(define SearchData.jcell_FIELD 'jnone)
(define (SearchData.jstatic_FIELD)
  (when (eq? SearchData.jcell_FIELD 'jnone) (set! SearchData.jcell_FIELD "SEARCHDATA_FIELD"))
  SearchData.jcell_FIELD)
(define (SearchData.jsetstatic_FIELD value) (set! SearchData.jcell_FIELD value))

(define SearchData.jcell_SORTBY 'jnone)
(define (SearchData.jstatic_SORTBY)
  (when (eq? SearchData.jcell_SORTBY 'jnone) (set! SearchData.jcell_SORTBY "SEARCHDATA_SORTBY"))
  SearchData.jcell_SORTBY)
(define (SearchData.jsetstatic_SORTBY value) (set! SearchData.jcell_SORTBY value))

(define SearchData.jcell_TYPE 'jnone)
(define (SearchData.jstatic_TYPE)
  (when (eq? SearchData.jcell_TYPE 'jnone) (set! SearchData.jcell_TYPE "SEARCHDATA_TYPE"))
  SearchData.jcell_TYPE)
(define (SearchData.jsetstatic_TYPE value) (set! SearchData.jcell_TYPE value))

(define SearchData.jcell_PAGE_INFO 'jnone)
(define (SearchData.jstatic_PAGE_INFO)
  (when (eq? SearchData.jcell_PAGE_INFO 'jnone) (set! SearchData.jcell_PAGE_INFO "pageInfo"))
  SearchData.jcell_PAGE_INFO)
(define (SearchData.jsetstatic_PAGE_INFO value) (set! SearchData.jcell_PAGE_INFO value))

(define SearchData.jcell_SEARCH 'jnone)
(define (SearchData.jstatic_SEARCH)
  (when (eq? SearchData.jcell_SEARCH 'jnone) (set! SearchData.jcell_SEARCH "search"))
  SearchData.jcell_SEARCH)
(define (SearchData.jsetstatic_SEARCH value) (set! SearchData.jcell_SEARCH value))

(define SearchData.jcell_MAKEPUBLIC 'jnone)
(define (SearchData.jstatic_MAKEPUBLIC)
  (when (eq? SearchData.jcell_MAKEPUBLIC 'jnone) (set! SearchData.jcell_MAKEPUBLIC "Make Public"))
  SearchData.jcell_MAKEPUBLIC)
(define (SearchData.jsetstatic_MAKEPUBLIC value) (set! SearchData.jcell_MAKEPUBLIC value))

(define (SearchData.jinit_0 this)
    (let ()
      (let/ec jreturn (void))))
(define (SearchData.jnew_0)
  (define this (new SearchData% [jclass "SearchData"]))
  (SearchData.jinit_0 this)
  this)



