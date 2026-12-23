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
;; package org.allbinary.data.tables.user.commerce.inventory.item

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "../../../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "./InventoryEntityInterface.rkt")
(lazy-require ["../../../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/init/db/InventoryDbInitInfo.rkt" (InventoryDbInitInfo.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/inventory/item/BasicItem.rkt" (BasicItem.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./InventoryEntityInterface.rkt"))

(define InventoryEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity")
    (inherit/super jm_getRows_1 jm_getRow_1 jm_getField_3 jm_createTable_1 jm_updateWhere_3)
    (field [f_basicItemData JR.null])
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
    (define/public (jm_delete_1 _value)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)) _e)))))])
            (super jm_deleteWhere_2 (JR.get-field f_ID (JR.get-field f_basicItemData this)) _value)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)))))))))
    (define/public (jm_getItems_1 _storeFrontInterface)
    (let ([_itemVector JR.null][_keysAndValues JR.null][_itemHashMapVector JR.null][_size JR.null][_itemHashMap JR.null][_category JR.null][_i JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Getting Items For: " (JR.send _storeFrontInterface jm_getName_0)) this "getItems")))
        (set! _itemVector (BasicArrayListD.jnew_0))
        (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (set! _itemHashMapVector (super jm_getRows_1 _keysAndValues))
        (set! _size (JR.send _itemHashMapVector jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _itemHashMap (JR.send _itemHashMapVector jm_get_1 _i))
            (when (not (JR.null? _itemHashMap))
                (begin
                (set! _category (JR.send _itemHashMap jm_get_1 (JR.get-field f_CATEGORY (JR.get-field f_basicItemData this))))
                (when (and (not (JR.send (StringValidationUtil.jm_getInstance_0) jm_isEmpty_1 _category)) (JR.startsWith _category (JR.send _storeFrontInterface jm_getCategoryPath_0)))
                    (begin
                    (JR.send _itemVector jm_add_1 (BasicItem.jnew_1 _itemHashMap)))))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _itemVector))))
    (define/public (jm_getItem_1 _id)
    (let ([_keysAndValues JR.null][_itemHashMap JR.null])
      (let/ec jreturn
        (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _keysAndValues jm_put_2 (JR.get-field f_ID (JR.get-field f_basicItemData this)) _id)
        (set! _itemHashMap (super jm_getRow_1 _keysAndValues))
        (if (not (JR.null? _itemHashMap))
            (begin
            (jreturn (BasicItem.jnew_1 _itemHashMap)))
            (begin
            (jreturn JR.null))))))
    (define/public (jm_getWeight_1 _id)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_getField_3 (JR.get-field f_ID (JR.get-field f_basicItemData this)) _id (JR.get-field f_WEIGHT (JR.get-field f_basicItemData this)))))))
    (define/public (jm_createTableStatement_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_tableName this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_ID (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NUMBER (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_INBASKETS (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_WEIGHT (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 " VARCHAR(20) NOT NULL,")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_ENABLE (EntryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NEWORUSED (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SUMMARY (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DISTRIBUTOR (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_IDUSEDBYDISTRIBUTOR (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PRODUCEDBY (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PRODUCTIONDATE (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_STARTPRODUCTIONDATE (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DESCRIPTION (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CATEGORY (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TYPE (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SMALLIMAGE (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MEDIUMIMAGE (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_LARGEIMAGE (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PRICE (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 " VARCHAR(20) NOT NULL,")
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_COMMENT (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CUSTOMS (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DOWNLOADS (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_GROUPS (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_OPTIONS (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PERMISSIONS (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SPECIALS (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_ID (JR.get-field f_basicItemData this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/public (jm_update_1 _updatedValues)
    (let ()
      (let/ec jreturn
        (super jm_updateWhere_3 (JR.get-field f_ID (JR.get-field f_basicItemData this)) (JR.send _updatedValues jm_get_1 (JR.get-field f_ID (JR.get-field f_basicItemData this))) _updatedValues))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))
    (define/override (jm_deleteWhere_2 _key _value)
    (let ()
      (let/ec jreturn
        (super jm_deleteWhere_2 _key _value))))))
(define (InventoryEntity.jclassValue) InventoryEntity%)
(JR.registerType "InventoryEntity" InventoryEntity%)

(JR.registerClass! InventoryEntity% AbSqlBean% #f)

(define (InventoryEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (InventoryDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    (set-field! f_tableName this "basicinventory")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (InventoryEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new InventoryEntity% [jclass "InventoryEntity"]))
  (InventoryEntity.jinit_0 this)
  this)



