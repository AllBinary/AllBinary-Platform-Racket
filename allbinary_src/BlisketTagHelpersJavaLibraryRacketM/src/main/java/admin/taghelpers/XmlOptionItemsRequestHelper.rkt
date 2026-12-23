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
;; package admin.taghelpers

(require racket/class racket/lazy-require
  "../../allbinary_java.rkt"
  "../../java/util/Calendar.rkt"
  "../../java/util/HashMap.rkt"
  "../../java/lang/Long.rkt"
  "./ModifyTable.rkt")
(lazy-require ["../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/business/user/commerce/inventory/item/option/XmlOptionItemData.rkt" (XmlOptionItemData.jstatic_XML_FILE_STATUS XmlOptionItemData.jstatic_OPTION_XML_FILE)])
(lazy-require ["../../org/allbinary/data/tables/user/commerce/inventory/item/options/XmlOptionItemsEntityFactory.rkt" (XmlOptionItemsEntityFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./ModifyTable.rkt"))

(define XmlOptionItemsRequestHelper%
  (class ModifyTable%
    (super-new)
    (define/override (jm_getClass_0) "admin.taghelpers.XmlOptionItemsRequestHelper")
    (field [f_logUtil JR.null])
    (field [f_basicItemData JR.null])
    (field [f_request JR.null])
    (field [f_id JR.null])
    (field [f_xmlFileStatus JR.null])
    (field [f_optionXmlFile JR.null])
    (field [f_timeEntered JR.null])
    (field [f_lastModified JR.null])
    (define/public (jm_getFormData_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_id this (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.get-field f_ID (JR.get-field f_basicItemData this))))
        (JR.set-field! f_xmlFileStatus this (JR.send (JR.get-field f_request this) jm_getParameter_1 (XmlOptionItemData.jstatic_XML_FILE_STATUS)))
        (JR.set-field! f_optionXmlFile this (JR.send (JR.get-field f_request this) jm_getParameter_1 (XmlOptionItemData.jstatic_OPTION_XML_FILE)))
        (JR.set-field! f_timeEntered this (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0))))
        (JR.set-field! f_lastModified this (JR.send (JR.get-field f_request this) jm_getParameter_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)))))))
    (define/public (jm_getHashMap_0)
    (let ([_values JR.null][_calendar JR.null][_time JR.null])
      (let/ec jreturn
        (set! _values (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _values jm_put_2 (JR.get-field f_ID (JR.get-field f_basicItemData this)) (JR.get-field f_id this))
        (JR.send _values jm_put_2 (XmlOptionItemData.jstatic_XML_FILE_STATUS) (JR.get-field f_xmlFileStatus this))
        (JR.send _values jm_put_2 (XmlOptionItemData.jstatic_OPTION_XML_FILE) (JR.get-field f_optionXmlFile this))
        (set! _calendar (Calendar.jm_getInstance_0))
        (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
        (JR.send _values jm_put_2 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)) _time)
        (jreturn _values))))
    (define/override (jm_insert_0)
    (let ([_calendar JR.null][_time JR.null][_values JR.null][_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error (JR.concat (JR.concat "Failed to insert " (JR.get-field f_id this)) " into items table"))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "inserts()" _e)))
            (jreturn _error)))])
            (set! _calendar (Calendar.jm_getInstance_0))
            (set! _time (JR.copyString (JR.str (JR.send _calendar jm_getTimeInMillis_0))))
            (set! _values (BasicArrayListD.jnew_0))
            (JR.send _values jm_add_1 (JR.get-field f_id this))
            (JR.send _values jm_add_1 (JR.get-field f_xmlFileStatus this))
            (JR.send _values jm_add_1 (JR.get-field f_optionXmlFile this))
            (JR.send _values jm_add_1 _time)
            (JR.send _values jm_add_1 _time)
            (JR.send (JR.send (XmlOptionItemsEntityFactory.jm_getInstance_0) jm_getXmlOptionItemsEntityInstance_0) jm_insert_1 _values)
            (set! _success (JR.concat (JR.concat "Successfully inserted " (JR.get-field f_id this)) " into items table"))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "insert()")))
            (jreturn _success)))))
    (define/override (jm_delete_0)
    (let ([_success JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error "Failed to delete")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "delete()" _e)))
            (jreturn _error)))])
            (JR.send (JR.send (XmlOptionItemsEntityFactory.jm_getInstance_0) jm_getXmlOptionItemsEntityInstance_0) jm_delete_1 (JR.get-field f_id this))
            (set! _success "Successfully deleted")
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 _success this "delete()")))
            (jreturn _success)))))
    (define/override (jm_update_0)
    (let ([_success JR.null][_values JR.null][_error JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (set! _error (JR.concat "Failed to update: " (JR.get-field f_id this)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGSERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "update()" _e)))
            (jreturn _error)))])
            (set! _success "Update Successful")
            (set! _values (JR.send this jm_getHashMap_0))
            (JR.send (JR.send (XmlOptionItemsEntityFactory.jm_getInstance_0) jm_getXmlOptionItemsEntityInstance_0) jm_update_1 _values)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLTAGS (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send (JR.send (JR.send (StringMaker.jnew_0) jm_append_1 (JR.get-field f_id this)) jm_append_1 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0))) jm_append_1 _success) jm_toString_0) this "update()")))
            (jreturn _success)))))))
(define (XmlOptionItemsRequestHelper.jclassValue) XmlOptionItemsRequestHelper%)
(JR.registerType "XmlOptionItemsRequestHelper" XmlOptionItemsRequestHelper%)

(JR.registerClass! XmlOptionItemsRequestHelper% ModifyTable% #f)

(define (XmlOptionItemsRequestHelper.jinit_2 this _hashMap _pageContext)
  (ModifyTable.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    
    
    
    
    
    
    (let ()
      (let/ec jreturn
        (JR.set-field! f_request this (JR.send _pageContext jm_getRequest_0))
        (JR.send this jm_getFormData_0))))
(define (XmlOptionItemsRequestHelper.jnew_2 _hashMap _pageContext)
  (JR.clinitChain ModifyTable%)
  (define this (new XmlOptionItemsRequestHelper% [jclass "XmlOptionItemsRequestHelper"]))
  (XmlOptionItemsRequestHelper.jinit_2 this _hashMap _pageContext)
  this)



