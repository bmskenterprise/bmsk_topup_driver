import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';
import 'package:telephony/telephony.dart';
import 'package:flutter/services.dart';

final telephony = Telephony.instance;

Future<void> startServer() async {
  final app = Router();

  app.get('/sms/send', (Request req) async {
    final params = req.requestedUri.queryParameters;
    final to = params['to'];
    final msg = params['msg'];

    if (to != null && msg != null) {
      await telephony.sendSms(to: to, message: msg);
      return Response.ok("✅ SMS sent to $to");
    }
    return Response.badRequest(body: "❌ Missing 'to' or 'msg'");
  });

  app.get('/ussd/send', (Request req) async {
    final ussd = req.requestedUri.queryParameters['ussd'];
    if (ussd != null) {
      const platform = MethodChannel('com.example.ussd');
      await platform.invokeMethod('callUssd', {"code": ussd});
      return Response.ok("✅ USSD code dialed");
    }
    return Response.badRequest(body: "❌ Missing 'ussd'");
  });

  final handler = const Pipeline().addMiddleware(logRequests()).addHandler(app);
  await io.serve(handler, InternetAddress.anyIPv4, 8080);
  print('✅ Server running on http://0.0.0.0:8080');
}
