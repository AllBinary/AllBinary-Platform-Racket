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
;; package org.allbinary.data.tables.transform.info

(require racket/class racket/lazy-require
  "../../../../../../allbinary_java.rkt"
  "../../../../../../java/util/HashMap.rkt"
  "../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "./TransformInfoEntityInterface.rkt")
(lazy-require ["../../../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/entry/EntryData.rkt" (EntryData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/business/init/db/UserDbInitInfo.rkt" (UserDbInitInfo.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/data/tree/dom/document/DomDocumentHelper.rkt" (DomDocumentHelper.jm_create_1)])
(lazy-require ["../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/control/crypt/Encoder.rkt" (Encoder.jm_decode_1)])
(lazy-require ["../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../org/allbinary/logic/system/security/licensing/ServiceClientInformationInterfaceFactory.rkt" (ServiceClientInformationInterfaceFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/visual/transform/info/TransformInfoData.rkt" (TransformInfoData.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./TransformInfoEntityInterface.rkt"))

(define TransformInfoEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.transform.info.TransformInfoEntity")
    (inherit/super jm_deleteWhere_2 jm_getRow_1 jm_createTable_1 jm_updateWhere_3)
    (field [f_abeClientInformation JR.null])
    (field [f_transformInfoFactoryInterface JR.null])
    (field [f_transformInfoObjectConfigAndManipulatorFactoryInterface JR.null])
    (field [f_transformInfoObjectConfigGeneratorFactoryInterface JR.null])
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
            (super jm_deleteWhere_2 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0)) _value)
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_SUCCESS (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)))))))))
    (define/public (jm_get_3 _name _propertiesHashMap _pageContext)
    (let ([_transformInfoData JR.null][_keysAndValues JR.null][_hashMap JR.null][_anyType JR.null][_string JR.null][_objectData JR.null])
      (let/ec jreturn
        (set! _transformInfoData (TransformInfoData.jm_getInstance_0))
        (set! _keysAndValues (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _keysAndValues jm_put_2 (JR.get-field f_NAME _transformInfoData) _name)
        (set! _hashMap (super jm_getRow_1 _keysAndValues))
        (if (not (JR.null? _hashMap))
            (begin
            (set! _anyType (JR.send _hashMap jm_get_1 (JR.get-field f_OBJECTCONFIG _transformInfoData)))
            (when (not (JR.null? _anyType))
                (begin
                (set! _string _anyType)
                (JR.send _hashMap jm_put_2 (JR.get-field f_OBJECTCONFIG _transformInfoData) (JR.copyString (Encoder.jm_decode_1 _string)))))
            (set! _objectData (JR.send _hashMap jm_get_1 (JR.get-field f_DATA _transformInfoData)))
            (when (not (JR.null? _objectData))
                (begin
                (set! _string _objectData)
                (JR.send _hashMap jm_put_2 (JR.get-field f_DATA _transformInfoData) (JR.copyString (Encoder.jm_decode_1 _string)))))
            (jreturn (JR.send (JR.get-field f_transformInfoFactoryInterface this) jm_getInstance_3 _hashMap _propertiesHashMap _pageContext)))
            (begin
            (jreturn JR.null))))))
    (define/public (jm_getObjectConfigs_1 _storeName)
    (let ([_objectConfigVector JR.null][_objectConfigColumnVector JR.null][_size JR.null][_objectConfigString JR.null][_i JR.null])
      (let/ec jreturn
        (set! _objectConfigVector (BasicArrayListD.jnew_0))
        (set! _objectConfigColumnVector (JR.send this jm_getColumnWhere_3 (JR.get-field f_OBJECTCONFIG (TransformInfoData.jm_getInstance_0)) (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) _storeName))
        (set! _size (JR.send _objectConfigColumnVector jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _objectConfigString (JR.send _objectConfigColumnVector jm_get_1 _i))
            (set! _objectConfigString (JR.copyString (Encoder.jm_decode_1 _objectConfigString)))
            (JR.send _objectConfigVector jm_add_1 (JR.send (JR.get-field f_transformInfoObjectConfigAndManipulatorFactoryInterface this) jm_getInstance_3 (JR.get-field f_abeClientInformation this) this (DomDocumentHelper.jm_create_1 _objectConfigString))))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _objectConfigVector))))
    (define/public (jm_getNames_1 _storeName)
    (let ([_viewNameVector JR.null][_columnVector JR.null][_size JR.null][_viewNameString JR.null][_i JR.null])
      (let/ec jreturn
        (set! _viewNameVector (BasicArrayListD.jnew_0))
        (set! _columnVector (JR.send this jm_getColumnWhere_3 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0)) (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) _storeName))
        (set! _size (JR.send _columnVector jm_size_0))
        (begin
            (set! _i 0)
            (let/ec jbreak (let jloop () (when (< _i _size)
                (let/ec jcontinue
            (set! _viewNameString (JR.send _columnVector jm_get_1 _i))
            (JR.send _viewNameVector jm_add_1 _viewNameString))
                (set! _i (JR.i32 (+ _i 1))) (jloop)))))
        (jreturn _viewNameVector))))
    (define/public (jm_createTableStatement_0)
    (let ([_transformInfoData JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _transformInfoData (TransformInfoData.jm_getInstance_0))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_tableName this))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NAME _transformInfoData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_OBJECTFILENAME _transformInfoData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_OBJECT _transformInfoData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_OBJECTCONFIGFILENAME _transformInfoData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_OBJECTCONFIG _transformInfoData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TEMPLATEFILENAME _transformInfoData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TEMPLATE _transformInfoData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DATAFILENAME _transformInfoData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_DATA _transformInfoData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_BLOB_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_LASTMODIFIED (EntryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_TIMECREATED (EntryData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_MAX_BIG_INT_UNSIGNED_NOT_NULL (JR.get-field f_sqlTypeStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_NAME _transformInfoData))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))
    (define/public (jm_update_1 _updatedValues)
    (let ()
      (let/ec jreturn
        (super jm_updateWhere_3 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0)) (JR.send _updatedValues jm_get_1 (JR.get-field f_NAME (TransformInfoData.jm_getInstance_0))) _updatedValues))))
    (define/override (jm_dropTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_dropTable_0)))))))
