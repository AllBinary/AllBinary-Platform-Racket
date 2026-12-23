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
  "../../../../../allbinary_java.rkt")
(lazy-require ["../../../../../org/allbinary/business/category/CategoryComponent.rkt" (CategoryComponent.jnew_1)])
(lazy-require ["../../../../../org/allbinary/business/category/CategoryData.rkt" (CategoryData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/control/crypt/file/CryptFileWriter.rkt" (CryptFileWriter.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))

(define CategoryPrivateTree%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.data.tree.category.CategoryPrivateTree")
    (field [f_logUtil JR.null])
    (field [f_categoryFactoryInterface JR.null])
    (define/public (jm_save_1 _categoryInterface)
    (let ([_document JR.null][_cryptFileWriter JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Saving Category File: " (JR.str (JR.send _categoryInterface jm_getFilePath_0))) this "save()")))
        (set! _document (JR.send (CategoryComponent.jnew_1 _categoryInterface) jm_toXmlDoc_0))
        (set! _cryptFileWriter (CryptFileWriter.jnew_2 (JR.get-field f_UNCRYPTED_EXTENSION (CategoryData.jm_getInstance_0)) (JR.get-field f_ENCRYPTED_EXTENSION (CategoryData.jm_getInstance_0))))
        (JR.send _cryptFileWriter jm_write_2 (JR.send _categoryInterface jm_getFilePath_0) _document)
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "end" this "save()"))))))
    (define/public (jm_delete_1 _categoryInterface)
    (let ([_categoryFile JR.null])
      (let/ec jreturn
        (if (JR.send _categoryInterface jm_isLeaf_0)
            (begin
            (set! _categoryFile (AbFile.jm_createAbFileFromAbPath_1 (JR.send _categoryInterface jm_getFilePath_0)))
            (when (JR.send _categoryFile jm_delete_0)
                (begin
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Removed: " (JR.str (JR.send _categoryInterface jm_getFilePath_0))) this "delete(CategoryInterface)"))))))
            (begin
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_SQLLOGGING (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Not a leaf unable to remove" this "delete(CategoryInterface)"))))))))))
(define (CategoryPrivateTree.jclassValue) CategoryPrivateTree%)
(JR.registerType "CategoryPrivateTree" CategoryPrivateTree%)

(define (CategoryPrivateTree.jinit_1 this _categoryFactoryInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    
    (let ([_commonStrings JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_CATEGORY (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (set! _commonStrings (CommonStrings.jm_getInstance_0))
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.get-field f_START _commonStrings) this "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)")))
        (JR.set-field! f_categoryFactoryInterface this _categoryFactoryInterface))))
(define (CategoryPrivateTree.jnew_1 _categoryFactoryInterface)
  (define this (new CategoryPrivateTree% [jclass "CategoryPrivateTree"]))
  (CategoryPrivateTree.jinit_1 this _categoryFactoryInterface)
  this)



