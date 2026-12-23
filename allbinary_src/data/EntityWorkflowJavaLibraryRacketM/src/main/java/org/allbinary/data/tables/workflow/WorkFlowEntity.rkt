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
;; package org.allbinary.data.tables.workflow

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "./WorkFlowEntityInterface.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/DynamicObjectData.rkt" (DynamicObjectData.jstatic_NAME)])
(lazy-require ["../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/control/workflow/DbWorkFlowFactory.rkt" (DbWorkFlowFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/control/workflow/WorkFlowData.rkt" (WorkFlowData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./WorkFlowEntityInterface.rkt"))

(define WorkFlowEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.workflow.WorkFlowEntity")
    (inherit/super jm_deleteWhere_1 jm_getRow_1 jm_getRows_1 jm_updateWhere_2 jm_createTable_1)
    (field [f_abeClientInformation JR.null])
    (field [f_METHOD_GET JR.null])
    (field [f_METHOD_UPDATE JR.null])
    (define/override (jm_insert_1 _values)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_INSERT this) _e)))))])
            (super jm_insert_1 _values)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_INSERT this))))))))
    (define/public (jm_delete_2 _name _storeName)
    (let ([_keysAndValues JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)) _e)))))])
            (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0)) _name)
            (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) _storeName)
            (super jm_deleteWhere_1 _keysAndValues)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)))))))))
    (define/public (jm_get_2 _name _storeName)
    (let ([_keysAndValues JR.null][_hashMap JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "LicensingException")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_GET this) _e)))
            (raise _e)))][(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_GET this) _e)))
            (raise _e)))])
            (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0)) _name)
            (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) _storeName)
            (set! _hashMap (super jm_getRow_1 _keysAndValues))
            (jreturn (JR.send (DbWorkFlowFactory.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) _hashMap))))))
    (define/public (jm_get_1 _storeName)
    (let ([_workFlowsVector JR.null][_keysAndValues JR.null][_hashMapVector JR.null][_size JR.null][_workFlowHashMap JR.null][_i JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_GET this) _e)))
            (jreturn JR.null)))])
            (set! _workFlowsVector (BasicArrayListD.jnew_0))
            (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) _storeName)
            (set! _hashMapVector (super jm_getRows_1 _keysAndValues))
            (set! _size (JR.send _hashMapVector jm_size_0))
            (begin
                (set! _i 0)
                (let/ec jbreak (let jloop () (when (< _i _size)
                    (let/ec jcontinue
                (set! _workFlowHashMap (JR.send _hashMapVector jm_get_1 _i))
                (when (not (JR.null? _workFlowHashMap))
                    (begin
                    (JR.send _workFlowsVector jm_add_1 (JR.send (DbWorkFlowFactory.jm_getInstance_0) jm_getInstance_2 (JR.get-field f_abeClientInformation this) _workFlowHashMap)))))
                    (set! _i (JR.i32 (+ _i 1))) (jloop)))))
            (jreturn _workFlowsVector)))))
    (define/public (jm_update_1 _updatedValues)
    (let ([_wherekeysAndValues JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_METHOD_UPDATE this) _e)))))])
            (set! _wherekeysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _wherekeysAndValues jm_put_2 (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0)) (JR.send _updatedValues jm_get_1 (JR.get-field f_NAME (WorkFlowData.jm_getInstance_0))))
            (JR.send _wherekeysAndValues jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) (JR.send _updatedValues jm_get_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))))
            (super jm_updateWhere_2 _wherekeysAndValues _updatedValues)))))
    (define/public (jm_createTableStatement_0)
    (let ([_workFlowData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _workFlowData (WorkFlowData.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_tableName this)) jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_NAME _workFlowData)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (DynamicObjectData.jstatic_NAME)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_DATA _workFlowData)) jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_NAME _workFlowData)) jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))))
(define (WorkFlowEntity.jclassValue) WorkFlowEntity%)
(JR.registerType "WorkFlowEntity" WorkFlowEntity%)

(JR.registerClass! WorkFlowEntity% AbSqlBean% #f)

(define (WorkFlowEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    (set-field! f_tableName this "workflows")
    (set-field! f_METHOD_GET this "get()")
    (set-field! f_METHOD_UPDATE this "update")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (WorkFlowEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new WorkFlowEntity% [jclass "WorkFlowEntity"]))
  (WorkFlowEntity.jinit_0 this)
  this)



