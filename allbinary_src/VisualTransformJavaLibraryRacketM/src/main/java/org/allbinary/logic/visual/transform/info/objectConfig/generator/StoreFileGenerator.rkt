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
;; package org.allbinary.logic.visual.transform.info.objectConfig.generator

(require racket/class racket/lazy-require
  "../../../../../../../../allbinary_java.rkt"
  "../../../../../../../../java/io/ByteArrayInputStream.rkt"
  "../../../../../../../../java/io/InputStream.rkt"
  "../../../../../../../../java/util/HashMap.rkt"
  "./TransformInfoObjectConfigGenerator.rkt")
(lazy-require ["../../../../../../../../org/allbinary/globals/URLGLOBALS.rkt" (URLGLOBALS.jm_getWebappPath_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/StdUtil.rkt" (StdUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/http/request/session/WeblisketSession.rkt" (WeblisketSession.jnew_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/InputOutputTypeData.rkt" (InputOutputTypeData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/file/FileUtil.rkt" (FileUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/path/AbPath.rkt" (AbPath.jnew_2)])
(lazy-require ["../../../../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/StringValidationUtil.rkt" (StringValidationUtil.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/string/regex/replace/Replace.rkt" (Replace.jnew_1)])
(lazy-require ["../../../../../../../../org/allbinary/logic/visual/transform/info/TransformInfosData.rkt" (TransformInfosData.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonSeps.rkt" (CommonSeps.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/string/CommonStrings.rkt" (CommonStrings.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./TransformInfoObjectConfigGenerator.rkt"))

(define StoreFileGenerator%
  (class TransformInfoObjectConfigGenerator%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator")
    (field [f_logUtil JR.null])
    (field [f_output JR.null])
    (field [f_fileAbPath JR.null])
    (field [f_file JR.null])
    (define/override (jm_process_1 _input)
    (let ([_inputStream JR.null])
      (let/ec jreturn
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Processing" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))))
        (when (not (JR.send (JR.get-field f_file this) jm_exists_0))
            (begin
            (JR.send (JR.get-field f_file this) jm_createNewFile_0)))
        (if (JR.send (JR.get-field f_file this) jm_exists_0)
            (begin
            (set! _inputStream (ByteArrayInputStream.jnew_1 (JR.getBytes _input)))
            (JR.send (FileUtil.jm_getInstance_0) jm_write_2 _inputStream (JR.get-field f_file this)))
            (begin
            (raise (JR.newException "Exception" (JR.concat "Could Not Create: " (JR.send (JR.get-field f_fileAbPath this) jm_toString_0))))))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 "Processed" this (JR.get-field f_PROCESS (JR.get-field f_commonStrings this)))))
        (jreturn (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))))))
(define (StoreFileGenerator.jclassValue) StoreFileGenerator%)
(JR.registerType "StoreFileGenerator" StoreFileGenerator%)

(JR.registerClass! StoreFileGenerator% TransformInfoObjectConfigGenerator% #f)

(define (StoreFileGenerator.jinit_1 this _transformInfoInterface)
  (TransformInfoObjectConfigGenerator.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_commonStrings this (CommonStrings.jm_getInstance_0))
    
    
    
    (let ([_httpTransformInfoInterface JR.null][_weblisketSession JR.null][_stringBuffer JR.null][_abPath JR.null][_fileName JR.null][_stringValidationUtil JR.null][_transformInfoHttpStoreInterface JR.null][_outputMappingHashMap JR.null][_replace JR.null][_tempOutput JR.null])
      (let/ec jreturn
        (set! _httpTransformInfoInterface _transformInfoInterface)
        (set! _weblisketSession (WeblisketSession.jnew_2 (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) (JR.send _httpTransformInfoInterface jm_getPageContext_0)))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 (URLGLOBALS.jm_getWebappPath_0))
        (JR.send _stringBuffer jm_append_1 (JR.send _weblisketSession jm_getStoreName_0))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_SEPARATOR (AbPathData.jm_getInstance_0)))
        (set! _abPath (AbPath.jnew_2 (JR.send _stringBuffer jm_toString_0) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))
        (set! _fileName (JR.send (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) jm_get_1 (JR.get-field f_FILE (InputOutputTypeData.jm_getInstance_0))))
        (set! _stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (when (JR.send _stringValidationUtil jm_isEmpty_1 _fileName)
            (begin
            (set! _transformInfoHttpStoreInterface _transformInfoInterface)
            (set! _fileName (JR.send (JR.send _transformInfoInterface jm_getName_0) jm_substring_1 (JR.i32 (+ (JR.valueCall (JR.send _transformInfoHttpStoreInterface jm_getStoreName_0) 'jm_length_0) 1))))
            (set! _outputMappingHashMap (JR.send (StdUtil.jm_getInstance_0) jm_createHashMap_0))
            (JR.send _outputMappingHashMap jm_put_2 (JR.get-field f_PREVIEW (TransformInfosData.jm_getInstance_0)) "Preview")
            (JR.send _outputMappingHashMap jm_put_2 (JR.get-field f_SMALL_PREVIEW (TransformInfosData.jm_getInstance_0)) "SmallPreview")
            (JR.send _outputMappingHashMap jm_put_2 (JR.get-field f_SPACE (CommonSeps.jm_getInstance_0)) (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0)))
            (set! _replace (Replace.jnew_1 _outputMappingHashMap))
            (set! _fileName (JR.send _replace jm_all_1 _fileName))))
        (when (JR.send _stringValidationUtil jm_isEmpty_1 _fileName)
            (begin
            (raise (JR.newException "Exception" "TransformInfoObjectConfigGenerator FileName Not Specified"))))
        (set! _tempOutput (JR.send (JR.send _httpTransformInfoInterface jm_getPropertiesHashMap_0) jm_get_1 (JR.get-field f_NAME (InputOutputTypeData.jm_getInstance_0))))
        (when (JR.send _stringValidationUtil jm_isEmpty_1 _tempOutput)
            (begin
            (set! _tempOutput (JR.get-field f_DEFAULT (InputOutputTypeData.jm_getInstance_0)))))
        (JR.set-field! f_output this _tempOutput)
        (when (JR.send _stringValidationUtil jm_isEmpty_1 (JR.get-field f_output this))
            (begin
            (raise (JR.newException "Exception" "TransformInfoObjectConfigGenerator Output=extension Not Specified"))))
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send _stringBuffer jm_append_1 _fileName)
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)))
        (JR.send _stringBuffer jm_append_1 (JR.get-field f_output this))
        (set! _abPath (AbPath.jnew_2 (JR.send _abPath jm_toString_0) (JR.send _stringBuffer jm_toString_0)))
        (JR.set-field! f_fileAbPath this _abPath)
        (JR.set-field! f_file this (AbFile.jm_createAbFileFromAbPath_1 (JR.get-field f_fileAbPath this)))
        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_VIEW (LogConfigTypeFactory.jm_getInstance_0)))
            (begin
            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "File: " (JR.send (JR.get-field f_fileAbPath this) jm_toString_0)) this (JR.get-field f_CONSTRUCTOR (JR.get-field f_commonStrings this))))))))
(define (StoreFileGenerator.jnew_1 _transformInfoInterface)
  (JR.clinitChain TransformInfoObjectConfigGenerator%)
  (define this (new StoreFileGenerator% [jclass "StoreFileGenerator"]))
  (StoreFileGenerator.jinit_1 this _transformInfoInterface)
  this)



