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
;; package org.allbinary.data.tables.advertisement.areas

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "./AdvertisementAreasEntityInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/advertisement/area/AdvertisementArea.rkt" (AdvertisementArea.jnew_1)])
(lazy-require ["../../../../../../org/allbinary/business/advertisement/area/AdvertisementAreaData.rkt" (AdvertisementAreaData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/advertisement/campaign/AdvertisementCampaignData.rkt" (AdvertisementCampaignData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./AdvertisementAreasEntityInterface.rkt"))

(define AdvertisementAreasEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntity")
    (inherit/super jm_deleteWhere_2 jm_getRows_1 jm_getRow_1 jm_createTable_1 jm_updateWhere_3)
    (define/public (jm_delete_1 _value)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)) _e)))))])
            (super jm_deleteWhere_2 (JR.get-field f_ID (EntryData.jm_getInstance_0)) _value)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)))))))))
    (define/public (jm_get_1 _storeName)
    (let ([_keysAndValues JR.null][_hashMapVector JR.null][_vector JR.null][_size JR.null][_hashMap JR.null][_index JR.null])
      (let/ec jreturn
        (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) _storeName)
        (set! _hashMapVector (super jm_getRows_1 _keysAndValues))
        (set! _vector (BasicArrayListD.jnew_0))
        (set! _size (JR.send _hashMapVector jm_size_0))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _hashMap (JR.send _hashMapVector jm_get_1 _index))
            (when (not (JR.null? _hashMap))
                (begin
                (JR.send _vector jm_add_1 (AdvertisementArea.jnew_1 _hashMap)))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (jreturn _vector))))
    (define/public (jm_get_2 _storeName _advertisementAreaName)
    (let ([_keysAndValues JR.null][_hashMap JR.null])
      (let/ec jreturn
        (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) _storeName)
        (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME (AdvertisementAreaData.jm_getInstance_0)) _advertisementAreaName)
        (set! _hashMap (super jm_getRow_1 _keysAndValues))
        (if (not (JR.null? _hashMap))
            (begin
            (jreturn (AdvertisementArea.jnew_1 _hashMap)))
            (begin
            (jreturn JR.null))))))
    (define/public (jm_createTableStatement_0)
    (let ([_advertisementAreaData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _advertisementAreaData (AdvertisementAreaData.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.send this jm_getTableName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this)))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_NAME _advertisementAreaData)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_DESCRIPTION _advertisementAreaData)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_CONSTRAINTS _advertisementAreaData)) jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_NAME (AdvertisementCampaignData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0))) jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_NAME _advertisementAreaData)) jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ([_returnStr JR.null])
      (let/ec jreturn
        (set! _returnStr (super jm_createTable_1 (JR.send this jm_createTableStatement_0)))
        (jreturn _returnStr))))
    (define/public (jm_update_1 _updatedValues)
    (let ()
      (let/ec jreturn
        (super jm_updateWhere_3 (JR.get-field f_NAME (AdvertisementAreaData.jm_getInstance_0)) (JR.send _updatedValues jm_get_1 (JR.get-field f_NAME (AdvertisementAreaData.jm_getInstance_0))) _updatedValues))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))
    (define/override (jm_insert_1 _values)
    (let ()
      (let/ec jreturn
        (super jm_insert_1 _values))))))
(define (AdvertisementAreasEntity.jclassValue) AdvertisementAreasEntity%)
(JR.registerType "AdvertisementAreasEntity" AdvertisementAreasEntity%)

(JR.registerClass! AdvertisementAreasEntity% AbSqlBean% #f)

(define (AdvertisementAreasEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "advertisements")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (AdvertisementAreasEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new AdvertisementAreasEntity% [jclass "AdvertisementAreasEntity"]))
  (AdvertisementAreasEntity.jinit_0 this)
  this)



