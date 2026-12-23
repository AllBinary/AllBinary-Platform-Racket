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
;; package org.allbinary.data.tables.category

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "./CategoryEntityInterface.rkt")
(lazy-require ["../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/category/CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/init/db/InventoryDbInitInfo.rkt" (InventoryDbInitInfo.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./CategoryEntityInterface.rkt"))

(define CategoryEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.category.CategoryEntity")
    (inherit/super jm_deleteWhere_2 jm_createTable_1 jm_updateWhere_3)
    (define/override (jm_insert_1 jp1)
      (cond
        [(and (JR.namedInstance? jp1 "Category"))
         ((lambda (_category)
    (let ([_categoryVector JR.null][_values JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_INSERT this) _e)))))])
            (set! _categoryVector (JR.send _category jm_toVector_0))
            (set! _values (BasicArrayListD.jnew_0))
            (JR.send _values jm_add_1 (JR.send _categoryVector jm_get_1 0))
            (JR.send _values jm_add_1 (JR.send _categoryVector jm_get_1 1))
            (super jm_insert_1 _values)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_INSERT this)))))))) jp1)]
        [else
         ((lambda (_values)
    (let ()
      (let/ec jreturn
        (super jm_insert_1 _values)))) jp1)]))
    (define/public (jm_delete_1 _value)
    (let ()
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)) _e)))))])
            (super jm_deleteWhere_2 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)) _value)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)))))))))
    (define/public (jm_createTableStatement_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_tableName this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_LEVEL (CategoryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/public (jm_update_1 _updatedValues)
    (let ()
      (let/ec jreturn
        (super jm_updateWhere_3 (JR.get-field f_NAME (CategoryData.jm_getInstance_0)) (JR.send _updatedValues jm_get_1 (JR.get-field f_NAME (CategoryData.jm_getInstance_0))) _updatedValues))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))))
(define (CategoryEntity.jclassValue) CategoryEntity%)
(JR.registerType "CategoryEntity" CategoryEntity%)

(JR.registerClass! CategoryEntity% AbSqlBean% #f)

(define (CategoryEntity.jinit_1 this _categoryFactoryInterface)
  (AbSqlBean.jinit_1 this (InventoryDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "categories")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (CategoryEntity.jnew_1 _categoryFactoryInterface)
  (JR.clinitChain AbSqlBean%)
  (define this (new CategoryEntity% [jclass "CategoryEntity"]))
  (CategoryEntity.jinit_1 this _categoryFactoryInterface)
  this)

(define (CategoryEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (InventoryDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "categories")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this)))))
(define (CategoryEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new CategoryEntity% [jclass "CategoryEntity"]))
  (CategoryEntity.jinit_0 this)
  this)



