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
;; package org.allbinary.logic.visual.transform

(require racket/class racket/lazy-require
  "../../../../../allbinary_java.rkt"
  "../../../../../java/io/ByteArrayInputStream.rkt"
  "../../../../../java/io/ByteArrayOutputStream.rkt"
  "../../../../../java/io/InputStream.rkt"
  "./AbTransformer.rkt")
(lazy-require ["../../../../../org/allbinary/data/tree/dom/BasicUriResolver.rkt" (BasicUriResolver.jnew_1)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/control/crypt/jcehelper/AbCrypt.rkt" (AbCrypt.jnew_2)])
(lazy-require ["../../../../../org/allbinary/logic/control/crypt/jcehelper/KeySpecFactory.rkt" (KeySpecFactory.jstatic_DESEDE)])
(lazy-require ["../../../../../org/allbinary/logic/io/AbFileInputStream.rkt" (AbFileInputStream.jm_createFromAbFile_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/file/AbFile.rkt" (AbFile.jm_createAbFile_1 AbFile.jm_createAbFileFromAbPath_1)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/AbPathData.rkt" (AbPathData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/io/path/PathUtil.rkt" (PathUtil.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../../org/allbinary/logic/system/security/AbKeys.rkt" (AbKeys.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/visual/transform/info/template/TransformInfoTemplateData.rkt" (TransformInfoTemplateData.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory.rkt" (LogConfigTypeFactory.jm_getInstance_0)])
(lazy-require ["../../../../../org/allbinary/logic/communication/log/config/type/LogConfigTypes.rkt" (LogConfigTypes.jstatic_LOGGING)])
(provide (all-defined-out))
(provide (all-from-out "./AbTransformer.rkt"))

(define BasicTransformer%
  (class AbTransformer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.logic.visual.transform.BasicTransformer")
    (field [f_streamUtil JR.null])
    (field [f_abeClientInformation JR.null])
    (define/public (jm_setEncryptedTemplateFileAsInputStream_1 _file)
    (let ([_outputStream JR.null][_inputStream JR.null][_abCrypt JR.null][_decrypted JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _outputStream JR.null)
        (set! _inputStream JR.null)
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Failed to get Encrypted File: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _file jm_getPath_0))
                (JR.send _stringBuffer jm_append_1 " \nName:")
                (JR.send _stringBuffer jm_append_1 (JR.send _file jm_getName_0))
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.send _stringBuffer jm_toString_0) this "setEncryptedTemplateFileAsInputStream()" _e)))
            (raise _e)))])
            (set! _outputStream (ByteArrayOutputStream.jnew_0))
            (set! _inputStream (AbFileInputStream.jm_createFromAbFile_1 _file))
            (set! _outputStream (JR.send (JR.get-field f_streamUtil this) jm_get_3 _inputStream _outputStream (JR.newTypedArray #\B 0 16384)))
            (set! _abCrypt (AbCrypt.jnew_2 (KeySpecFactory.jstatic_DESEDE) (JR.send (AbKeys.jm_getInstance_0) jm_getKey_2 (JR.get-field f_abeClientInformation this) (JR.send _file jm_getAbsolutePath_0))))
            (set! _decrypted (JR.send _abCrypt jm_decrypt_1 (JR.send _outputStream jm_toByteArray_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Decrypted Template: \n" (JR.str (JR.copyString _decrypted))) this "setEncryptedTemplateFileAsInputStream(file)")))
            (JR.send this jm_setInputStream_1 (ByteArrayInputStream.jnew_1 _decrypted))
            (JR.send this jm_setURIResolver_1 (BasicUriResolver.jnew_1 (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoTemplateData.jm_getInstance_0))))))
            (lambda ()
            (JR.send (JR.get-field f_streamUtil this) jm_close_1 _outputStream)
            (JR.send (JR.get-field f_streamUtil this) jm_close_1 _inputStream))))))
    (define/public (jm_setEncryptedTemplateAsInputStream_0)
    (let ([_outputStream JR.null][_inputStream JR.null][_abCrypt JR.null][_decrypted JR.null])
      (let/ec jreturn
        (set! _outputStream JR.null)
        (set! _inputStream JR.null)
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.concat "Failed to set with template: " (JR.str (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getTemplateFilePath_0))) this "setEncryptedTemplateFileAsInputStream()" _e)))
            (raise _e)))])
            (set! _outputStream (ByteArrayOutputStream.jnew_0))
            (set! _inputStream (ByteArrayInputStream.jnew_1 (JR.send (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getTemplate_0) jm_getBytes_0)))
            (set! _outputStream (JR.send (JR.get-field f_streamUtil this) jm_get_3 _inputStream _outputStream (JR.newTypedArray #\B 0 16384)))
            (set! _abCrypt (AbCrypt.jnew_2 (KeySpecFactory.jstatic_DESEDE) (JR.send (AbKeys.jm_getInstance_0) jm_getKey_2 (JR.get-field f_abeClientInformation this) (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getName_0))))
            (set! _decrypted (JR.send _abCrypt jm_decrypt_1 (JR.send _outputStream jm_toByteArray_0)))
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Decrypted Template: \n" (JR.send _decrypted jm_toString_0)) this "setEncryptedTemplateAsInputStream()")))
            (JR.send this jm_setInputStream_1 (ByteArrayInputStream.jnew_1 _decrypted))
            (JR.send this jm_setURIResolver_1 (BasicUriResolver.jnew_1 (JR.get-field f_ENCRYPTED_EXTENSION (TransformInfoTemplateData.jm_getInstance_0))))))
            (lambda ()
            (JR.send (JR.get-field f_streamUtil this) jm_close_1 _outputStream)
            (JR.send (JR.get-field f_streamUtil this) jm_close_1 _inputStream))))))
    (define/public (jm_setTemplateAsInputStream_0)
    (let ([_inputStream JR.null][_outputStream JR.null][_transformInfoTemplateData JR.null][_pathUtil JR.null][_extension JR.null][_filePath JR.null][_stringBuffer JR.null][_file JR.null][_encFile JR.null])
      (let/ec jreturn
        (set! _inputStream JR.null)
        (set! _outputStream JR.null)
        (dynamic-wind void (lambda () (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORYERROR (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_put_4 "Failed to get Template Data" this "setTemplateAsInputStream()" _e)))
            (raise _e)))])
            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_log_0) this "setTemplateAsInputStream()")))
            (set! _transformInfoTemplateData (TransformInfoTemplateData.jm_getInstance_0))
            (set! _pathUtil (PathUtil.jm_getInstance_0))
            (if (not (JR.null? (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getTemplateFilePath_0)))
                (begin
                (set! _extension (JR.send _pathUtil jm_getExtensionWithAbPath_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getTemplateFilePath_0)))
                (set! _filePath (JR.send _pathUtil jm_getWithoutExtensionWithAbPath_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getTemplateFilePath_0)))
                (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                    (begin
                    (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_log_0) this "setTemplateAsInputStream()")))
                (if (= (JR.compareTo _extension (JR.get-field f_UNCRYPTED_EXTENSION _transformInfoTemplateData)) 0)
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 _filePath)
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_ENCRYPTED_EXTENSION _transformInfoTemplateData))
                    (set! _encFile (AbFile.jm_createAbFile_1 (JR.send _stringBuffer jm_toString_0)))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_log_0) this "setTemplateAsInputStream()")))
                    (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                        (begin
                        (set! _stringBuffer (StringMaker.jnew_0))
                        (JR.send _stringBuffer jm_append_1 "Encrypted Template File isFile=")
                        (JR.send _stringBuffer jm_appendboolean_1 (JR.send _encFile jm_isFile_0))
                        (JR.send _stringBuffer jm_append_1 "\nEncTemplateFilePath: ")
                        (JR.send _stringBuffer jm_append_1 (JR.send _encFile jm_getPath_0))
                        (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "setTemplateAsInputStream()")))
                    (if (JR.send _encFile jm_isFile_0)
                        (begin
                        (JR.send this jm_setEncryptedTemplateFileAsInputStream_1 _encFile)
                        (jreturn (void)))
                        (begin
                        (set! _file (AbFile.jm_createAbFileFromAbPath_1 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getTemplateFilePath_0)))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_log_0) this "setTemplateAsInputStream()")))
                        (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                            (begin
                            (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Template File isFile=" (JR.boolean (JR.send _file jm_isFile_0))) this "setTemplateAsInputStream()")))
                        (when (JR.send _file jm_isFile_0)
                            (begin
                            (set! _inputStream (AbFileInputStream.jm_createFromAbFile_1 _file))
                            (set! _outputStream (ByteArrayOutputStream.jnew_0))
                            (set! _outputStream (JR.send (JR.get-field f_streamUtil this) jm_get_3 _inputStream _outputStream (JR.newTypedArray #\B 0 16384)))
                            (when (JR.send (LogConfigTypes.jstatic_LOGGING) jm_contains_1 (JR.get-field f_TAGHELPERFACTORY (LogConfigTypeFactory.jm_getInstance_0)))
                                (begin
                                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "Template: " (JR.send _outputStream jm_toString_0)) this "getTemplateAsInputStream()")))
                            (JR.send this jm_setInputStream_1 (ByteArrayInputStream.jnew_1 (JR.send _outputStream jm_toByteArray_0)))
                            (JR.send this jm_setURIResolver_1 (BasicUriResolver.jnew_1 (JR.get-field f_UNCRYPTED_EXTENSION _transformInfoTemplateData)))
                            (jreturn (void)))))))
                    (if (= (JR.compareTo _extension (JR.get-field f_ENCRYPTED_EXTENSION _transformInfoTemplateData)) 0)
                    (begin
                    (set! _stringBuffer (StringMaker.jnew_0))
                    (JR.send _stringBuffer jm_append_1 _filePath)
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_EXTENSION_SEP (AbPathData.jm_getInstance_0)))
                    (JR.send _stringBuffer jm_append_1 (JR.get-field f_ENCRYPTED_EXTENSION _transformInfoTemplateData))
                    (set! _file (AbFile.jm_createAbFile_1 (JR.send _stringBuffer jm_toString_0)))
                    (when (JR.send _file jm_isFile_0)
                        (begin
                        (JR.send this jm_setEncryptedTemplateFileAsInputStream_1 _file))))
                    (begin
                    (raise (JR.newException "Exception" (JR.concat "View Template File Type Is Not Recognized: " (JR.str (JR.send (JR.send this jm_getTransformInfoInterface_0) jm_getTemplateFilePath_0)))))))))
                (begin
                (JR.send this jm_setEncryptedTemplateAsInputStream_0)))))
            (lambda ()
            (JR.send (JR.get-field f_streamUtil this) jm_close_1 _outputStream)
            (JR.send (JR.get-field f_streamUtil this) jm_close_1 _inputStream)))
        (raise (JR.newException "Exception" "Error setTemplateAsInputStream()")))))))
(define (BasicTransformer.jclassValue) BasicTransformer%)
(JR.registerType "BasicTransformer" BasicTransformer%)

(JR.registerClass! BasicTransformer% AbTransformer% #f)

(define (BasicTransformer.jinit_2 this _abeClientInformation _transformInfoInterface)
  (AbTransformer.jinit_1 this _transformInfoInterface)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_streamUtil this (StreamUtil.jm_getInstance_0))
    
    (let ()
      (let/ec jreturn
        (void)
        (JR.set-field! f_abeClientInformation this _abeClientInformation)
        (JR.send this jm_setTemplateAsInputStream_0))))
(define (BasicTransformer.jnew_2 _abeClientInformation _transformInfoInterface)
  (JR.clinitChain AbTransformer%)
  (define this (new BasicTransformer% [jclass "BasicTransformer"]))
  (BasicTransformer.jinit_2 this _abeClientInformation _transformInfoInterface)
  this)



