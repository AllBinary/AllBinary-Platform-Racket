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
;; package org.allbinary.data.tables.staticpages

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/util/HashMap.rkt"
  "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"
  "./StaticPagesEntityInterface.rkt")
(lazy-require ["../../../../../org/allbinary/business/context/modules/storefront/StoreFrontData.rkt" (StoreFrontData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/business/init/db/StaticPagesDbInitInfo.rkt" (StaticPagesDbInitInfo.jnew_0)])
(lazy-require ["../../../../../org/allbinary/business/user/commerce/inventory/item/BasicItemData.rkt" (BasicItemData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/control/search/SearchData.rkt" (SearchData.jstatic_PAGE)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "../../../../../org/allbinary/logic/communication/sql/AbSqlBean.rkt"))
(provide (all-from-out "./StaticPagesEntityInterface.rkt"))

(define StaticPagesEntity%
  (class AbSqlBean%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tables.staticpages.StaticPagesEntity")
    (inherit/super jm_getField_2 jm_deleteWhere_2 jm_updateWhere_3 jm_createTable_1)
    (field [f_basicItemData JR.null])
    (field [f_TABLENAME JR.null])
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
    (define/public (jm_getFile_2 _store _keywords)
    (let ([_whereHashMap JR.null][_file JR.null])
      (let/ec jreturn
        (set! _whereHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
        (JR.send _whereHashMap jm_put_2 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0)) _store)
        (JR.send _whereHashMap jm_put_2 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this)) _keywords)
        (set! _file (super jm_getField_2 _whereHashMap (SearchData.jstatic_PAGE)))
        (jreturn _file))))
    (define/public (jm_delete_1 _keywords)
    (let ()
      (let/ec jreturn
        (super jm_deleteWhere_2 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this)) _keywords))))
    (define/override (jm_dropTable_0)
    (let ([_returnStr JR.null])
      (let/ec jreturn
        (set! _returnStr (super jm_dropTable_0))
        (jreturn _returnStr))))
    (define/public (jm_update_1 _updatedValues)
    (let ()
      (let/ec jreturn
        (super jm_updateWhere_3 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this)) (JR.send _updatedValues jm_get_1 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this))) _updatedValues))))
    (define/public (jm_createTableStatement_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send (JR.send _stringBuffer jm_append_1 (JR.get-field f_CREATE_TABLE (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_TABLENAME this)) jm_append_1 (JR.get-field f_START (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) jm_append_1 (JR.get-field f_SIXTY_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this))) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (SearchData.jstatic_PAGE)) jm_append_1 (JR.get-field f_MAX_CHAR_COLUMN_NOT_NULL (JR.get-field f_sqlTypeStrings this))) jm_append_1 (JR.get-field f_PRIMARY_KEY (JR.get-field f_sqlStrings this))) jm_append_1 (JR.get-field f_NAME (StoreFrontData.jm_getInstance_0))) jm_append_1 (JR.get-field f_COMMA_SEP (CommonSeps.jm_getInstance_0))) jm_append_1 (JR.get-field f_KEYWORDS (JR.get-field f_basicItemData this))) jm_append_1 (JR.get-field f_END (JR.get-field f_sqlStrings this)))
        (jreturn (JR.send _stringBuffer jm_toString_0)))))
    (define/public (jm_createTable_0)
    (let ()
      (let/ec jreturn
        (jreturn (super jm_createTable_1 (JR.send this jm_createTableStatement_0))))))))
(define (StaticPagesEntity.jclassValue) StaticPagesEntity%)
(JR.registerType "StaticPagesEntity" StaticPagesEntity%)

(JR.registerClass! StaticPagesEntity% AbSqlBean% #f)

(define (StaticPagesEntity.jinit_0 this)
  (AbSqlBean.jinit_1 this (StaticPagesDbInitInfo.jnew_0))
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_basicItemData this (BasicItemData.jm_getInstance_0))
    (set-field! f_TABLENAME this "staticpages")
    (let ()
      (let/ec jreturn
        (void)
        (JR.send this jm_setTableName_1 (JR.get-field f_TABLENAME this)))))
(define (StaticPagesEntity.jnew_0)
  (JR.clinitChain AbSqlBean%)
  (define this (new StaticPagesEntity% [jclass "StaticPagesEntity"]))
  (StaticPagesEntity.jinit_0 this)
  this)



