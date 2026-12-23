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
;; package org.allbinary.business.user.quoterequest

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/Calendar.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../java/lang/Long.rkt"
  "../../../../../java/lang/Boolean.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/quoterequest/QuoteRequestData.rkt" (QuoteRequestData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/user/UserData.rkt" (UserData.jstatic_USERNAME)])
(lazy-require ["../../../../../org/allbinary/data/generator/QuoteRequestIdGenerator.rkt" (QuoteRequestIdGenerator.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/sql/AbSqlData.rkt" (AbSqlData.jstatic_MAXBLOB)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define QuoteRequest%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.business.user.quoterequest.QuoteRequest")
    (field [f_logUtil JR.null])
    (field [f_commonStrings JR.null])
    (field [f_id JR.null])
    (field [f_userName JR.null])
    (field [f_projectInfo JR.null])
    (field [f_userComments JR.null])
    (field [f_budget JR.null])
    (field [f_timeFrame JR.null])
    (field [f_comments JR.null])
    (define/public (jm_isValid_0)
    (let ([_valid JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to validate form" this (JR.get-field f_IS_VALID (JR.get-field f_commonStrings this)) _e)))
            (jreturn #f)))])
            (set! _valid #t)
            (when (or (or (JR.null? (JR.get-field f_userName this)) (< (string-length (JR.get-field f_userName this)) 4)) (> (string-length (JR.get-field f_userName this)) 250))
                (begin
                (set! _valid #f)))
            (when (or (or (JR.null? (JR.get-field f_projectInfo this)) (< (string-length (JR.get-field f_projectInfo this)) 0)) (> (string-length (JR.get-field f_projectInfo this)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (set! _valid #f)))
            (when (or (or (JR.null? (JR.get-field f_userComments this)) (< (string-length (JR.get-field f_userComments this)) 0)) (> (string-length (JR.get-field f_userComments this)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (set! _valid #f)))
            (when (or (or (JR.null? (JR.get-field f_budget this)) (< (string-length (JR.get-field f_budget this)) 0)) (> (string-length (JR.get-field f_budget this)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (set! _valid #f)))
            (when (or (or (JR.null? (JR.get-field f_timeFrame this)) (< (string-length (JR.get-field f_timeFrame this)) 0)) (> (string-length (JR.get-field f_timeFrame this)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (set! _valid #f)))
            (when (or (or (JR.null? (JR.get-field f_comments this)) (< (string-length (JR.get-field f_comments this)) 0)) (> (string-length (JR.get-field f_comments this)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (set! _valid #f)))
            (jreturn _valid)))))
    (define/public (jm_validationInfo_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to generate validation error info" this "validationInfo()" _e)))
            (jreturn "Error Validating Form")))])
            (set! _stringBuffer (StringMaker.jnew_0))
            (when (or (or (JR.null? (JR.get-field f_userName this)) (< (string-length (JR.get-field f_userName this)) 4)) (> (string-length (JR.get-field f_userName this)) 250))
                (begin
                (JR.send _stringBuffer jm_append_1 "Please enter a User Name with more than 4 characters.<br>")))
            (when (or (or (JR.null? (JR.get-field f_projectInfo this)) (< (string-length (JR.get-field f_projectInfo this)) 0)) (> (string-length (JR.get-field f_projectInfo this)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Please enter Project Info with less than " (JR.str (AbSqlData.jstatic_MAXBLOB))) " characters.<br>"))))
            (when (or (or (JR.null? (JR.get-field f_userComments this)) (< (string-length (JR.get-field f_userComments this)) 0)) (> (string-length (JR.get-field f_userComments this)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Please enter User Comments with less than " (JR.str (AbSqlData.jstatic_MAXBLOB))) " characters.<br>"))))
            (when (or (or (JR.null? (JR.get-field f_budget this)) (< (string-length (JR.get-field f_budget this)) 0)) (> (string-length (JR.get-field f_budget this)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Please enter Budget with less than " (JR.str (AbSqlData.jstatic_MAXBLOB))) " characters.<br>"))))
            (when (or (or (JR.null? (JR.get-field f_timeFrame this)) (< (string-length (JR.get-field f_timeFrame this)) 0)) (> (string-length (JR.get-field f_timeFrame this)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Please enter time frame with less than " (JR.str (AbSqlData.jstatic_MAXBLOB))) " characters.<br>"))))
            (when (or (or (JR.null? (JR.get-field f_comments this)) (< (string-length (JR.get-field f_comments this)) 0)) (> (string-length (JR.get-field f_comments this)) (AbSqlData.jstatic_MAXBLOB)))
                (begin
                (JR.send _stringBuffer jm_append_1 (JR.concat (JR.concat "Please enter comments with less than " (JR.str (AbSqlData.jstatic_MAXBLOB))) " characters.<br>"))))
            (jreturn (JR.send _stringBuffer jm_toString_0))))))
    (define/public (jm_toVector_0)
    (let ([_values JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _values (BasicArrayListD.jnew_0))
        (JR.send _values jm_add_1 (JR.get-field f_id this))
        (JR.send _values jm_add_1 (JR.get-field f_userName this))
        (JR.send _values jm_add_1 (JR.get-field f_projectInfo this))
        (JR.send _values jm_add_1 (JR.get-field f_userComments this))
        (JR.send _values jm_add_1 (JR.get-field f_budget this))
        (JR.send _values jm_add_1 (JR.get-field f_timeFrame this))
        (JR.send _values jm_add_1 (JR.get-field f_comments this))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _values jm_add_1 _time)
        (JR.send _values jm_add_1 _time)
        (jreturn _values))))
    (define/public (jm_toHashMap_0)
    (let ([_quoteRequestData JR.null][_values JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _quoteRequestData (QuoteRequestData.jm_getInstance_0))
        (set! _values (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _values jm_put_2 (UserData.jstatic_USERNAME) (JR.get-field f_userName this))
        (JR.send _values jm_put_2 (JR.get-field f_PROJECT_INFO _quoteRequestData) (JR.get-field f_projectInfo this))
        (JR.send _values jm_put_2 (JR.get-field f_CUSTOMER_COMMENTS _quoteRequestData) (JR.get-field f_userComments this))
        (JR.send _values jm_put_2 (JR.get-field f_BUDGET _quoteRequestData) (JR.get-field f_budget this))
        (JR.send _values jm_put_2 (JR.get-field f_TIMEFRAME _quoteRequestData) (JR.get-field f_timeFrame this))
        (JR.send _values jm_put_2 (JR.get-field f_COMMENTS _quoteRequestData) (JR.get-field f_comments this))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _values jm_put_2 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)) _time)
        (jreturn _values))))
    (define/public (jm_setUserName_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userName this _value))))
    (define/public (jm_setProjectInfo_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_projectInfo this _value))))
    (define/public (jm_setUserComments_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_userComments this _value))))
    (define/public (jm_setBudget_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_budget this _value))))
    (define/public (jm_setTimeFrame_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_timeFrame this _value))))
    (define/public (jm_setComments_1 _value)
    (let ([_stringUtil JR.null])
      (let/ec jreturn
        (JR.set-field! f_comments this _value)
        (set! _stringUtil (StringUtil.jm_getInstance_0))
        (when (JR.null? (JR.get-field f_comments this))
            (begin
            (JR.set-field! f_comments this (JR.get-field f_EMPTY_STRING _stringUtil)))))))
    (define/public (jm_getUserName_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userName this)))))
    (define/public (jm_getProjectInfo_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_projectInfo this)))))
    (define/public (jm_getUserComments_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_userComments this)))))
    (define/public (jm_getBudget_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_budget this)))))
    (define/public (jm_getTimeFrame_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_timeFrame this)))))
    (define/public (jm_getComments_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_comments this)))))))
(define (QuoteRequest.jclassValue) QuoteRequest%)
(JR.registerType "QuoteRequest" QuoteRequest%)

(define (QuoteRequest.jinit_2 this _userName _request)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    (let ([_quoteRequestData JR.null])
      (let/ec jreturn
        (set! _quoteRequestData (QuoteRequestData.jm_getInstance_0))
        (JR.set-field! f_id this (JR.send (QuoteRequestIdGenerator.jnew_0) jm_getNext_0))
        (JR.send this jm_setUserName_1 _userName)
        (JR.send this jm_setProjectInfo_1 (JR.send _request jm_getParameter_1 (JR.get-field f_PROJECT_INFO _quoteRequestData)))
        (JR.send this jm_setUserComments_1 (JR.send _request jm_getParameter_1 (JR.get-field f_CUSTOMER_COMMENTS _quoteRequestData)))
        (JR.send this jm_setBudget_1 (JR.send _request jm_getParameter_1 (JR.get-field f_BUDGET _quoteRequestData)))
        (JR.send this jm_setTimeFrame_1 (JR.send _request jm_getParameter_1 (JR.get-field f_TIMEFRAME _quoteRequestData)))
        (JR.send this jm_setComments_1 (JR.send _request jm_getParameter_1 (JR.get-field f_COMMENTS _quoteRequestData)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Created with: " (JR.str (JR.send this jm_toHashMap_0))) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (QuoteRequest.jnew_2 _userName _request)
  (define this (new QuoteRequest% [jclass "QuoteRequest"]))
  (QuoteRequest.jinit_2 this _userName _request)
  this)

(define (QuoteRequest.jinit_1 this _hashMap)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    (let ([_quoteRequestData JR.null])
      (let/ec jreturn
        (set! _quoteRequestData (QuoteRequestData.jm_getInstance_0))
        (JR.set-field! f_id this (JR.send _hashMap jm_get_1 (JR.get-field f_ID _quoteRequestData)))
        (JR.send this jm_setUserName_1 (JR.send _hashMap jm_get_1 (UserData.jstatic_USERNAME)))
        (JR.send this jm_setProjectInfo_1 (JR.send _hashMap jm_get_1 (JR.get-field f_PROJECT_INFO _quoteRequestData)))
        (JR.send this jm_setUserComments_1 (JR.send _hashMap jm_get_1 (JR.get-field f_CUSTOMER_COMMENTS _quoteRequestData)))
        (JR.send this jm_setBudget_1 (JR.send _hashMap jm_get_1 (JR.get-field f_BUDGET _quoteRequestData)))
        (JR.send this jm_setTimeFrame_1 (JR.send _hashMap jm_get_1 (JR.get-field f_TIMEFRAME _quoteRequestData)))
        (JR.send this jm_setComments_1 (JR.send _hashMap jm_get_1 (JR.get-field f_COMMENTS _quoteRequestData)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPER (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Created with: " (JR.str (JR.send this jm_toHashMap_0))) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (QuoteRequest.jnew_1 _hashMap)
  (define this (new QuoteRequest% [jclass "QuoteRequest"]))
  (QuoteRequest.jinit_1 this _hashMap)
  this)



