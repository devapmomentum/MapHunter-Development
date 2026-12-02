import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'terms_service_interface.dart';

class TermsServiceImpl implements TermsService {
  @override
  Future<void> launchTerms(String baseUrl, String anonKey) async {
    try {
      final fileNames = [
        'Terminos_y_Condiciones_Maphunter (1).pdf',
        'Terminos_y_Condiciones_Maphunter.pdf'
      ];
      
      Uint8List? fileBytes;
      final storage = Supabase.instance.client.storage.from('documents');
      
      for (final name in fileNames) {
        try {
          debugPrint('Intentando descargar términos de: $name');
          fileBytes = await storage.download(name);
          if (fileBytes.isNotEmpty) break;
        } catch (e) {
          debugPrint('Fallo descarga para $name: $e');
        }
      }

      if (fileBytes != null && fileBytes.isNotEmpty) {
        // Crear un Blob y una URL de objeto para enmascarar Supabase
        final url = _createPdfObjectUrl(fileBytes);

        // Abrir bajo el dominio de la app (blob:https://...)
        globalContext.callMethod('open'.toJS, url, '_blank'.toJS);
      } else {
        throw Exception('Could not find or download the terms file.');
      }
    } catch (e) {
      throw Exception('Error en TermsServiceWeb: $e');
    }
  }
}

// Factoría para exportar la implementación correcta
TermsService getTermsService() => TermsServiceImpl();

JSString _createPdfObjectUrl(Uint8List bytes) {
  final blobOptions = JSObject()..['type'] = 'application/pdf'.toJS;
  final blob = (globalContext['Blob'] as JSFunction)
      .callAsConstructor<JSObject>([bytes.toJS].toJS, blobOptions);
  return (globalContext['URL'] as JSObject)
      .callMethod<JSString>('createObjectURL'.toJS, blob);
}