(define (TransformInfoEntity.jclassValue) TransformInfoEntity%)
(JR.registerType "TransformInfoEntity" TransformInfoEntity%)

(JR.registerClass! TransformInfoEntity% AbSqlBean% #f)

(define (TransformInfoEntity.jinit_3 this _transformInfoObjectConfigGeneratorFactoryInterface _transformInfoObjectConfigAndManipulatorFactoryInterface _transformInfoFactoryInterface)
  (AbSqlBean.jinit_1 this (UserDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_tableName this "transforminfo")
    (set-field! f_abeClientInformation this (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_tableName this))
        (JR.set-field! f_transformInfoObjectConfigGeneratorFactoryInterface this _transformInfoObjectConfigGeneratorFactoryInterface)
        (JR.set-field! f_transformInfoObjectConfigAndManipulatorFactoryInterface this _transformInfoObjectConfigAndManipulatorFactoryInterface)
        (JR.set-field! f_transformInfoFactoryInterface this _transformInfoFactoryInterface))))
(define (TransformInfoEntity.jnew_3 _transformInfoObjectConfigGeneratorFactoryInterface _transformInfoObjectConfigAndManipulatorFactoryInterface _transformInfoFactoryInterface)
  (JR.clinitChain AbSqlBean%)
  (define this (new TransformInfoEntity% [jclass "TransformInfoEntity"]))
  (TransformInfoEntity.jinit_3 this _transformInfoObjectConfigGeneratorFactoryInterface _transformInfoObjectConfigAndManipulatorFactoryInterface _transformInfoFactoryInterface)
  this)



