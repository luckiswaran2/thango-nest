/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:thango_nest_server/src/generated/common/activity_type.dart'
    as _imyvafqo;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/canvas_endpoint.dart' as _iq5e26xs;
import '../endpoints/concert_endpoint.dart' as _ivw5wbse;
import '../endpoints/participant_endpoint.dart' as _ij9r9lac;
import '../endpoints/quest_endpoint.dart' as _i7de3o8t;
import '../endpoints/room_endpoint.dart' as _io7erjyw;
import '../endpoints/spark_endpoint.dart' as _i1wuboca;
import '../endpoints/tug_endpoint.dart' as _ifzkd05e;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'canvas': _iq5e26xs.CanvasEndpoint()
        ..initialize(
          server,
          'canvas',
          null,
        ),
      'concert': _ivw5wbse.ConcertEndpoint()
        ..initialize(
          server,
          'concert',
          null,
        ),
      'participant': _ij9r9lac.ParticipantEndpoint()
        ..initialize(
          server,
          'participant',
          null,
        ),
      'quest': _i7de3o8t.QuestEndpoint()
        ..initialize(
          server,
          'quest',
          null,
        ),
      'room': _io7erjyw.RoomEndpoint()
        ..initialize(
          server,
          'room',
          null,
        ),
      'spark': _i1wuboca.SparkEndpoint()
        ..initialize(
          server,
          'spark',
          null,
        ),
      'tug': _ifzkd05e.TugEndpoint()
        ..initialize(
          server,
          'tug',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['canvas'] = _is.EndpointConnector(
      name: 'canvas',
      endpoint: endpoints['canvas']!,
      methodConnectors: {
        'startCanvasSession': _is.MethodConnector(
          name: 'startCanvasSession',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'promptTitle': _is.ParameterDescription(
              name: 'promptTitle',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['canvas'] as _iq5e26xs.CanvasEndpoint)
                  .startCanvasSession(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    promptTitle: params['promptTitle'],
                  ),
        ),
        'getCanvasSnapshot': _is.MethodConnector(
          name: 'getCanvasSnapshot',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['canvas'] as _iq5e26xs.CanvasEndpoint)
                  .getCanvasSnapshot(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'getCanvasAssignment': _is.MethodConnector(
          name: 'getCanvasAssignment',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['canvas'] as _iq5e26xs.CanvasEndpoint)
                  .getCanvasAssignment(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'submitCanvasStroke': _is.MethodConnector(
          name: 'submitCanvasStroke',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'pointsJson': _is.ParameterDescription(
              name: 'pointsJson',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'strokeColor': _is.ParameterDescription(
              name: 'strokeColor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'strokeWidth': _is.ParameterDescription(
              name: 'strokeWidth',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['canvas'] as _iq5e26xs.CanvasEndpoint)
                  .submitCanvasStroke(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    pointsJson: params['pointsJson'],
                    strokeColor: params['strokeColor'],
                    strokeWidth: params['strokeWidth'],
                  ),
        ),
        'getCanvasStrokes': _is.MethodConnector(
          name: 'getCanvasStrokes',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['canvas'] as _iq5e26xs.CanvasEndpoint)
                  .getCanvasStrokes(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'markSectionCompleted': _is.MethodConnector(
          name: 'markSectionCompleted',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['canvas'] as _iq5e26xs.CanvasEndpoint)
                  .markSectionCompleted(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'revealCanvas': _is.MethodConnector(
          name: 'revealCanvas',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['canvas'] as _iq5e26xs.CanvasEndpoint)
                  .revealCanvas(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'endCanvasSession': _is.MethodConnector(
          name: 'endCanvasSession',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['canvas'] as _iq5e26xs.CanvasEndpoint)
                  .endCanvasSession(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'watchCanvas': _is.MethodStreamConnector(
          name: 'watchCanvas',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) =>
                  (endpoints['canvas'] as _iq5e26xs.CanvasEndpoint).watchCanvas(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
      },
    );
    connectors['concert'] = _is.EndpointConnector(
      name: 'concert',
      endpoint: endpoints['concert']!,
      methodConnectors: {
        'startConcert': _is.MethodConnector(
          name: 'startConcert',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'pattern': _is.ParameterDescription(
              name: 'pattern',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'primaryColor': _is.ParameterDescription(
              name: 'primaryColor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'secondaryColor': _is.ParameterDescription(
              name: 'secondaryColor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'intensity': _is.ParameterDescription(
              name: 'intensity',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'beatIntervalMs': _is.ParameterDescription(
              name: 'beatIntervalMs',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concert'] as _ivw5wbse.ConcertEndpoint)
                  .startConcert(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    pattern: params['pattern'],
                    primaryColor: params['primaryColor'],
                    secondaryColor: params['secondaryColor'],
                    intensity: params['intensity'],
                    beatIntervalMs: params['beatIntervalMs'],
                  ),
        ),
        'getConcertSnapshot': _is.MethodConnector(
          name: 'getConcertSnapshot',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concert'] as _ivw5wbse.ConcertEndpoint)
                  .getConcertSnapshot(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'changeConcertPattern': _is.MethodConnector(
          name: 'changeConcertPattern',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'pattern': _is.ParameterDescription(
              name: 'pattern',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concert'] as _ivw5wbse.ConcertEndpoint)
                  .changeConcertPattern(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    pattern: params['pattern'],
                  ),
        ),
        'changeConcertColor': _is.MethodConnector(
          name: 'changeConcertColor',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'primaryColor': _is.ParameterDescription(
              name: 'primaryColor',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'secondaryColor': _is.ParameterDescription(
              name: 'secondaryColor',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concert'] as _ivw5wbse.ConcertEndpoint)
                  .changeConcertColor(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    primaryColor: params['primaryColor'],
                    secondaryColor: params['secondaryColor'],
                  ),
        ),
        'setConcertIntensity': _is.MethodConnector(
          name: 'setConcertIntensity',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'intensity': _is.ParameterDescription(
              name: 'intensity',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'beatIntervalMs': _is.ParameterDescription(
              name: 'beatIntervalMs',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concert'] as _ivw5wbse.ConcertEndpoint)
                  .setConcertIntensity(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    intensity: params['intensity'],
                    beatIntervalMs: params['beatIntervalMs'],
                  ),
        ),
        'scheduleConcertWave': _is.MethodConnector(
          name: 'scheduleConcertWave',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'delayMs': _is.ParameterDescription(
              name: 'delayMs',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'waveLabel': _is.ParameterDescription(
              name: 'waveLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concert'] as _ivw5wbse.ConcertEndpoint)
                  .scheduleConcertWave(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    delayMs: params['delayMs'],
                    waveLabel: params['waveLabel'],
                  ),
        ),
        'pauseConcert': _is.MethodConnector(
          name: 'pauseConcert',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concert'] as _ivw5wbse.ConcertEndpoint)
                  .pauseConcert(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'resumeConcert': _is.MethodConnector(
          name: 'resumeConcert',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concert'] as _ivw5wbse.ConcertEndpoint)
                  .resumeConcert(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'endConcert': _is.MethodConnector(
          name: 'endConcert',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['concert'] as _ivw5wbse.ConcertEndpoint)
                  .endConcert(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'watchConcert': _is.MethodStreamConnector(
          name: 'watchConcert',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['concert'] as _ivw5wbse.ConcertEndpoint)
                  .watchConcert(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
      },
    );
    connectors['participant'] = _is.EndpointConnector(
      name: 'participant',
      endpoint: endpoints['participant']!,
      methodConnectors: {
        'getParticipants': _is.MethodConnector(
          name: 'getParticipants',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['participant'] as _ij9r9lac.ParticipantEndpoint)
                      .getParticipants(
                        session,
                        roomId: params['roomId'],
                        sessionToken: params['sessionToken'],
                      ),
        ),
        'updateParticipantPresence': _is.MethodConnector(
          name: 'updateParticipantPresence',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isConnected': _is.ParameterDescription(
              name: 'isConnected',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['participant'] as _ij9r9lac.ParticipantEndpoint)
                      .updateParticipantPresence(
                        session,
                        roomId: params['roomId'],
                        sessionToken: params['sessionToken'],
                        isConnected: params['isConnected'],
                      ),
        ),
        'leaveRoom': _is.MethodConnector(
          name: 'leaveRoom',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['participant'] as _ij9r9lac.ParticipantEndpoint)
                      .leaveRoom(
                        session,
                        roomId: params['roomId'],
                        sessionToken: params['sessionToken'],
                      ),
        ),
        'removeParticipant': _is.MethodConnector(
          name: 'removeParticipant',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'participantId': _is.ParameterDescription(
              name: 'participantId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['participant'] as _ij9r9lac.ParticipantEndpoint)
                      .removeParticipant(
                        session,
                        roomId: params['roomId'],
                        sessionToken: params['sessionToken'],
                        participantId: params['participantId'],
                      ),
        ),
      },
    );
    connectors['quest'] = _is.EndpointConnector(
      name: 'quest',
      endpoint: endpoints['quest']!,
      methodConnectors: {
        'createQuest': _is.MethodConnector(
          name: 'createQuest',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'templateId': _is.ParameterDescription(
              name: 'templateId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'customTitle': _is.ParameterDescription(
              name: 'customTitle',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'customDescription': _is.ParameterDescription(
              name: 'customDescription',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'customAnswer': _is.ParameterDescription(
              name: 'customAnswer',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'customClues': _is.ParameterDescription(
              name: 'customClues',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'maxGuesses': _is.ParameterDescription(
              name: 'maxGuesses',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['quest'] as _i7de3o8t.QuestEndpoint).createQuest(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    templateId: params['templateId'],
                    customTitle: params['customTitle'],
                    customDescription: params['customDescription'],
                    customAnswer: params['customAnswer'],
                    customClues: params['customClues'],
                    maxGuesses: params['maxGuesses'],
                  ),
        ),
        'startQuest': _is.MethodConnector(
          name: 'startQuest',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'templateId': _is.ParameterDescription(
              name: 'templateId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['quest'] as _i7de3o8t.QuestEndpoint).startQuest(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    templateId: params['templateId'],
                  ),
        ),
        'getQuestSnapshot': _is.MethodConnector(
          name: 'getQuestSnapshot',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quest'] as _i7de3o8t.QuestEndpoint)
                  .getQuestSnapshot(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'getMySecretClue': _is.MethodConnector(
          name: 'getMySecretClue',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quest'] as _i7de3o8t.QuestEndpoint)
                  .getMySecretClue(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'submitQuestGuess': _is.MethodConnector(
          name: 'submitQuestGuess',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'answer': _is.ParameterDescription(
              name: 'answer',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quest'] as _i7de3o8t.QuestEndpoint)
                  .submitQuestGuess(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    answer: params['answer'],
                  ),
        ),
        'getQuestStatus': _is.MethodConnector(
          name: 'getQuestStatus',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quest'] as _i7de3o8t.QuestEndpoint)
                  .getQuestStatus(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'revealQuestAnswer': _is.MethodConnector(
          name: 'revealQuestAnswer',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['quest'] as _i7de3o8t.QuestEndpoint)
                  .revealQuestAnswer(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'endQuest': _is.MethodConnector(
          name: 'endQuest',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['quest'] as _i7de3o8t.QuestEndpoint).endQuest(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'watchQuest': _is.MethodStreamConnector(
          name: 'watchQuest',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['quest'] as _i7de3o8t.QuestEndpoint).watchQuest(
                session,
                roomId: params['roomId'],
                sessionToken: params['sessionToken'],
              ),
        ),
      },
    );
    connectors['room'] = _is.EndpointConnector(
      name: 'room',
      endpoint: endpoints['room']!,
      methodConnectors: {
        'createRoom': _is.MethodConnector(
          name: 'createRoom',
          params: {
            'roomName': _is.ParameterDescription(
              name: 'roomName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'hostNickname': _is.ParameterDescription(
              name: 'hostNickname',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).createRoom(
                    session,
                    roomName: params['roomName'],
                    hostNickname: params['hostNickname'],
                  ),
        ),
        'joinRoom': _is.MethodConnector(
          name: 'joinRoom',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'nickname': _is.ParameterDescription(
              name: 'nickname',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'asSpectator': _is.ParameterDescription(
              name: 'asSpectator',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _io7erjyw.RoomEndpoint).joinRoom(
                session,
                roomCode: params['roomCode'],
                nickname: params['nickname'],
                asSpectator: params['asSpectator'],
              ),
        ),
        'getRoom': _is.MethodConnector(
          name: 'getRoom',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _io7erjyw.RoomEndpoint).getRoom(
                session,
                roomId: params['roomId'],
                sessionToken: params['sessionToken'],
              ),
        ),
        'getRoomSnapshot': _is.MethodConnector(
          name: 'getRoomSnapshot',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).getRoomSnapshot(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'startRoom': _is.MethodConnector(
          name: 'startRoom',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['room'] as _io7erjyw.RoomEndpoint).startRoom(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'setCurrentActivity': _is.MethodConnector(
          name: 'setCurrentActivity',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'activity': _is.ParameterDescription(
              name: 'activity',
              type: _is.getType<_imyvafqo.ActivityType>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _io7erjyw.RoomEndpoint)
                  .setCurrentActivity(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    activity: params['activity'],
                  ),
        ),
        'endRoom': _is.MethodConnector(
          name: 'endRoom',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['room'] as _io7erjyw.RoomEndpoint).endRoom(
                session,
                roomId: params['roomId'],
                sessionToken: params['sessionToken'],
              ),
        ),
        'watchRoom': _is.MethodStreamConnector(
          name: 'watchRoom',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['room'] as _io7erjyw.RoomEndpoint).watchRoom(
                session,
                roomId: params['roomId'],
                sessionToken: params['sessionToken'],
              ),
        ),
      },
    );
    connectors['spark'] = _is.EndpointConnector(
      name: 'spark',
      endpoint: endpoints['spark']!,
      methodConnectors: {
        'startSparkSession': _is.MethodConnector(
          name: 'startSparkSession',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'initialOwnerId': _is.ParameterDescription(
              name: 'initialOwnerId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['spark'] as _i1wuboca.SparkEndpoint)
                  .startSparkSession(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    initialOwnerId: params['initialOwnerId'],
                  ),
        ),
        'getSparkSnapshot': _is.MethodConnector(
          name: 'getSparkSnapshot',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['spark'] as _i1wuboca.SparkEndpoint)
                  .getSparkSnapshot(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'requestSparkTransfer': _is.MethodConnector(
          name: 'requestSparkTransfer',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'toParticipantId': _is.ParameterDescription(
              name: 'toParticipantId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'edgeDirection': _is.ParameterDescription(
              name: 'edgeDirection',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['spark'] as _i1wuboca.SparkEndpoint)
                  .requestSparkTransfer(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    toParticipantId: params['toParticipantId'],
                    edgeDirection: params['edgeDirection'],
                  ),
        ),
        'acceptSparkTransfer': _is.MethodConnector(
          name: 'acceptSparkTransfer',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'transferId': _is.ParameterDescription(
              name: 'transferId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['spark'] as _i1wuboca.SparkEndpoint)
                  .acceptSparkTransfer(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    transferId: params['transferId'],
                  ),
        ),
        'rejectSparkTransfer': _is.MethodConnector(
          name: 'rejectSparkTransfer',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'transferId': _is.ParameterDescription(
              name: 'transferId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['spark'] as _i1wuboca.SparkEndpoint)
                  .rejectSparkTransfer(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    transferId: params['transferId'],
                  ),
        ),
        'getSparkHistory': _is.MethodConnector(
          name: 'getSparkHistory',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['spark'] as _i1wuboca.SparkEndpoint)
                  .getSparkHistory(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'endSparkSession': _is.MethodConnector(
          name: 'endSparkSession',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['spark'] as _i1wuboca.SparkEndpoint)
                  .endSparkSession(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'watchSpark': _is.MethodStreamConnector(
          name: 'watchSpark',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['spark'] as _i1wuboca.SparkEndpoint).watchSpark(
                session,
                roomId: params['roomId'],
                sessionToken: params['sessionToken'],
              ),
        ),
      },
    );
    connectors['tug'] = _is.EndpointConnector(
      name: 'tug',
      endpoint: endpoints['tug']!,
      methodConnectors: {
        'startTugSession': _is.MethodConnector(
          name: 'startTugSession',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tug'] as _ifzkd05e.TugEndpoint).startTugSession(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'getTugSnapshot': _is.MethodConnector(
          name: 'getTugSnapshot',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tug'] as _ifzkd05e.TugEndpoint).getTugSnapshot(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'joinTugTeam': _is.MethodConnector(
          name: 'joinTugTeam',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'team': _is.ParameterDescription(
              name: 'team',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tug'] as _ifzkd05e.TugEndpoint).joinTugTeam(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                    team: params['team'],
                  ),
        ),
        'submitTugInput': _is.MethodConnector(
          name: 'submitTugInput',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tug'] as _ifzkd05e.TugEndpoint).submitTugInput(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'getTugLeaderboard': _is.MethodConnector(
          name: 'getTugLeaderboard',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tug'] as _ifzkd05e.TugEndpoint).getTugLeaderboard(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'pauseTugSession': _is.MethodConnector(
          name: 'pauseTugSession',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tug'] as _ifzkd05e.TugEndpoint).pauseTugSession(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'resumeTugSession': _is.MethodConnector(
          name: 'resumeTugSession',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tug'] as _ifzkd05e.TugEndpoint).resumeTugSession(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'resetTugSession': _is.MethodConnector(
          name: 'resetTugSession',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tug'] as _ifzkd05e.TugEndpoint).resetTugSession(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'endTugSession': _is.MethodConnector(
          name: 'endTugSession',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['tug'] as _ifzkd05e.TugEndpoint).endTugSession(
                    session,
                    roomId: params['roomId'],
                    sessionToken: params['sessionToken'],
                  ),
        ),
        'watchTug': _is.MethodStreamConnector(
          name: 'watchTug',
          params: {
            'roomId': _is.ParameterDescription(
              name: 'roomId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'sessionToken': _is.ParameterDescription(
              name: 'sessionToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['tug'] as _ifzkd05e.TugEndpoint).watchTug(
                session,
                roomId: params['roomId'],
                sessionToken: params['sessionToken'],
              ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
