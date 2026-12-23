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
;; package org.allbinary.data.tree.category

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "./CategoryPrivateTree.rkt"
  "./CategoryModifierTreeInterface.rkt")
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/directory/Directory.rkt" (Directory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./CategoryPrivateTree.rkt"))
(provide (all-from-out "./CategoryModifierTreeInterface.rkt"))

(define CategoryModifierTree%
  (class CategoryPrivateTree%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.category.CategoryModifierTree")
    (field [f_commonStrings JR.null])
    (field [f_directory JR.null])
    (define/public (jm_insert_2 _parentCategoryInterface _newChildCategoryInterface)
    (let ([_directoryToBeCreatedAbPath JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this "insert" _e)))))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Inserting" this "insert()")))
            (if (JR.valueCall (JR.send _parentCategoryInterface jm_isValid_0) 'jm_booleanValue_0)
                (begin
                (JR.send _parentCategoryInterface jm_addChild_1 _newChildCategoryInterface)
                (set! _directoryToBeCreatedAbPath (AbPath.jnew_2 (JR.concat (JR.toString (JR.send _newChildCategoryInterface jm_getRootFilePath_0)) (JR.toString (JR.send _newChildCategoryInterface jm_getPath_0))) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
                (JR.send (JR.get-field f_directory this) jm_create_1 _directoryToBeCreatedAbPath)
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Saving" this "insert()")))
                (JR.send this jm_save_1 _parentCategoryInterface)
                (JR.send this jm_save_1 _newChildCategoryInterface))
                (begin
                (raise (JR.newException "Exception" "Will Not Add Null Category"))))))))
    (define/public (jm_delete_2 _parentCategoryInterface _existingChildCategoryInterface)
    (let ([_directoryToBeDeletedAbPath JR.null])
      (let/ec jreturn
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_FAILURE (JR.get-field f_commonStrings this)) this (JR.get-field f_delete (JR.get-field f_commonStrings this)) _e)))))])
            (if (JR.valueCall (JR.send _parentCategoryInterface jm_isValid_0) 'jm_booleanValue_0)
                (begin
                (JR.send _parentCategoryInterface jm_addChild_1 _existingChildCategoryInterface)
                (set! _directoryToBeDeletedAbPath (AbPath.jnew_2 (JR.concat (JR.toString (JR.send _existingChildCategoryInterface jm_getRootFilePath_0)) (JR.toString (JR.send _existingChildCategoryInterface jm_getPath_0))) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
                (JR.send this jm_delete_1 _existingChildCategoryInterface)
                (JR.send _parentCategoryInterface jm_removeChild_1 _existingChildCategoryInterface)
                (JR.send this jm_save_1 _parentCategoryInterface)
                (JR.send (JR.get-field f_directory this) jm_remove_1 _directoryToBeDeletedAbPath))
                (begin
                (raise (JR.newException "Exception" "Will Not Add Null Category"))))))))))
(define (CategoryModifierTree.jclassValue) CategoryModifierTree%)
(JR.registerType "CategoryModifierTree" CategoryModifierTree%)

(JR.registerClass! CategoryModifierTree% CategoryPrivateTree% #f)

(define (CategoryModifierTree.jinit_1 this _categoryFactoryInterface)
  (CategoryPrivateTree.jinit_1 this _categoryFactoryInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    (set-field! f_directory this (Directory.jm_getInstance_0))
    (let ()
      (let/ec jreturn
        (void)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START (JR.get-field f_commonStrings this)) this "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)"))))))
(define (CategoryModifierTree.jnew_1 _categoryFactoryInterface)
  (JR.clinitChain CategoryPrivateTree%)
  (define this (new CategoryModifierTree% [jclass "CategoryModifierTree"]))
  (CategoryModifierTree.jinit_1 this _categoryFactoryInterface)
  this)



