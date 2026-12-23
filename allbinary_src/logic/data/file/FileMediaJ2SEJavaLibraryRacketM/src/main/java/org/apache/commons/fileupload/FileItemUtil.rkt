#lang racket/base
;; Generated Code Do Not Modify
;; package org.apache.commons.fileupload

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../java/io/ByteArrayOutputStream.rkt"
  "../../../../java/io/InputStream.rkt")
(lazy-require ["../../../../org/allbinary/logic/communication/log/LogUtil.rkt" (LogUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/StreamUtil.rkt" (StreamUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/io/file/AbFileNativeUtil.rkt" (AbFileNativeUtil.jm_get_1)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(provide (all-defined-out))

(define FileItemUtil%
  (class JObject%
    (super-new)
    (define/override (jm_getClass_0) "org.apache.commons.fileupload.FileItemUtil")
    (field [f_logUtil JR.null])
    (field [f_DEFAULT_CHARSET JR.null])
    (define/public (jm_getString_1 jp1)
      (cond
        [(and (or (JR.null? jp1) (JR.arrayOf? jp1 #\B)))
         ((lambda (_byteArray)
    (let ()
      (let/ec jreturn
        (jreturn (JR.fromChars _byteArray (JR.get-field f_DEFAULT_CHARSET this)))))) jp1)]
        [else
         ((lambda (_fileItem)
    (let ()
      (let/ec jreturn
        (jreturn (JR.fromChars (JR.send this jm_getBytes_1 _fileItem) (JR.get-field f_DEFAULT_CHARSET this)))))) jp1)]))
    (define/public (jm_getBytes_1 _fileItem)
    (let ([_streamUtil JR.null][_inputStream JR.null][_outputStream JR.null][_stringBuffer JR.null])
      (let/ec jreturn
        (set! _streamUtil (StreamUtil.jm_getInstance_0))
        (set! _inputStream JR.null)
        (set! _outputStream JR.null)
        (dynamic-wind void (lambda () (begin
            (set! _inputStream (JR.send _fileItem jm_openStream_0))
            (set! _outputStream (ByteArrayOutputStream.jnew_0))
            (if (JR.send _fileItem jm_isFormField_0)
                (begin
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.concat "FileItemStream FieldName: " (JR.str (JR.send _fileItem jm_getFieldName_0))) this "write()"))
                (begin
                (set! _stringBuffer (StringMaker.jnew_0))
                (JR.send _stringBuffer jm_append_1 "Uploaded File FieldName: ")
                (JR.send _stringBuffer jm_append_1 (JR.send _fileItem jm_getFieldName_0))
                (JR.send _stringBuffer jm_append_1 " name = ")
                (JR.send _stringBuffer jm_append_1 (JR.send _fileItem jm_getName_0))
                (JR.send (JR.get-field f_logUtil this) jm_putF_3 (JR.send _stringBuffer jm_toString_0) this "write()")))
            (set! _outputStream (JR.send _streamUtil jm_get_3 _inputStream _outputStream (JR.newTypedArray #\B 0 16384)))
            (jreturn (JR.send _outputStream jm_toByteArray_0))))
            (lambda ()
            (JR.send _streamUtil jm_close_1 _outputStream)
            (JR.send _streamUtil jm_close_1 _inputStream))))))
    (define/public (jm_write_2 _fileItem _file)
    (let ()
      (let/ec jreturn
        (JR.send _fileItem jm_write_1 (AbFileNativeUtil.jm_get_1 _file)))))))
(define (FileItemUtil.jclassValue) FileItemUtil%)
(JR.registerType "FileItemUtil" FileItemUtil%)

(define FileItemUtil.jcell_instance 'jnone)
(define (FileItemUtil.jstatic_instance)
  (when (eq? FileItemUtil.jcell_instance 'jnone) (set! FileItemUtil.jcell_instance (FileItemUtil.jnew_0)))
  FileItemUtil.jcell_instance)
(define (FileItemUtil.jsetstatic_instance value) (set! FileItemUtil.jcell_instance value))

(define (FileItemUtil.jinit_0 this)
    (set-field! f_logUtil this (LogUtil.jm_getInstance_0))
    (set-field! f_DEFAULT_CHARSET this "ISO-8859-1")
  (void))
(define (FileItemUtil.jnew_0)
  (define this (new FileItemUtil% [jclass "FileItemUtil"]))
  (FileItemUtil.jinit_0 this)
  this)

(define (FileItemUtil.jm_getInstance_0)
    (let ()
      (let/ec jreturn
        (jreturn (FileItemUtil.jstatic_instance)))))



